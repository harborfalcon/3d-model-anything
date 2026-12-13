# Archisign infrastructure and cost research

*Research date: 2026-12-12. Research only: no accounts were created and nothing was bought. Every paid item listed under "Decisions requiring founder approval" needs sign-off first.*

**How to read prices.** Every price in this document comes from the source URL in its row or section, and every one was **verified 2026-12-12** unless it is marked *estimate*. An *estimate* is a figure that could not be confirmed on an official page today; the reason is given next to it. Prices are USD unless shown in EUR. EUR figures are converted at 1 EUR = 1.0820 USD (ECB reference rate for 2026-12-11, https://www.ecb.europa.eu/stats/eurofxref/eurofxref-daily.xml, verified 2026-12-12).

---

## 1. Executive summary

**Recommended stack (base case)**

| Layer | Choice | Why |
|---|---|---|
| Edge API, auth checks, presigned uploads, share links | **Cloudflare Workers** (Paid, $5/mo) + **Queues** | Cheap per request, global, and no egress charge. Workers never carry upload bodies, because uploads go straight to storage. |
| Object storage (scans, photos, exports) | **Cloudflare R2**: Standard → Infrequent Access. Cold copies go to **S3 Deep Archive** (or Hetzner Object Storage) | **Zero egress** on all R2 classes. 3D downloads and photo viewing cost nothing in bandwidth. |
| System of record | **Supabase Pro** (Postgres + PostGIS, Auth, RLS) | Auth includes 100k MAU. Postgres RLS handles tenant isolation. Compute is added in steps. |
| Control plane + light CPU jobs (CAD/DXF, PDF, plans, estimates) | **Python/FastAPI on Fly.io** (or Cloud Run Jobs for batch) | Per-second billing, $0.02/GB egress in NA/EU, simple containers. |
| Heavy reconstruction (TSDF, registration, texture baking, optional splats) | **Serverless GPU: RunPod Serverless (24 GB tier) or Modal (L4)**. At ≥10k users, add **Hetzner GEX45 dedicated GPUs** for the steady baseline | Scales to zero at first. Flat-rate GPUs roughly halve the cost of the steady base load later. |
| Redis/Valkey (rate limits, locks, progress fan-out) | **Upstash Redis PAYG** | Effectively free below about 500k commands/mo. |
| AI | **On-device first** (Apple Vision / Foundation Models). Cloud: **Claude Haiku 5.5** for tagging (Batch API); **Claude Sonnet 5.5** for estimate drafting, with prompt caching | Haiku 5.5 is $0.10 input / $0.50 output per MTok. Cloud AI stays at about $0.13/user/mo in the base case. |
| Observability | **Sentry Team** (iOS crashes + backend errors), plus **OpenTelemetry → Grafana Cloud** (free tier, then Pro) | Low fixed cost. The OTel SDKs avoid lock-in. |
| Email / push | **Amazon SES** ($0.10 per 1,000) or Resend; **APNs** for push | |

**Base-case cost per active user per month** (month 12 of steady usage, all line items included):

| Active users | 100 | 1,000 | 10,000 | 50,000 | 100,000 |
|---|---:|---:|---:|---:|---:|
| Base total / month | $182 | $739 | $6,134 | $28,819 | $57,502 |
| **Base $ / active user / month** | **$1.82** | **$0.74** | **$0.61** | **$0.58** | **$0.58** |
| Low $ / user | $1.36 | $0.25 | $0.14 | $0.11 | $0.10 |
| High $ / user | $4.38 | $3.23 | $3.03 | $2.98 | $2.99 |

**Biggest cost drivers (base case, 100k users):**
1. Object storage that keeps growing: 49% of spend. A lifecycle policy cuts it by 57%.
2. Cloud AI: 22%, mostly estimate drafting.
3. GPU reconstruction: 17%.
4. Everything else (Supabase, API, observability): about 12%.

Egress would cost about $9.4k/mo at 100k users on S3 + CloudFront pay-as-you-go. On R2 it is **$0**.

**Key risks and notes**
- R2 Standard storage rises from $0.015 to **$0.0185/GB-month** for new subscriptions from 2027-01-01. Existing pay-as-you-go accounts keep $0.015 until 2027-03-15. All models below use $0.0185.
- Gemini 3.8 Flash doubles in price on 2027-01-01. The recommended AI path does not depend on Gemini.
- Storage keeps growing after month 12. In the base case at 100k users, month 24 is about $37.7k/mo for storage alone, up from $27.9k (§7.5). A retention policy for raw data is needed early.

---

## 2. Workload assumptions (explicit; adjust here first)

### 2.1 Scan bundle composition

| Item | Given profile | Base assumption used |
|---|---|---|
| Rooms per property | 6–12 | 9 |
| LiDAR mesh PLY | 5–40 MB/room | 15 MB/room |
| JPEG photos (≤3024 px) | 50–300/room at 1–2.5 MB | 60/room at 1.8 MB = 108 MB/room |
| RoomPlan JSON/USDZ | small | 2 MB/room |
| Depth frames (256×192 f16 + conf + 640×480 JPEG at ≤5/s, ~0.1 MB/frame) | up to 0.5 MB/s | 90 s/room × 5 fps × 0.1 MB = 45 MB/room |
| **Raw per property, excluding depth** | | 9 × 125 MB ≈ **1.1 GB** (Low 0.4, High 2.4) |
| **Depth per property** | | 9 × 45 MB ≈ **0.4 GB** (Low 0.1, High 0.6). **Uploaded only when cloud reconstruction is requested.** |
| Derived outputs (decimated mesh, GLB, plans, PDFs, exports) | 10–20% of raw | Low 10%, Base 15%, High 20% |

The 300-photos-per-room upper bound alone gives 0.3–0.75 GB per room, which would push a 12-room property far above 3 GB. The High scenario (2.4 GB + 0.6 GB depth) assumes photo counts are capped or downscaled.

### 2.2 User segments (mix 50% / 40% / 10%)

| Segment | Share | Properties scanned / user / mo (Low / Base / High) | Site photos / user / mo (L/B/H) |
|---|---:|---|---|
| Light (photo documentation, estimating) | 50% | 0.25 / 0.5 / 1 | 60 / 150 / 250 |
| Core (designers, contractors) | 40% | 1 / 2 / 3 | 120 / 300 / 500 |
| Power (scanning pros) | 10% | 4 / 8 / 12 | 250 / 500 / 800 |
| **Weighted per active user** | | **0.925 / 1.85 / 2.9** | **103 / 245 / 405** (at 1.5 MB each) |

### 2.3 Processing, AI and platform assumptions

| Driver | Low | Base | High |
|---|---|---|---|
| Properties sent to cloud GPU reconstruction | 10% | 25% | 50% |
| GPU minutes per heavy job | 8 | 15 | 30 |
| Effective GPU $/h (list price × 1.15 for cold-start/idle overhead) | RunPod Community L4 $0.44 → $0.51 | RunPod Serverless 24 GB $0.75 → $0.86 | Cloud Run Jobs L4 + 4 vCPU/16 GiB ($1.046) → $1.20 |
| CPU per property (plans/exports/PDF/decimation) | 1.5 vCPU-min | 3 vCPU-min | 8 vCPU-min |
| CPU per photo (thumbnail, EXIF, HEIC→JPEG) | 0.2 vCPU-s | 0.3 vCPU-s | 0.5 vCPU-s |
| CPU price (Cloud Run Jobs: 1 vCPU + 2 GiB) | $0.000022 / vCPU-s | same | same |
| Estimate-drafting LLM | Haiku 5.5, 20k in / 2k out, 60% cached | Sonnet 5.5, 30k in / 3k out, 66% cached | Opus 5.5, 40k in / 4k out, 50% cached, ×2 regenerations |
| Photo vision tagging | on-device only ($0) | Haiku 5.5 Batch, (site photos + 100 scan photos/property) | same as Base |
| Weekly summaries | 4/mo × (8k in, 1k out) on Haiku 5.5 | same | same |
| Downloads/views per month | derived × 2 + 20% of photo volume | derived × 3 + 30% | derived × 5 + 50% |
| MAU / active users (collaborators, invited clients) | 1.0 | 1.1 | 1.3 |
| API requests / user / mo (Workers) | 2,000 | 3,000 | 5,000 |
| DB growth / user / mo | 0.3 MB | 0.5 MB | 1.0 MB |
| Transactional emails / user / mo | 5 | 10 | 20 |
| Logs + traces / user / mo | 3 MB × 2 | 5 MB × 2 | 10 MB × 2 |
| Sentry errors / spans per user / mo | 1 / 100 | 2 / 200 | 4 / 400 |
| User base | constant for 12 months; storage reported at month 12 | | |

---

## 3. Pricing reference tables

All rows **verified 2026-12-12** at the linked source unless marked *estimate*.

### 3.1 Cloudflare

| Service | Price | Source |
|---|---|---|
| Workers Paid | $5/mo minimum; 10M requests included then $0.30/M; 30M CPU-ms included then $0.02/M CPU-ms; **no egress charge** | https://developers.cloudflare.com/workers/platform/pricing/ |
| Workers limits | Request body 100 MB (Free/Pro), 200 MB (Business), up to 5 GB (Enterprise); CPU up to 5 min per invocation (default 30 s); 128 MB memory; queue consumer and cron duration 15 min | https://developers.cloudflare.com/workers/platform/limits/ |
| Queues | 1M ops/mo included, then $0.40/M ops (1 op per 64 KB; ~3 ops per message); retention 4 days by default, up to 14 days | https://developers.cloudflare.com/workers/platform/pricing/ |
| D1 | 25B rows read/mo included then $0.001/M; 50M rows written included then $1.00/M; 5 GB included then $0.75/GB-mo | same |
| Durable Objects | 1M requests included then $0.15/M; 400k GB-s included then $12.50/M GB-s; SQLite storage 5 GB-mo included then $0.20/GB-mo | same |
| Workers KV | 10M reads included then $0.50/M; 1M writes included then $5.00/M; 1 GB included then $0.50/GB-mo | same |
| **R2 Standard** | **$0.0185/GB-mo** for new subscriptions from 2027-01-01 (existing PAYG stays at $0.015 until 2027-03-15); Class A $4.50/M; Class B $0.36/M; free tier 10 GB-mo, 1M Class A, 10M Class B | https://developers.cloudflare.com/r2/pricing/ |
| **R2 Infrequent Access** | $0.01/GB-mo; Class A $9.00/M; Class B $0.90/M; **retrieval $0.01/GB**; **30-day minimum** | same |
| R2 egress | **Free** for all storage classes (Workers API, S3 API, r2.dev) | same |
| R2 other | Delete and AbortMultipartUpload are free; 100k buckets included, then $0.10/bucket/mo | same |
| R2 limits | Object up to 4.995 TiB; single PUT up to 5 GiB; **max 10,000 multipart parts** | https://developers.cloudflare.com/r2/platform/limits/ |
| Workers AI | $0.011 per 1,000 Neurons; 10k Neurons/day free. Llama 3.1 8B $0.282 in / $0.827 out per MTok; Llama 3.1 70B FP8 fast $0.293 / $2.253; Llama 3.2 11B Vision $0.049 / $0.676 | https://developers.cloudflare.com/workers-ai/platform/pricing/ |
| Containers (beta) | $0.000020/vCPU-s; $0.0000025/GiB-s; $0.00000007/GB-s disk; included 375 vCPU-min, 25 GiB-h, 200 GB-h. Largest instance: standard-4 (4 vCPU / 12 GiB). Egress $0.025/GB NA/EU with 1 TB included. No GPU listed | https://developers.cloudflare.com/containers/pricing/ |

### 3.2 Supabase

| Item | Price | Source |
|---|---|---|
| Plans | Free $0; **Pro from $25/mo**; Team from $599/mo; Enterprise custom | https://supabase.com/pricing |
| Auth MAU | Free 50k; Pro/Team 100k included, then **$0.00325/MAU** | same |
| DB disk | Pro: 8 GB included, then $0.125/GB (gp3). io2: $0.195/GB | https://supabase.com/pricing, https://supabase.com/docs/guides/platform/compute-and-disk |
| File storage | Pro: 100 GB included, then $0.0213/GB; max upload 500 GB on Pro | https://supabase.com/pricing |
| Egress | Pro: 250 GB uncached included then $0.09/GB; cached 250 GB then $0.03/GB | same |
| Compute add-ons (monthly) | Micro $10 (covered by $10 credit), Small $15, Medium $60, Large $110 (2 dedicated vCPU / 8 GB), XL $210, 2XL $410, 4XL $960, 8XL $1,870, 12XL $2,800, 16XL $3,730 | https://supabase.com/docs/guides/platform/compute-and-disk |
| PITR | $100/mo per 7 days of retention | https://supabase.com/pricing |
| Branching | $0.01344 per branch-hour | same |
| Edge Functions | Pro: 2M invocations included, then $2/M | same |
| Realtime | Pro: 500 concurrent connections included then $10 per 1,000; 5M messages included then $2.50/M | same |
| Resumable uploads | tus protocol; **6 MB chunks** required; upload URL valid **24 h**; one client per upload URL | https://supabase.com/docs/guides/storage/uploads/resumable-uploads |

### 3.3 PostgreSQL + PostGIS hosting

| Provider | Price points | PostGIS | Source |
|---|---|---|---|
| Supabase | see 3.2 (Pro $25 + compute) | Yes (Postgres extension). *Not re-verified on a Supabase page today; Neon's support is verified below* | https://supabase.com/pricing |
| Neon | Launch $0.106/CU-h; Scale $0.222/CU-h; storage $0.35/GB-mo; instant-restore history $0.20/GB-mo; 500 GB egress/project then $0.09/GB; no minimum | **Yes, listed on all plans** | https://neon.com/pricing |
| AWS RDS PostgreSQL (us-east-1) | db.t4g.micro $0.016/h; db.t4g.medium $0.065/h (Multi-AZ $0.129); db.m7g.large $0.168/h (Multi-AZ $0.337); db.r7g.large $0.239/h (Multi-AZ $0.478); gp3 $0.115/GB-mo (Multi-AZ $0.23); backup beyond the free allocation $0.095/GB-mo | Yes (AWS-documented extension; not re-verified) | AWS Price List API, https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonRDS/current/us-east-1/index.json |
| AWS Aurora PostgreSQL | Serverless v2 $0.12/ACU-h (I/O-Optimized $0.16); storage $0.10/GB-mo (I/O-Optimized $0.225); db.t4g.medium $0.073/h; db.r7g.large $0.276/h | as above | same |
| Crunchy Bridge | Hobby-0 $9/mo, Hobby-1 $18 … Standard-8 $140, Standard-16 $280, Standard-32 $560 | Yes (*not verified*) | **Estimate**: the official calculator (https://www.crunchydata.com/pricing/calculator) would not render. Figures come from a search summary of the official table. Crunchy Data is now part of Snowflake, so confirm before relying on them |
| Render Postgres | 1 CPU/2 GB $40; 2 CPU/8 GB $100; 4 CPU/16 GB $200; storage $0.30/GB | n/a | https://render.com/pricing |
| Fly Managed Postgres | Developer $4/mo; Basic $38/mo + $0.28/GB | n/a | https://docs.fly.io/about/pricing |

**Example at 10k users (≈60 GB DB, about 2 vCPU / 8 GB):**
- Supabase Pro + Large: $25 + $100 net of credit + $6.50 disk ≈ **$132**. Auth is included.
- RDS m7g.large Single-AZ: $0.168 × 730 = $122.6, plus 100 GB gp3 at $11.50 ≈ **$134**. Auth is not included.
- Neon Launch at 2 CU 24/7: 1,460 CU-h × $0.106 = $154.8, plus 60 GB × $0.35 = $21 ≈ **$176**.

### 3.4 Redis / Valkey

| Provider | Price | Source |
|---|---|---|
| Upstash Redis | Free: 500k commands/mo, 256 MB. PAYG: **$0.20 per 100k commands**, $0.25/GB storage, 200 GB bandwidth free then $0.03/GB. Fixed plans: 250 MB $10, 1 GB $20, 5 GB $100 | https://upstash.com/pricing/redis |
| AWS ElastiCache Valkey (us-east-1) | cache.t4g.micro $0.0128/h (~$9.34/mo); t4g.small $0.0256/h; m7g.large $0.1264/h; r7g.large $0.1752/h. Serverless: $0.084/GB-h data + $0.0023/M ECPU | AWS Price List API, https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonElastiCache/current/us-east-1/index.json |

### 3.5 Python/FastAPI container hosting

| Platform | Compute price | Egress | Source |
|---|---|---|---|
| Fly.io (iad/ewr) | shared-cpu-1x 256 MB $2.19/mo; 1 GB $6.70; shared-2x 2 GB $13.39; performance-1x 2 GB $33; performance-2x 4 GB $66; extra RAM $6/GB-mo; volumes $0.15/GB-mo | **$0.02/GB NA/EU**, $0.04 APAC/SA, $0.12 Africa/India | https://docs.fly.io/about/pricing |
| Railway | Hobby $5 (incl. $5 usage); Pro $20 (incl. $20 usage); ~$20/vCPU-mo; ~$10/GB RAM-mo; volumes ~$0.15/GB-mo | $0.05/GB | https://railway.com/pricing |
| Render | Pro workspace $25/mo + instances: 1 CPU/2 GB $25; 2 CPU/4 GB $85; 4 CPU/8 GB $175 | Pro 25 GB included, then **$0.15/GB** | https://render.com/pricing |
| Google Cloud Run (us-central1, Tier 1) | Request-based: CPU $0.000024/vCPU-s, memory $0.0000025/GiB-s, $0.40/M requests. Instance-based and **Jobs**: $0.000018/vCPU-s, $0.000002/GiB-s. Jobs free tier 240k vCPU-s and 450k GiB-s. Delayed Jobs $0.0000126/vCPU-s | GCP network egress (see 3.6) | https://cloud.google.com/run/pricing |
| AWS ECS Fargate (us-east-1) | x86 $0.04048/vCPU-h + $0.00445/GB-h; ARM $0.03238/vCPU-h + $0.00356/GB-h; Spot "up to 70%" off | AWS egress (see 3.6) | https://aws.amazon.com/fargate/pricing/ |
| AWS Lambda (us-east-1) | $0.0000166667/GB-s (x86); $0.20/M requests; free 1M requests + 400k GB-s/mo | AWS egress | https://aws.amazon.com/lambda/pricing/ |
| AWS Batch / Google Batch | **No additional charge**; you pay for the underlying compute | — | https://aws.amazon.com/batch/pricing/, https://cloud.google.com/batch/pricing |

### 3.6 Object storage, CDN and egress (big-3 clouds)

| Item | Price | Source |
|---|---|---|
| S3 Standard (us-east-1) | $0.023/GB-mo first 50 TB; $0.022 next 450 TB; $0.021 over 500 TB | AWS Price List API, https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonS3/current/us-east-1/index.json |
| S3 Standard-IA | $0.0125/GB-mo; retrieval $0.01/GB; early-delete charge before 30 days | same |
| S3 Glacier Instant Retrieval | $0.004/GB-mo; retrieval $0.03/GB; 90-day early-delete | same |
| S3 Glacier Flexible Retrieval | $0.0036/GB-mo; standard retrieval $0.01/GB | same |
| S3 Deep Archive tier | **$0.00099/GB-mo** (verified as the Intelligent-Tiering Deep Archive Access rate; the Deep Archive storage class is assumed to match, *estimate*); retrieval $0.02/GB standard, $0.0025/GB bulk; lifecycle transition $0.05 per 1,000 | same |
| S3 requests | PUT/COPY/POST/LIST $0.005 per 1,000; GET $0.0004 per 1,000 | same |
| AWS internet egress | First 100 GB/mo free (global); **$0.09/GB** first 10 TB; $0.085 next 40 TB; $0.07 next 100 TB; $0.05 over 150 TB | AWS Price List API, https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AWSDataTransfer/current/us-east-1/index.json |
| CloudFront PAYG (US/EU) | **$0.085/GB** first 10 TB; $0.080 next 40 TB; $0.060 next 100 TB; $0.040 to 500 TB | AWS Price List API, https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonCloudFront/current/index.json |
| CloudFront flat-rate plans | Free $0 (100 GB, 1M requests); **Pro $15/mo (50 TB, 10M requests)**; Business $200 (50 TB, 125M requests); Premium $1,000. Per distribution, "no overage charges" | https://aws.amazon.com/cloudfront/pricing/ |
| S3 multipart limits | Parts **5 MiB–5 GiB** (last part may be smaller); **10,000 parts**; max object 48.8 TiB | https://docs.aws.amazon.com/AmazonS3/latest/userguide/qfacts.html |
| GCS operations | Standard: Class A $0.005/1k, Class B $0.0004/1k. Nearline $0.01/$0.001; Coldline $0.02/$0.01; Archive $0.05/$0.05 | https://cloud.google.com/storage/pricing |
| GCS retrieval and minimums | Nearline $0.01/GiB (30 days), Coldline $0.02/GiB (90 days), Archive $0.05/GiB (365 days) | same |
| GCS storage | Dual-region example $0.022/GB-mo. **Regional Standard ≈ $0.020/GB-mo is an *estimate*:** the regional table did not render | same |
| GCP internet egress (premium tier, worldwide excl. Asia/Australia) | **$0.12/GiB** 0–10 TiB; $0.11 10–150 TiB; $0.08 above | same |
| Azure Blob (East US, LRS) | Hot $0.0208/GB-mo; Cool $0.0152; Cold $0.0036; Archive $0.00099 | Azure Retail Prices API, https://prices.azure.com/api/retail/prices (filter: General Block Blob v2, eastus) |
| Azure internet egress | First 100 GB free; then **$0.087/GB** (Microsoft network) or $0.08/GB (Internet routing) for the first 10 TB tier | same API (service: Bandwidth, eastus) |
| Hetzner Object Storage (EU) | €6.49/mo base including 1 TB storage + 1 TB egress; then €0.0087/TB-h (≈ €6.35/TB-mo ≈ $6.87/TB-mo); egress overage €1.00/TB; S3 API calls free | https://www.hetzner.com/storage/object-storage/ |

### 3.7 GPU providers

| Provider | Instance / GPU | Price | Source |
|---|---|---|---|
| AWS EC2 (us-east-1, Linux on-demand) | g6.xlarge (1× L4, 4 vCPU, 16 GiB) | **$0.8048/h** | AWS pricing JSON, https://b0.p.awsstatic.com/pricing/2.0/meteredUnitMaps/ec2/USD/current/ec2-ondemand-without-sec-sel/US%20East%20(N.%20Virginia)/Linux/index.json |
| | g6.2xlarge / g6.4xlarge (1× L4) | $0.9776 / $1.3232/h | same |
| | g5.xlarge (1× A10G) / g5.2xlarge | $1.006 / $1.212/h | same |
| | g6e.xlarge (1× L40S) | $1.861/h | same |
| | g4dn.xlarge (1× T4) | $0.526/h | same |
| AWS EC2 Spot (us-east-1 snapshot) | g6.xlarge $0.105; g6.2xlarge $0.1259; g5.xlarge $0.5006; g4dn.xlarge $0.2204 | Market price; **changes constantly** | https://website.spot.ec2.aws.a2z.com/spot.js |
| Google Cloud Run (GPU, Services/Jobs) | NVIDIA L4 | **$0.0001867/s ($0.672/h)** non-zonal; $0.0002909/s with zonal redundancy. Billed on top of CPU/memory (L4 needs ≥4 vCPU / 16 GiB, per GCP docs, *not re-verified*) | https://cloud.google.com/run/pricing |
| | RTX PRO 6000 | $0.00036522/s ($1.315/h) non-zonal; $0.00056913/s zonal | same |
| Azure (East US) | NC4as T4 v3 (1× T4) | $0.526/h; Spot $0.1804; Low Priority $0.105 | Azure Retail Prices API |
| | NV36ads A10 v5 (1× A10) | $3.20/h; Spot $0.591 | same |
| RunPod Pods | L4 | $0.44 (Community) / $0.69 (Secure) per h | https://www.runpod.io/pricing |
| | RTX 4090 / RTX 5090 / A40 / L40S | $0.34/$0.89; $0.69/$1.39; $0.35/$0.59; $0.79/$1.09 | same |
| | A100 80 GB PCIe / H100 SXM | $1.19/$2.09; $2.69/$4.39 | same |
| RunPod Serverless | 24 GB tier (L4/A5000/3090) **$0.75/h**; 24 GB RTX 4090 $1.34/h; 48 GB (A6000/A40) $1.22/h; 80 GB A100 $2.99/h | Network volume $0.07/GB-mo (<1 TB). **Egress not stated** | same |
| Modal | T4 $0.000150/s ($0.54/h); **L4 $0.000206/s ($0.74/h)**; A10 $0.99/h; L40S $1.99/h; A100 80 GB $2.69/h; H100 $4.29/h. CPU $0.0000131/physical-core-s; memory $0.00000222/GiB-s. Starter $0/mo with $30 credit; Team $250/mo with $100 credit | | https://modal.com/pricing |
| Lambda | 1× A10 $1.29/h; A6000 $1.09; A100 40 GB $1.99; GH200 $2.59; H100 PCIe $3.79; H100 SXM $4.89; B200 $7.99 | Egress not stated | https://lambda.com/pricing |
| Vast.ai (marketplace snapshot; on-demand 1-GPU offers) | RTX 4090: median $0.432 (min $0.296). RTX 3090: median $0.216. L4: median $0.331 (n=10). RTX 5090: median $0.611. A100 SXM4: median $0.802. H100 SXM: median $3.405 | **Fluctuates hourly.** Pulled from the public marketplace search API, https://console.vast.ai/api/v0/bundles/ (pricing page: https://vast.ai/pricing). Interruptible instances "50%+ cheaper" | as stated |
| CoreWeave | GH200 (1 GPU) $6.50/h; 8× L40S $26.40/h; 8× A100 $33.92/h; 8× H100 $64.56/h. **Egress free** | Mostly 8-GPU nodes; aimed at enterprise | https://www.coreweave.com/pricing |
| Hetzner dedicated GPU | **GEX45**: RTX PRO 4000 Blackwell 24 GB, i5-13500, 64 GB, **€214/mo** + €209 setup (≈ $231.5/mo). GEX63: RTX PRO 6000 96 GB €999/mo + €999 setup. GEX131 from €1,499. Unlimited traffic | | https://www.hetzner.com/dedicated-rootserver/matrix-gpu/ |

### 3.8 Dedicated CPU servers

| Provider | Model | Price | Source |
|---|---|---|---|
| Hetzner AX | AX42 €99/mo (+€49 setup); AX102 €259 (+€129); AX162 €614 (+€304). CPUs range from Ryzen 7 PRO 8700GE to EPYC 9454P; the page does not map CPU to model | | https://www.hetzner.com/dedicated-rootserver/matrix-ax/ |
| Hetzner Cloud | Regular Performance from €5.49/mo; Cost-Optimized from €5.99; General Purpose (dedicated vCPU) from €36.99 | | https://www.hetzner.com/cloud/ |
| OVHcloud | Advance-1 (EPYC 4245P, 6c/12t, 32–256 GB) from $189/mo, setup equal to the first month. The rest of the table did not render | | https://www.ovhcloud.com/en/bare-metal/prices/ |

### 3.9 AI model pricing (per million tokens)

| Provider / model | Input | Output | Notes | Source |
|---|---:|---:|---|---|
| **Claude Haiku 5.5** (prompts ≤100k tokens) | $0.10 | $0.50 | Cache hit $0.01. Batch $0.05/$0.25. Prompts over 100k: $0.50/$2.50 | https://platform.claude.com/docs/en/about-claude/pricing |
| **Claude Sonnet 5.5** | $2.00 | $10.00 | Cache hit $0.10 (0.05×). Batch $1/$5 | same |
| Claude Opus 5.5 | $4.00 | $20.00 | Cache hit $0.20. Batch $2/$10 | same |
| Claude Haiku 4.5 | $1.00 | $5.00 | | same |
| Claude image tokens | ⌈w/28⌉ × ⌈h/28⌉ visual tokens. A 768×576 image is 588 tokens. Standard tier caps at 1,568 tokens; high-res tier (Claude 4.7+) caps at 4,784 | | Haiku 5.5 supports vision | https://platform.claude.com/docs/en/build-with-claude/vision |
| OpenAI gpt-6.3-astra (flagship) | $8.00 | $40.00 | Cached $0.40. Batch 50% | https://developers.openai.com/api/docs/pricing |
| OpenAI gpt-5.4-mini | $0.75 | $4.50 | Cached $0.075 | same |
| OpenAI gpt-5.4-nano | $0.20 | $1.25 | Cached $0.02 | same |
| Google Gemini 3.8 Flash | $0.75 → **$1.50 from 2027-01-01** | $3.75 → $7.50 | Batch 50% | https://aistudio.google.com/docs/pricing |
| Google Gemini 3.5 Flash-Lite | $0.30 | $2.50 | Batch $0.15/$1.25 | same |
| Google Gemini 3.1 Flash-Lite | $0.25 | $1.50 | | same |
| Google Gemini 3.1 Pro Preview | $2.00 (≤200k) | $12.00 | | same |
| Cloudflare Workers AI Llama 3.1 8B | $0.282 | $0.827 | Costs more than Haiku 5.5 | https://developers.cloudflare.com/workers-ai/platform/pricing/ |
| **Apple Foundation Models (on-device)** | **$0** | **$0** | About 3B parameters; guided generation (`@Generable`), tool calling, 15 languages; inference described as "free of cost". The on-device model has a vision encoder, but **whether the public framework accepts image input is not verified** | https://machinelearning.apple.com/research/apple-foundation-models-2025-updates |

**Per-job AI cost (computed from the rows above):**

| Job | Tokens | Model | Cost/job |
|---|---|---|---:|
| Photo tag (768×576 image + 250-token prompt, 80-token JSON out, Batch API) | 838 in / 80 out | Haiku 5.5 batch | (838×$0.10 + 80×$0.50)/1M × 0.5 = **$0.000062** |
| Same, standard API | | Haiku 5.5 | $0.000124 |
| Estimate draft (30k in, of which 19.8k cached price book + RoomPlan summary; 3k out) | 30k / 3k | Sonnet 5.5 | 10.2k×$2 + 19.8k×$0.10 + 3k×$10, all /1M = **$0.0524** |
| Same | | Haiku 5.5 | ≈ $0.0027 |
| Same (40k in, 50% cached, 4k out) | | Opus 5.5 | **$0.164** |
| Weekly summary (8k in / 1k out) | | Haiku 5.5 | $0.0013 |

### 3.10 Observability, email, push

| Service | Price | Source |
|---|---|---|
| Sentry | Developer free (5k errors). **Team $26/mo annual ($29 monthly)**; Business $80 annual ($89 monthly). All include 50k errors (Developer 5k), 5M spans, 50 replays, 5 GB logs, 1 GB attachments. Overage: errors from $0.000363 each; spans $0.000002; replays $0.00375; logs $0.50/GB | https://sentry.io/pricing/ |
| Grafana Cloud | Free: 10k series, 50 GB each of logs/traces/profiles, 14-day retention, 3 users. **Pro: $19/mo platform fee** plus $6.50 per 1k series above 10k; logs/traces $0.05/GB processed + $0.40/GB written + $0.10/GB retained above 50 GB; $8 per extra user; 13-month metrics retention, 30 days for logs/traces | https://grafana.com/pricing/ |
| OpenTelemetry | Open-source SDKs and Collector; no licence fee (it is software, not a service) | https://opentelemetry.io |
| Amazon SES | **$0.0001 per recipient ($0.10 per 1,000)** | AWS Price List API, https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonSES/current/us-east-1/index.json |
| Resend | Free 3k/mo (100/day); Pro $20 for 50k, $35 for 100k; Scale $90 for 100k … $650 for 1M; overage $0.90–$0.46 per 1k | https://resend.com/pricing |
| APNs push | No per-message fee, but requires the Apple Developer Program. *Estimate: Apple pages not fetched today* | — |

### 3.11 Optional licensing and human services

| Item | Price | Source |
|---|---|---|
| ODA membership: Commercial | $3,000 first year, $2,250 renewal; Drawings, IFC, Architecture, Publish, Visualize SDKs; **limited** commercial use | https://www.opendesign.com/pricing.md |
| ODA membership: Sustaining | **$7,500 first year, $4,500 renewal**; unlimited commercial use; adds Open Cloud | same |
| ODA membership: Founding | $37,500 first year, $18,000 renewal; adds source code | same |
| ODA extensions | BimRv (Revit) $6,250 (Sustaining); SCAN-TO-BIM (in development) $40,000 | same |
| Outsourced 2D CAD from scans | $0.15–$0.35 per sq ft (vendor guide) | https://www.thefuture3d.com/learn/as-built-drawings-cost (*estimate*: vendor's market estimate, not a quote) |
| Outsourced Revit/BIM | LOD 200 $0.15–0.25; LOD 300 $0.25–0.45; LOD 400 $0.45–0.75 per sq ft; ~$2,500 firm minimum | same (*estimate*) |
| Freelance marketplace | Example listing LOD 300 at about $50 per 1,000 sq ft (≈$0.05/sq ft) | Search summary of fiverr.com listings (*estimate*; single-seller listing, quality unknown) |

### 3.12 Resumable upload protocols

| Protocol | Key facts | Fit for Archisign |
|---|---|---|
| **S3 multipart → R2 (recommended)** | Up to 10,000 parts; single PUT ≤5 GiB; object ≤4.995 TiB (R2). S3 parts are 5 MiB–5 GiB. Presigned UploadPart URLs; the client keeps `uploadId` and part ETags and resumes with ListParts | Works with iOS background `URLSession` per part. With 16 MiB parts the limit is about 160 GiB per object, far above need. No Worker body limits because the bytes never pass through a Worker |
| tus 1.0 | HEAD gives `Upload-Offset`; PATCH sends chunks; extensions for creation, expiration (`Upload-Expires`), checksum (SHA-1 required; mismatch returns 460), termination and concatenation (https://tus.io/protocols/resumable-upload) | Good protocol, but needs a tus server or Supabase Storage (6 MB chunks, 24 h URL validity, $0.0213/GB storage + $0.09/GB egress). Use it only if we keep files in Supabase Storage |
| Supabase Storage S3/multipart | Supabase also exposes an S3-compatible API (*not verified today*) | Not recommended for large 3D bundles because of egress price |

---

## 4. Architecture recommendations

### 4.1 Split: lightweight edge vs heavy workers

```
 iOS app (local-first: SQLite/SwiftData outbox, background URLSession)
   │  1. auth (Supabase Auth JWT)
   │  2. POST /uploads → Worker returns presigned R2 multipart URLs (tenant-scoped key)
   │  3. PUT parts directly to R2  ──────────────────────────►  R2 bucket(s)
   │  4. POST /jobs (idempotency key) → Worker validates, writes job row, enqueues
   ▼
 Cloudflare Workers (edge API, TypeScript)
   ├─ Supabase Postgres (+PostGIS): RLS-scoped queries; job table = source of truth
   ├─ Cloudflare Queues: job dispatch, retries, dead-letter queue
   └─ Durable Objects (optional): per-property live progress / collaboration fan-out
        │
        ▼
 Control plane: FastAPI on Fly.io (Python)
   ├─ light CPU jobs: plan generation, DXF/DWG/IFC export, PDF, estimate compute
   ├─ dispatches GPU jobs → RunPod Serverless / Modal (later + Hetzner GEX45 pool)
   └─ LLM calls (Claude Batch for tagging; Sonnet for estimates)
        │
        ▼
 GPU workers (stateless containers: Open3D TSDF, registration, texture baking, splats)
   read inputs from R2 → write stage checkpoints to R2 → write outputs to R2 → callback
```

- **Edge (Workers)** does authn/z, presigning, CRUD proxying, share-link resolution, webhook intake and queue producing. It stays below the 30 s default CPU budget.
- **Heavy workers** pull jobs. They never accept user traffic directly. They use short-lived (≤1 h) presigned R2 URLs limited to the job's prefix.
- **Postgres-backed job state machine:** `queued → running(stage n) → succeeded | failed | cancelled`, with `attempt`, `heartbeat_at`, `checkpoint_key` and `cancel_requested`.

### 4.2 On-device vs cloud decision table

| Task | Where | Why / trigger for cloud |
|---|---|---|
| RoomPlan capture, parametric room model, measurements | **On-device** | Real-time, free, works offline |
| LiDAR mesh (ARKit scene reconstruction), quick decimation and GLB/USDZ preview | **On-device** | Saves upload and CPU. The cloud makes final, standardized exports |
| 2D floor plan preview from RoomPlan JSON | **On-device** | Cloud only for CAD-grade DXF/DWG/IFC |
| DXF/DWG/IFC/PDF export (branded, multi-sheet) | **Cloud CPU** | Consistent output; licensed SDKs (ODA) cannot ship cheaply in the app |
| Multi-room / multi-session registration | **Cloud CPU/GPU** | Needs all rooms; runs long |
| TSDF fusion from depth frames, texture baking | **Cloud GPU** (opt-in) | Only for "high-fidelity" requests. **Depth frames are uploaded only when this is requested** |
| Photogrammetry / Gaussian splats | **Cloud GPU** (premium add-on) | 10–30 GPU-minutes. Price it as an add-on |
| Photo compression (HEIC/downscale), thumbnails, EXIF and geotag | **On-device** before upload | Cuts storage, ops and server CPU |
| Photo tagging / classification | **On-device first** (Apple Vision; Foundation Models if image input is available) → **cloud fallback**: Haiku 5.5 Batch | Cloud cost is about $0.000062/photo |
| Short captions, notes clean-up, offline summaries | **On-device** (Foundation Models, $0) | |
| Estimate drafting (price book, line items) | **Cloud LLM** (Sonnet 5.5 + caching; Haiku 5.5 for the first draft) | Needs a large context and the tenant price book |
| Search, sharing, client portal, audit | **Cloud** | Multi-device and multi-user |

### 4.3 Multi-tenant isolation
- **Data:** every table carries `org_id`. Postgres **RLS** policies use JWT claims (`org_id`, `role`), and the Workers pass the user JWT through. Service-role keys exist only in the control plane. PostGIS geometry is per property and also RLS-scoped.
- **Objects:** key layout `org/{org_id}/prop/{property_id}/{bundle|derived|photos}/{sha256}`. A Worker issues presigned URLs only after an authz check. URLs are short-lived and scoped to one key. There are no public buckets. Share links go through a Worker that checks a signed token.
- **Enterprise option:** a dedicated R2 bucket per enterprise tenant (100k buckets included in R2 pricing) and optional regional or jurisdictional buckets for data residency.
- **Workers:** one job per container, ephemeral disk wiped at the end, no cross-tenant caches, and an audit row for every job.

### 4.4 Resumable uploads and offline sync
- **Bundle packaging:** pack depth frames per room into one zstd tar (≈45 MB) instead of about 1,350 small files. This cuts R2 Class A operations by about 1,000× per room. Photos stay individual objects so they can be viewed on their own.
- **Content-addressed blobs** (SHA-256) give dedupe and idempotent retries. The server verifies checksums at `CompleteMultipartUpload`.
- **Client state:** keep `uploadId`, part size (16 MiB) and completed part ETags in the local DB. On resume, call ListParts and upload only missing parts. Large depth uploads default to Wi-Fi + charging.
- **Incomplete uploads:** a nightly sweeper aborts multipart uploads older than 7 days. AbortMultipartUpload is free on R2.
- **Offline-first:** local SQLite with an outbox of mutations. IDs are UUIDv7 generated on the client. Every mutation is idempotent (`Idempotency-Key`). Conflicts resolve last-writer-wins per field with a server timestamp; estimates and line items get a conflict flag instead of being overwritten silently.

### 4.5 Queues, checkpoints, cancellation, retries, autoscaling
- **Queue:** Cloudflare Queues (retention up to 14 days) carries job IDs only; the payload lives in Postgres and R2. For under about 1k users, a Postgres queue (`SELECT … FOR UPDATE SKIP LOCKED`) is enough and costs nothing extra.
- **Checkpoints:** each pipeline stage (ingest → align → fuse → mesh → texture → export) writes `checkpoints/{job}/{stage}.tar.zst` to R2 and updates `checkpoint_key`. A retry resumes from the last stage. This is required before using **Spot or interruptible GPUs** (AWS g6 Spot snapshot $0.105/h vs $0.8048 on-demand).
- **Cancellation:** `cancel_requested=true` in Postgres. Workers poll it every 10–30 s along with the heartbeat, stop at the next safe point, and mark `cancelled`. Billing for GPU time stops with the container.
- **Retries:** exponential backoff (30 s, 2 min, 10 min), maximum 3 attempts, then the dead-letter queue and an alert. Errors are classed as retryable (OOM, preemption, 5xx) or terminal (bad input).
- **Timeouts:** per-stage wall-clock limits, and the job is killed after 2× its expected time.
- **Autoscaling:** serverless GPU scales to zero. At ≥10k users, run a small **dedicated baseline pool** (Hetzner GEX45) sized to the p50 load and send overflow to serverless. FastAPI on Fly autoscales machines on queue depth.

### 4.6 Lifecycle tiers (used in the cost model)

| Data class | Hot (R2 Standard) | Infrequent (R2 IA, 30-day minimum) | Archive (S3 Deep Archive tier or Hetzner Object Storage) | Delete |
|---|---|---|---|---|
| Depth frames | until reconstruction succeeds, at most 30 days | — | — | **30 days** (N configurable) |
| Raw scan bundle (PLY, scan photos, RoomPlan) | 0–30 days | 30–180 days | after 180 days, one tar per property | on account deletion; review for accounts inactive >12 months |
| Site photos (originals) | 0–60 days | after 60 days | optional after 12 months | on request / retention policy |
| Thumbnails, derived meshes, GLB, plans | always | — | — | with the property |
| Cached exports (DXF/PDF) | 90 days | — | — | regenerate on demand |
| Logs/traces | 30 days (Grafana Pro default) | — | — | |

R2 has no archive class of its own. Archived tars live in S3 Deep Archive, about $0.99/TB-mo, which needs an AWS account. Restores take hours (*per AWS docs, not re-verified*). An EU alternative is Hetzner Object Storage at about $6.87/TB-mo.

### 4.7 Backups and DR

| Asset | Mechanism | RPO | RTO |
|---|---|---|---|
| Postgres | Supabase daily backups (*included on Pro per Supabase docs; not re-verified*). **PITR add-on $100/mo** from 10k users. Nightly logical dump to a second provider | ≤ 2 min with PITR; 24 h without | ≤ 1 h |
| Derived outputs and thumbnails (R2) | Nightly incremental copy to a second provider (Hetzner Object Storage or S3) | 24 h | 4–8 h |
| Raw bundles | Single copy in R2 until archived; the archive tar is the second copy | 24 h | hot: minutes; archived: 12–48 h (*estimate*) |
| Infrastructure | IaC (Terraform/Wrangler/Fly configs) in git; secrets in a vault | — | ≤ 4 h to rebuild |

Run a quarterly restore drill: restore one tenant into staging.

### 4.8 Observability
- **iOS:** Sentry SDK (crashes, ANRs, upload failures) with breadcrumbs for scan sessions. On-device logs are uploaded only on error.
- **Backend:** OpenTelemetry SDKs in Workers, FastAPI and the GPU containers → OTLP → Grafana Cloud (traces, logs, metrics). Sentry handles exceptions.
- **Key SLOs:** upload success rate, job p95 duration per stage, GPU cost per job, queue age, and LLM cost per tenant (tag token usage per `org_id`).
- **Cost:** about $45/mo until roughly 10k users, then $0.01/user/mo (see the model).

---

## 5. Hosting option comparison (summary)

| Need | Best value | Runner-up | Avoid / why |
|---|---|---|---|
| Large-file delivery (3D, photos) | **R2** (egress $0) | CloudFront flat-rate Pro ($15, 50 TB) in front of S3, to watch | S3/GCS/Azure direct ($0.087–$0.12/GB) |
| Edge API | **Workers** | Cloud Run (request-based) | — |
| Postgres + PostGIS + Auth | **Supabase Pro** | Neon (staging/branches, scale-to-zero); RDS when moving to AWS | Aurora Serverless v2 for a small DB: $0.12/ACU-h minimum floor |
| Python API / light jobs | **Fly.io** ($0.02/GB egress) | Cloud Run Jobs (free tier, CUDs); Railway | Render ($0.15/GB egress) for download-heavy endpoints |
| Bursty GPU | **RunPod Serverless / Modal** | Cloud Run Jobs L4 ($0.672/h + CPU/mem) | Lambda/CoreWeave: oversized for 5–30 min jobs |
| Steady GPU baseline | **Hetzner GEX45** (€214/mo ≈ $0.32/h at 100% use) | AWS g6 Spot with checkpoints | AWS g6 on-demand 24/7 ($587/mo) |
| Cold archive | **S3 Deep Archive tier** ($0.00099/GB-mo) | Azure Archive ($0.00099); Hetzner Object Storage (EU, ≈$0.0069) | Keeping cold data in R2 Standard |

---

## 6. Per-user unit economics (Base scenario, shown step by step)

| Quantity | Formula | Value |
|---|---|---:|
| Properties / user / mo | 0.5×0.5 + 0.4×2 + 0.1×8 | 1.85 |
| Site photos / user / mo | 0.5×150 + 0.4×300 + 0.1×500 | 245 |
| Raw (excl. depth) GB added | 1.85 × 1.1 | 2.035 |
| Depth GB added | 1.85 × 25% × 0.4 | 0.185 |
| Derived GB added | 1.85 × (1.1 + 0.25×0.4) × 15% | 0.333 |
| Site photo GB added | 245 × 1.5 MB | 0.368 |
| **Total GB added / user / mo** | | **2.92** |
| Hot GB at month 12 | depth 0.185 + raw 2.035 + photos 2×0.368 + derived 12×0.333 | 6.95 |
| IA GB at month 12 | raw 5×2.035 + photos 10×0.368 | 13.85 |
| Archive GB at month 12 | raw 6×2.035 | 12.21 |
| **Storage $ / user / mo** | 6.95×0.0185 + 13.85×0.01 + 12.21×0.00099 + archive PUTs | **$0.279** |
| GPU hours / user / mo | 1.85 × 25% × 15/60 | 0.116 |
| **GPU $ / user / mo** | 0.116 × $0.8625 | **$0.100** |
| **CPU $ / user / mo** | (1.85×180 s + 245×0.3 s) × $0.000022 | **$0.009** |
| Estimate-draft AI | 1.85 × $0.0524 | $0.097 |
| Tagging AI | (245 + 1.85×100) photos × $0.000062 | $0.027 |
| Weekly summaries | 4 × $0.0013 | $0.005 |
| **AI $ / user / mo** | | **$0.129** |
| Egress GB / user / mo (R2: $0) | 0.333×3 + 0.368×0.3 | 1.11 GB ($0.094 if served via CloudFront PAYG) |

Variable cost is about **$0.52/user/mo**. Fixed and step costs (Supabase, Fly, observability, staging) add $0.06–$1.30 per user, depending on scale.

---

## 7. Monthly cost model

All figures are month 12 of a constant active-user base, in USD per month. Line-item prices come from §3. Sizing steps for Supabase compute, Fly machines and staging are *estimates* of required capacity; their unit prices are verified. A spreadsheet-style recompute takes under a minute from §2 + §3.

### 7.1 Summary

| Active users | Low total | **Base total** | High total | Low $/user | **Base $/user** | High $/user |
|---:|---:|---:|---:|---:|---:|---:|
| 100 | $136 | **$182** | $438 | $1.36 | **$1.82** | $4.38 |
| 1,000 | $247 | **$739** | $3,227 | $0.25 | **$0.74** | $3.23 |
| 10,000 | $1,400 | **$6,134** | $30,327 | $0.14 | **$0.61** | $3.03 |
| 50,000 | $5,389 | **$28,819** | $149,231 | $0.11 | **$0.58** | $2.98 |
| 100,000 | $10,461 | **$57,502** | $299,161 | $0.10 | **$0.58** | $2.99 |

### 7.2 Base scenario detail

| Line item | 100 | 1,000 | 10,000 | 50,000 | 100,000 |
|---|---:|---:|---:|---:|---:|
| Object storage (R2 hot + IA, S3 Deep Archive) | $27.93 | $279 | $2,793 | $13,964 | $27,927 |
| Storage ops + IA retrieval (5% of IA read/mo) | $1.58 | $15.81 | $158 | $791 | $1,581 |
| Egress (R2 = $0) | $0 | $0 | $0 | $0 | $0 |
| GPU reconstruction | $9.97 | $99.73 | $997 | $4,986 | $9,973 |
| CPU jobs (plans/exports/PDF/thumbnails) | $0.89 | $8.94 | $89.43 | $447 | $894 |
| AI (LLM + vision tagging) | $12.87 | $129 | $1,287 | $6,436 | $12,872 |
| Supabase (Pro + compute + PITR + MAU + disk + egress) | $25.00 | $30.00 | $232 | $629 | $1,339 |
| API: Workers + Queues | $5.00 | $5.00 | $13.40 | $62.22 | $123 |
| FastAPI orchestrator (Fly.io) | $13.40 | $66.00 | $264 | $660 | $1,320 |
| Redis (Upstash PAYG) | $0 | $0 | $9.00 | $49.00 | $99.00 |
| Sentry | $26.00 | $26.00 | $80.00 | $108 | $164 |
| Grafana Cloud | $19.00 | $19.00 | $51.50 | $336 | $709 |
| Email (SES) | $0.10 | $1.00 | $10.00 | $50.00 | $100 |
| Staging/dev environments (*estimate*) | $40.00 | $60.00 | $150 | $300 | $400 |
| **Total / month** | **$182** | **$739** | **$6,134** | **$28,819** | **$57,502** |
| **Per active user** | **$1.82** | **$0.74** | **$0.61** | **$0.58** | **$0.58** |

Supabase sizing used in Base:

| Users | Compute | PITR | MAU fee | DB size | Disk overage | Egress overage |
|---|---|---|---|---|---|---|
| 100 | Micro (covered by credit) | — | $0 | 0.6 GB | $0 | $0 |
| 1,000 | Small | — | $0 | 6 GB | $0 | $0 |
| 10,000 | Large | $100 | $0 | 60 GB | $6.50 | $0 |
| 50,000 | 2XL | $100 | $0 | 300 GB | $36.50 | $67.50 |
| 100,000 | 4XL | $100 | $32.50 (110k MAU) | 600 GB | $74 | $157.50 |

Supabase egress assumes 20 MB of API responses per user per month.

### 7.3 Low scenario detail

| Line item | 100 | 1,000 | 10,000 | 50,000 | 100,000 |
|---|---:|---:|---:|---:|---:|
| Object storage | $5.73 | $57.35 | $573 | $2,867 | $5,735 |
| Storage ops + IA retrieval | $0.60 | $6.02 | $60.18 | $301 | $602 |
| GPU reconstruction | $0.62 | $6.24 | $62.41 | $312 | $624 |
| CPU jobs | $0.23 | $2.28 | $22.85 | $114 | $228 |
| AI (estimates on Haiku 5.5; tagging on-device) | $0.70 | $6.98 | $69.76 | $349 | $698 |
| Supabase | $25.00 | $25.00 | $178 | $414 | $726 |
| API: Workers + Queues | $5.00 | $5.00 | $9.40 | $41.61 | $82.22 |
| FastAPI (Fly.io) | $13.40 | $33.00 | $132 | $330 | $660 |
| Redis | $0 | $0 | $5.00 | $29.00 | $59.00 |
| Sentry | $26.00 | $26.00 | $80.00 | $80.00 | $108 |
| Grafana Cloud | $19.00 | $19.00 | $51.50 | $226 | $489 |
| Email | $0.05 | $0.50 | $5.00 | $25.00 | $50.00 |
| Staging (*estimate*) | $40.00 | $60.00 | $150 | $300 | $400 |
| **Total** | **$136** | **$247** | **$1,400** | **$5,389** | **$10,461** |
| **Per user** | **$1.36** | **$0.25** | **$0.14** | **$0.11** | **$0.10** |

### 7.4 High scenario detail

| Line item | 100 | 1,000 | 10,000 | 50,000 | 100,000 |
|---|---:|---:|---:|---:|---:|
| Object storage | $96.52 | $965 | $9,652 | $48,261 | $96,522 |
| Storage ops + IA retrieval | $3.45 | $34.50 | $345 | $1,725 | $3,450 |
| GPU reconstruction (Cloud Run L4, 50% of properties, 30 min) | $87.21 | $872 | $8,721 | $43,605 | $87,210 |
| CPU jobs | $3.51 | $35.08 | $351 | $1,754 | $3,508 |
| AI (Opus 5.5 estimates ×2 + cloud tagging) | $99.94 | $999 | $9,994 | $49,971 | $99,942 |
| Supabase (incl. read replica at 100k) | $30.00 | $75.50 | $339 | $1,216 | $3,349 |
| API: Workers + Queues | $5.00 | $5.00 | $21.40 | $103 | $205 |
| FastAPI (Fly.io) | $26.80 | $132 | $528 | $1,320 | $2,640 |
| Redis | $0 | $1.00 | $19.00 | $99.00 | $199 |
| Sentry | $26.00 | $26.00 | $80.00 | $164 | $277 |
| Grafana Cloud | $19.00 | $19.00 | $106 | $612 | $1,259 |
| Email | $0.20 | $2.00 | $20.00 | $100 | $200 |
| Staging (*estimate*) | $40.00 | $60.00 | $150 | $300 | $400 |
| **Total** | **$438** | **$3,227** | **$30,327** | **$149,231** | **$299,161** |
| **Per user** | **$4.38** | **$3.23** | **$3.03** | **$2.98** | **$2.99** |

### 7.5 Volume drivers and what lifecycle and egress choices are worth

| Scenario | Users | Properties/mo | GB added/mo | Hot TB | IA TB | Archive TB | Egress TB/mo | Same egress on CloudFront PAYG | Storage with **no** lifecycle | Storage **with** lifecycle | GPU-h/mo |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Base | 100 | 185 | 292 | 0.7 | 1.4 | 1.2 | 0.11 | $9 | $65 | $28 | 12 |
| Base | 1,000 | 1,850 | 2,921 | 7.0 | 13.9 | 12.2 | 1.11 | $94 | $648 | $279 | 116 |
| Base | 10,000 | 18,500 | 29,205 | 69.5 | 138.5 | 122.1 | 11.1 | $943 | $6,484 | $2,793 | 1,156 |
| Base | 50,000 | 92,500 | 146,025 | 347.6 | 692.5 | 610.5 | 55.5 | $4,714 | $32,418 | $13,964 | 5,781 |
| Base | 100,000 | 185,000 | 292,050 | 695.1 | 1,385 | 1,221 | 110.9 | $9,429 | $64,835 | $27,927 | 11,562 |
| Low | 100,000 | 92,500 | 57,168 | 114.3 | 339.5 | 222.0 | 10.7 | $907 | $12,691 | $5,735 | 1,233 |
| High | 100,000 | 290,000 | 1,000,350 | 2,784 | 4,088 | 4,176 | 813.4 | $69,137 | $222,078 | $96,522 | 72,500 |

The CloudFront column uses the flat $0.085/GB first-tier rate and ignores volume tiers, so it is an upper bound. The flat-rate Pro plan ($15 for 50 TB) could undercut it if its terms fit; check the terms.

**Month-24 outlook (Base, 100k users).** The hot and IA windows are bounded, so only derived outputs and archive keep growing:
- Derived outputs: +12 × 33.3 TB × $18.5/TB ≈ +$7.4k.
- Archive: +12 × 203.5 TB × $0.99/TB ≈ +$2.4k.
- Storage total ≈ **$37.7k/mo**, unless a retention policy for inactive accounts applies.

### 7.6 Optional items (not in the totals above)

| Item | Basis | Monthly impact | Per user at 1k / 10k / 100k |
|---|---|---|---|
| ODA Commercial (limited commercial use) | $3,000 year 1 / $2,250 renewal | $250 / $187.50 | $0.25 / $0.025 / $0.0025 |
| **ODA Sustaining** (unlimited commercial use; needed for DWG write at scale) | $7,500 year 1 / $4,500 renewal | $625 / $375 | $0.63 / $0.06 / $0.006 |
| ODA BimRv (Revit) extension | $6,250/yr (Sustaining) | $521 | — |
| Human CAD (2D plans) per property | 1,800 sq ft (*assumption*) × $0.15–0.35 | **$270–$630 per order** | Pass-through; sell as a paid add-on |
| Human Revit LOD 300 per property | 1,800 × $0.25–0.45 | $450–$810 per order (firm minimums of about $2,500 may apply) | Pass-through |
| Freelance LOD 300 (marketplace) | 1,800 × ~$0.05 | ~$90 per order (*estimate*; QA risk) | Pass-through |

DXF-only export can use open-source writers and avoid ODA. DWG/RVT round-tripping is what drives the ODA decision.

---

## 8. Cost-reduction levers (ranked by Base impact at 100k users)

| # | Lever | Estimated saving / month (Base, 100k) | Trade-off |
|---|---|---:|---|
| 1 | **Lifecycle tiering** (depth deleted at 30 d; raw to IA at 30 d and archive at 180 d; photos to IA at 60 d) | **$36.9k** ($64.8k → $27.9k) | Archive restores take hours. Needs an AWS account (or Hetzner) |
| 2 | **R2 zero egress** instead of S3/CloudFront PAYG | **$9.4k** | R2 Standard is $18.5/TB vs S3 $23/TB. R2 is cheaper on both counts |
| 3 | **Dedicated GPU baseline** (≈23× Hetzner GEX45 at 70% use for 11.6k GPU-h) vs serverless | ≈ $4.6k ($10.0k → ≈$5.3k + one-off setup ≈ €4.8k) | Ops burden; EU location; RTX PRO 4000 vs L4 performance *not benchmarked* |
| 4 | **Cold tier on Hetzner Object Storage** instead of R2 IA (≈$6.87 vs $10/TB-mo) | ≈ $4.3k | EU-only; €1/TB egress; a second vendor |
| 5 | **Haiku 5.5 for estimate first drafts**; Sonnet only on "refine" | ≈ $8–9k (≈$0.097 → ≈$0.005–0.03 per user) | Quality must be validated with evals |
| 6 | **Batch API + prompt caching** for all non-interactive LLM work | already in the model; without it AI costs ≈1.5–2× | Batch latency (minutes to hours) |
| 7 | **On-device tagging** (Apple Vision / Foundation Models) | ≈ $2.7k | Model quality; image-input support to be confirmed |
| 8 | **Upload depth only for cloud jobs** (25% vs 100%) | ≈ 0.55 GB/user/mo less ingest; ≈ $1k/mo less hot storage | Lose the option to reprocess old scans at high fidelity |
| 9 | **On-device photo downscale/HEIC** (1.5 MB → ~0.8 MB, *estimate*) | ≈ 30–35% less storage growth (scan + site photos are about 74% of bytes added in Base) | Slight quality loss on originals |
| 10 | **Spot/interruptible GPU with stage checkpoints** (AWS g6 Spot $0.105 vs $0.8048 on-demand, snapshot) | up to 50–85% of GPU | Pre-emption; Spot price volatility |
| 11 | **Pack small files** (depth tars, export bundles) | Class A ops ≈ −90% | Partial reads need ranged GETs |
| 12 | **Retention for inactive/churned accounts** (archive at 6 months, delete at 24 months with notice) | Stops linear growth after month 12 | Legal/product policy |
| 13 | **Commitments** (Cloud Run CUDs: 1-year rate $0.00001494 vs $0.000018/vCPU-s; Fargate Savings Plans "up to 50%") | 15–50% on steady compute | Lock-in |
| 14 | **Sample traces and logs** (10–20%) | ≈ $400–600 in Grafana | Less forensic detail |

---

## 9. Decisions requiring founder approval

No purchase has been made. Each item below is a paid service or a policy decision.

| # | Decision | Recommended | Cost when approved |
|---|---|---|---|
| 1 | Open **Cloudflare Workers Paid** + R2 + Queues | Yes, at MVP | $5/mo + usage. Note that R2 rises to $0.0185/GB-mo for new subscriptions from 2027-01-01 |
| 2 | **Supabase Pro** as auth + Postgres/PostGIS | Yes | $25/mo (Micro compute covered by the $10 credit); PITR $100/mo from about 10k users |
| 3 | **GPU provider for MVP**: RunPod Serverless vs Modal (Starter $0 with $30 credit) vs Cloud Run Jobs L4 | Modal or RunPod (benchmark both on 3 real scans) | ≈ $0.10/user/mo (Base) |
| 4 | **Hetzner GEX45 dedicated GPU** once GPU spend exceeds ≈$500/mo steadily | Later (≥10k users) | €214/mo + €209 setup each |
| 5 | **Cold-archive provider**: AWS (S3 Deep Archive tier) vs Hetzner Object Storage (EU) | AWS for US data; Hetzner if EU residency is needed | ≈ $0.99/TB-mo (AWS) or ≈ $6.87/TB-mo (Hetzner) |
| 6 | **LLM provider and data policy** (Anthropic primary; batch; retention terms; whether photos may leave the device) | Claude Haiku 5.5 + Sonnet 5.5; on-device first | ≈ $0.13/user/mo (Base) |
| 7 | **ODA membership** (only if DWG/RVT is a launch feature) | Defer; ship DXF/PDF/IFC first | $3,000 (Commercial) or $7,500 (Sustaining) in year 1 |
| 8 | **Human CAD outsourcing** as a paid add-on (vendor, QA, markup) | Pilot with 2 vendors | $270–$630 per 1,800 sq ft 2D order (pass-through) |
| 9 | **Data retention policy** (depth delete after N = 30 days; inactive-account archive/delete) | Approve N = 30 and a 24-month inactive deletion with notice | Saves the most money long term |
| 10 | **Observability**: Sentry Team + Grafana Cloud (Free → Pro) | Yes | $26/mo (annual) + $0–19/mo at MVP |
| 11 | **Email**: SES (needs AWS account) vs Resend | Resend Free/Pro at MVP; SES at scale | $0–20/mo → $0.10 per 1k |
| 12 | **DR targets**: Postgres RPO ≤ 2 min / RTO ≤ 1 h; objects RPO 24 h / RTO 4–8 h | Approve | PITR $100/mo + second-provider copy (≈ $7/TB-mo) |

---

## 10. Gaps, caveats and items to re-verify

- **Not confirmed on an official page today (marked *estimate* above):**
  - GCS regional per-GB storage (the table did not render).
  - Crunchy Bridge prices (the calculator did not render).
  - Vast.ai prices (marketplace snapshot only).
  - RunPod, Modal and Lambda egress (not stated).
  - Apple Foundation Models image-input support.
  - APNs and Apple Developer Program fees.
  - Supabase PostGIS and backup inclusions (well known but not re-fetched).
  - S3 Deep Archive storage-class rate (taken from the identical Intelligent-Tiering Deep Archive Access rate).
- **Prices change soon:** R2 Standard goes to $0.0185 on 2027-01-01 (already modelled). Gemini 3.8 Flash doubles on 2027-01-01.
- **Model simplifications:**
  - Constant active-user base for 12 months.
  - No churned-user data retained beyond the active base.
  - No taxes, support plans or payment fees.
  - No App Store commission.
  - Staging sized as a flat *estimate*.
- **Benchmarks needed** before committing GPU spend: real TSDF/texture runtimes per property on L4, RTX PRO 4000 and A10. The 5–30 min range is a planning assumption.
