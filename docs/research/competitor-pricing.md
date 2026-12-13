# Competitor pricing (normalized)

- **Status:** M0 research synthesis, for founder review
- **Date:** 2026-12-12
- **Inputs:** pricing sections and pricing-summary tables in [_raw/direct-competitors.md](./_raw/direct-competitors.md#pricing-summary), [_raw/additional-competitors.md](./_raw/additional-competitors.md#pricing-summary), [_raw/twindo-cad-compatibility.md](./_raw/twindo-cad-compatibility.md#3-twindo-service-model-pricing-and-turnaround), [2020-design-integration.md](./2020-design-integration.md) and, for drafting-labor cost inputs only, [business-model.md](./business-model.md#2-outsourced-scan-to-cad--drafting-labor-cogs-inputs). No new web research.
- **Companions:** [competitor-analysis.md](./competitor-analysis.md), [competitor-feature-matrix.md](./competitor-feature-matrix.md), [integration-matrix.md](./integration-matrix.md)

## Conventions

- Prices are USD unless marked (CA$ = Canadian dollars, A$ = Australian dollars). All vendor figures were read on 2026-12-12 (verified 2026-12-12) in the raw files unless marked **Unverified** or **third-party**.
- **Normalization:** "per month" = the monthly-billed price; "per month (annual)" = the annual price divided by 12. Values computed here are marked *(our arithmetic)*. Annual totals are not invented where the vendor did not show them.
- Per-seat columns state whether the price is per user, per company, or not stated.
- Vendor pages change often. Matterport, CubiCasa, magicplan and Houzz Pro did not render all prices in the raw research; those gaps stay Unverified.

---

## 1. Per-user or per-company subscriptions (normalized to per month)

| Product | Tier | Monthly billing | Annual billing, per month | Unit | Notes / gating | Source |
|---|---|---|---|---|---|---|
| magicplan (App Store) | Sketch | $12.99 | $10.83 *(our arithmetic, $129.99/yr)* | Per user (IAP) | Individual plan | [direct §1](./_raw/direct-competitors.md#1-magicplan) |
| | Report | $39.99 | $33.33 *($399.99/yr)* | Per user | Needed for IFC and API | |
| | Estimate | $89.99 | $75.00 *($899.99/yr)* | Per user | Estimate module | |
| RoomScan Pro | LiDAR subscription | $9.99 | $10.00 *($119.99/yr)* | Per user (IAP) | "No usage fees"; export needs active subscription (third-party review) | [additional](./_raw/additional-competitors.md#roomscan-pro-locometric) |
| SiteScape | Pro | $49.99 | $41.58 *($499/yr)* | Per user (IAP) | Scans up to 5,000 ft², batch export; older listings $449.99/yr | [additional](./_raw/additional-competitors.md#sitescape-faro-now-part-of-ametek) |
| Polycam | Basic | $30 | $12.50 *($150/yr)* | Per user | 7-day trial on annual only | [additional](./_raw/additional-competitors.md#polycam) |
| | Business | — | $25.00 *($300/user/yr sale; $33.33 at $400 list)* | Per user | Floor plans, advanced measure, team library | |
| | Enterprise | — | $100 *($1,200/user/yr)* | Per user, 3-user minimum ($300/mo floor) | API, admin, branding; SSO/SOC 2/regional storage are paid add-ons | |
| | App Store SKUs | Basic $29.99/mo; Pro $26.99/mo | Basic $149.99/yr; Pro $199.99/yr; Business $549.99/yr | Per user | Possibly legacy SKUs | |
| Twindo | Essentials | $29 | — | Per account | Up to 5 projects/mo; discounted per-sq-ft rates | [direct §2](./_raw/direct-competitors.md#2-twindo-formerly-canvas-by-occipital) |
| | Scale | — | $100 (billed annually) | Per account, team accounts | 6+ projects, priority delivery | |
| RENDR | Pro | $149 | ~$119.20 *(our arithmetic from "Save 20%"; annual total not shown)* | Not stated | 14-day trial; Flex add-on price Unverified | [additional](./_raw/additional-competitors.md#rendr-homequote-inc) |
| Biltum | Biltum Custom | $98 | — | Per company | +$49/mo per extra seat; customer pays own Claude/ChatGPT | [direct §4](./_raw/direct-competitors.md#4-biltum) |
| SimplyWise | All features | $29.99 | $20.00 *($239.99/yr)* | Not stated (seat pricing Unverified) | 7-day trial; vendor runs price experiments; Capterra lists $9.99 (conflicts) | [direct §5](./_raw/direct-competitors.md#5-simplywise-cost-estimator) |
| CompanyCam | Core | Unverified | $63 | Per company, 1 user (max 2) | "Billed Annually"; monthly-billing price Unverified | [direct §6](./_raw/direct-competitors.md#6-companycam) |
| | Crew | Unverified | $129 (≈$43/user *(our arithmetic)*) | Per company, 3 users | AI included Crew and up | |
| | Scale | Unverified (App Store IAP "Scale (3 Users)" $249.99, probably monthly; inference) | $199 (≈$66.33/user) | Per company, 3 users | LiDAR Mode, unlimited templates | |
| | Extra user | — | $29 | Per user | Marketing Suite add-on $79 / $99 | |
| ArcSite | Draw Basic | $14.99 | ~$10 | Not stated | 14-day trial | [additional](./_raw/additional-competitors.md#arcsite) |
| | Draw Pro | $34.99 | $30 | Not stated ("Shared Team Account") | AR Room Scanner, DXF/DWG | |
| | Takeoff | $119.99 | $99 | Not stated | Automated takeoff, price book | |
| | Estimates | $159.99 | $129 | Not stated | API, payments, change orders; iPad promo Dec 7, 2026–Jan 29, 2027 | |
| Fieldwire | Pro / Business / Business Plus | Not shown | $39 / $64 / $89 | Per user | Basic free; API only on custom contracts ≥ $5K | [additional](./_raw/additional-competitors.md#fieldwire-by-hilti) |
| Bluebeam | Basics / Core / Complete / Max | — | $21.67 / $27.50 / $36.67 / $49.17 *($260 / $330 / $440 / $590 per user/yr)* | Per user | Max is "introductory"; MCP on Max | [additional](./_raw/additional-competitors.md#bluebeam-nemetschek) |
| Autodesk Forma | Build Essentials / Build | ~$100 / ~$175 | ~$66.67 / ~$116.67 *(~$800 / ~$1,400 per user/yr)* | Per user | **Unverified, third-party trackers** (autodesk.com blocked) | [additional](./_raw/additional-competitors.md#autodesk-construction-cloud--renamed-autodesk-forma-2026-03-24) |
| Houzz Pro | Pro / Teams / Enterprise | Not shown | Not shown | Pro 1 user; Teams 5 users + $50/user/mo; Enterprise unlimited | 30-day trial; "free Basic plan" mentioned | [additional](./_raw/additional-competitors.md#houzz-pro) |
| HOVER | Pro / Business | — | $83.25 / $249.92 *($999 / $2,999 per yr)* plus per-project fees | Per account | Plan fees annual-only; Business 10 branches + SSO | [additional](./_raw/additional-competitors.md#hover) |
| Matterport | Professional 10 spaces | $108 | $90 | Per account (10 users) | Ladder: 20 $125, 30 $165, 50 $245, 75 $345, 100 $430, 150 $585 (per month, annual); 200+ contact sales. **Tier prices from PricingSaaS (third-party)** | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) |
| Cyncly 2020 Design Flex (reference: target app, not competitor) | Design Flex | — | $207.92 *($2,495/yr)*; $249.58 with Success Plan *($2,995/yr)*; Foundation ~$157.92 *(~$1,895/yr)* | Per seat | Regional pages differ slightly | [2020 doc](./2020-design-integration.md#2-product-facts-2020-design-live-vs-design-flex) |

---

## 2. Per-project and per-deliverable pricing

| Product | Deliverable | Price | Turnaround | Notes | Source |
|---|---|---|---|---|---|
| magicplan (business) | Project (PRO FLEX / PRO 12 / PRO 24) | **Unverified**: $40 / $30 / $25 per project (third-party, via search index) | Instant (self-serve) | Minimum 10 new projects/month, rollover; **$40 overage per extra project (vendor-confirmed)**; unlimited users; 50% early-termination fee on PRO 12/24; non-refundable | [direct §1](./_raw/direct-competitors.md#1-magicplan) |
| Roomio | 2D / 3D marketing plan | $11 / $15 (USD); Express +$4 | 12–24 h; Express 8 h (App Store says ~10 h) | First plan free; no subscription; free amendments; also AUD 15/20, CAD 15/20, €9/13, £8/10, NZD 18/25 | [direct §3](./_raw/direct-competitors.md#3-roomio) |
| Matterport | Schematic floor plan | $14.99 standard; $19.99 (24 h); $39.99 (6 h) | Up to 6 h–24 h tiers | Plus Active Space subscription | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) |
| | MatterPak (OBJ, XYZ, RCP images) | $59 or $49 (plan-dependent) | — | | |
| | BIM file (RVT LOD 200) | Estimated per modeled sq ft; no list price | "As few as two business days" (no SLA) | Derived information "must be considered approximate" | |
| | Sketch for Cotality Claims Estimate | From $30 | — | | |
| CubiCasa | Base plan (US) | Free (App Store developer reply); LITE unlimited free ≤5k sq ft | 24–48 h; 6 h express add-on | Fixed-furniture option $15/scan; STANDARD/PLUS prices **Unverified**; review sites "from $9.99" (Unverified) | [additional](./_raw/additional-competitors.md#cubicasa-owned-by-clear-capital-since-2021) |
| HOVER | Interior floor plan (<200 / 201–600 / >600 ft²) | Starter $29 / $59 / $89; Pro $9 / $39 / $69; Business flat $49 | Starter 12 h, Pro 4 h, Enterprise 2 h (LiDAR interior ~1 min) | First 3 projects free; expedite $39 (Starter) / $19 (Pro, Business) | [additional](./_raw/additional-competitors.md#hover) |
| | Exterior | Starter $59–$139; Pro $39–$119; Business $79 | | | |
| | Roof | Starter $29–$69; Pro $9–$49; Business $39 | | | |
| | Blueprint Exterior / Roof | Starter $99–$299 / $49–$149; Pro $79–$279 / $29–$129; Business $189 / $99 | | | |
| iGUIDE | Processing per property | Standard from CA$48 (≤1,500 ft², then CA$0.032/ft²); Premium from CA$66; Advanced Drawing Package CA$210 (CA$0.14/ft²) | 24 h (not guaranteed >10,000 ft²) | Camera PLANIX R1 $2,599 USD; Capture Plans from CA$425/mo (24 months) | [additional](./_raw/additional-competitors.md#iguide-planitar) |
| | Xactimate ESX / Express Sketch | From CA$42 / $39.99 | | | |
| DocuSketch | Standard sketch packs 5 / 10 / 20 | $379 / $575 / $975 per month → $75.80 / $57.50 / $48.75 per sketch *(our arithmetic)* | 2 business days | Extra credits (≤2,500 ft²) $42–$55; additional office $129 | [additional](./_raw/additional-competitors.md#docusketch) |
| | Express packs 5 / 10 / 20 | $429 / $649 / $1,095 per month → $85.80 / $64.90 / $54.75 per sketch | Overnight | | |
| | Estimating service | $500/mo (for $50K estimate volume) to $1,950 ($300K+), plus 0.8–1.0% overage | — | Written by in-house certified estimators | |
| Twindo | Order minimum | $20 (3D, Measurement Report); $10 (2D) | See §3 | Rush +20%, not guaranteed (fee waived if missed) | [twindo-cad §3.2](./_raw/twindo-cad-compatibility.md#3-twindo-service-model-pricing-and-turnaround) |

---

## 3. Per-square-foot drafting (human-assisted CAD/BIM)

### 3.1 Twindo (Starter / Essentials; Scale gets custom volume pricing)

| Deliverable | Residential | Commercial | 2027-01-01 change (Starter residential only) |
|---|---|---|---|
| 2D floor plan (AutoCAD + PDF) | $0.18 / $0.14 | $0.32 / $0.28 | $0.19 |
| Standard 3D CAD/BIM (Chief, SketchUp, Revit, Vectorworks) | $0.26 / $0.22 | $0.44 / $0.40 | $0.27 |
| "Select"/Premium 3D + Measurement Report (**2020 Design Live, Archicad**) | $0.29 / $0.25 | $0.44 / $0.43 | $0.30 |
| Point Cloud to BIM 3D (Revit/Archicad) | $0.40 / $0.36 | $0.55 / $0.51 | unchanged |
| Point Cloud to BIM 2D (AutoCAD) | $0.30 / $0.26 | $0.44 / $0.40 | unchanged |

- The raw files read the unlabeled price columns as Starter / Essentials. Essentials, Scale, commercial and Point Cloud to BIM rates are unchanged on 2027-01-01. Sales tax applies to Washington and Texas billing addresses from that date. Source: [_raw/twindo-cad-compatibility.md §3.2](./_raw/twindo-cad-compatibility.md#3-twindo-service-model-pricing-and-turnaround), verified 2026-12-12.
- Each extra format is priced and added separately, and **turnaround is multiplied by the number of formats** (about 2 business days per format for ≤1,000 sq ft, up to 7+ above 8,000 sq ft).

### 3.2 Other per-sq-ft prices and cost references

| Source | Price per sq ft | Type | Source file |
|---|---|---|---|
| iGUIDE DWG floor plan add-on (includes LiDAR point cloud in DXF) | CA$0.028 | Vendor | [additional](./_raw/additional-competitors.md#iguide-planitar) |
| iGUIDE elevations / reflected ceiling plan | CA$0.042 | Vendor | |
| iGUIDE 3D model | CA$0.11 | Vendor | |
| Matterport BIM file | Not published ("estimate based on modeled sq ft") | Vendor | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) |
| Scan-to-BIM cost guide, LOD 200 commercial | $0.40–$0.80 | Vendor blog (secondary) | [business-model.md §2](./business-model.md#2-outsourced-scan-to-cad--drafting-labor-cogs-inputs) |
| Revizto article, minimum to full BIM | $0.30–$0.90 | Vendor blog (secondary) | |
| Fiverr (India) Scan-to-BIM in Revit, LOD 300–350 | ≈$0.05–$0.06 | Marketplace asking price | |
| Archisign COGS placeholder (offshore drafter + US QA) | ≈$0.041 (2D) / ≈$0.071 (3D) | **Assumption, not a quote**; validate with vendor pilots | |

### 3.3 Worked examples *(our arithmetic; vendor rates above)*

**2,000 sq ft residential home**

| Option | Price | Turnaround |
|---|---|---|
| Twindo 2D plan | $360 (Starter) / $280 (Essentials); $380 Starter from 2027-01-01 | ~3 business days |
| Twindo Standard 3D (e.g., Revit) | $520 / $440; $540 Starter from 2027-01-01 | ~3 business days |
| Twindo Premium 3D (2020 Design or Archicad) | $580 / $500; $600 Starter from 2027-01-01 | ~3 business days |
| Twindo 2D + Standard 3D (two formats) | $880 / $720 | ~6 business days (turnaround × 2) |
| iGUIDE Standard processing + DWG add-on | CA$64 + CA$56 = CA$120 (camera not included) | 24 h |
| Matterport schematic floor plan | $14.99 (+ Active Space subscription) | Up to 24 h at $19.99 |
| HOVER interior floor plan (>600 ft² tier) | $89 Starter / $69 Pro / $49 Business per project | 12 h / 4 h / flat |
| Roomio 2D marketing plan | $11 | 12–24 h |

**10,000 sq ft commercial space, 3D CAD/BIM:** Twindo $4,400 (Starter) or $4,000 (Essentials), about 7+ business days per format (from [_raw/direct-competitors.md](./_raw/direct-competitors.md#2-twindo-formerly-canvas-by-occipital)).

**Small kitchen and bath (from [_raw/twindo-cad-compatibility.md](./_raw/twindo-cad-compatibility.md#3-twindo-service-model-pricing-and-turnaround)):** a 200 sq ft kitchen at $0.29 is $58; a 60 sq ft bath at $0.29 is $17.40, so the $20 minimum applies.

---

## 4. Enterprise and quote-based pricing

| Product | Model | Published anchor | What enterprise adds | Source |
|---|---|---|---|---|
| Procore | Annual fee per product by annual construction volume (ACV); unlimited users; Field Productivity per FTE | None; no trial or free tier. Reviewers report 2–10%+ renewal increases (anecdotal) | 24/7 support included | [additional](./_raw/additional-competitors.md#procore) |
| OpenSpace | Annual by ACV and tier (Core, Enterprise; Track add-on) | None; pilot available | SSO, API access, standardization | [additional](./_raw/additional-competitors.md#openspace) |
| Cupix | Quote by plan and captured area | None; third-party estimates unreliable | — | [additional](./_raw/additional-competitors.md#cupix) |
| Autodesk Forma bundles | Quote-based (Model Management, Preconstruction, Construction Operations) | Per-seat Build ~$800–$1,400/yr (third-party, Unverified) | 30-day money-back instead of a trial | [additional](./_raw/additional-competitors.md#autodesk-construction-cloud--renamed-autodesk-forma-2026-03-24) |
| Matterport Enterprise | Contact sales | — | 5 TB, SSO/SAML, custom roles, audit logs, point-cloud import, full APIs/SDKs, Forma and Procore connectors | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) |
| Polycam Enterprise | $1,200/user/yr, 3-user minimum | Published | API, admin, branding; SSO, SOC 2, regional storage are paid add-ons | [additional](./_raw/additional-competitors.md#polycam) |
| CompanyCam Enterprise | Custom, 50+ users | — | SSO, multi-location hub, white-glove implementation | [direct §6](./_raw/direct-competitors.md#6-companycam) |
| Fieldwire custom contracts | Contact sales | API access needs custom contracts of $5,000+ | Unlimited-user options, SSO, API | [additional](./_raw/additional-competitors.md#fieldwire-by-hilti) |
| HOVER Enterprise | Custom | — | 2 h turnaround, Hover Design Embed | [additional](./_raw/additional-competitors.md#hover) |
| Houzz Pro Enterprise | Contact sales | — | Unlimited users, QuickBooks Online | [additional](./_raw/additional-competitors.md#houzz-pro) |
| ArcSite, RENDR | Custom / contact sales | — | RENDR: volume, API, SSO | [additional](./_raw/additional-competitors.md#arcsite) |
| Twindo Scale | $100/mo billed annually + volume discounts | Published | Account manager, team accounts | [direct §2](./_raw/direct-competitors.md#2-twindo-formerly-canvas-by-occipital) |

---

## 5. Free tiers and trials

| Product | Free tier | Limits | Trial | Source |
|---|---|---|---|---|
| magicplan | Yes | 2 free projects, full features, no time limit stated; a 2022 review says deleted projects still used up the slots | — | [direct §1](./_raw/direct-competitors.md#1-magicplan) |
| Twindo | Starter $0/mo | Up to 2 projects/month; pay per sq ft at Starter rates | — | [direct §2](./_raw/direct-competitors.md#2-twindo-formerly-canvas-by-occipital) |
| Roomio | First plan free | One plan | — | [direct §3](./_raw/direct-competitors.md#3-roomio) |
| CubiCasa | First 2D plan free; US base plans free | LITE unlimited for ≤5k sq ft (App Store reply) | — | [additional](./_raw/additional-competitors.md#cubicasa-owned-by-clear-capital-since-2021) |
| Matterport | Free | 1 Active Space, 2 users; shown only as a link since Oct 2026 (PricingSaaS) | — | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) |
| Polycam | Free | 10 photogrammetry, 3 AI captures, 150 images/object, glTF export only, public links, no floor plans or teams | Basic: 7 days (annual only) | [additional](./_raw/additional-competitors.md#polycam) |
| HOVER | Starter | First 3 projects free, then pay per project | — | [additional](./_raw/additional-competitors.md#hover) |
| Fieldwire | Basic | 5 users, 3 projects, 100 sheets | — | [additional](./_raw/additional-competitors.md#fieldwire-by-hilti) |
| SiteScape | Free app | Limited exports; Pro needed for scans up to 5,000 ft² and batch export | — | [additional](./_raw/additional-competitors.md#sitescape-faro-now-part-of-ametek) |
| Houzz Pro | "Free Basic plan" mentioned | Unverified | 30 days | [additional](./_raw/additional-competitors.md#houzz-pro) |
| Chief Architect As-Built | Free app | Requires Chief Premier X18+ to use the output | — | [twindo-cad §4.2](./_raw/twindo-cad-compatibility.md#42-chief-architect-premier-and-interiors) |
| CompanyCam | No | — | Every paid plan; 14 days mentioned for Scale | [direct §6](./_raw/direct-competitors.md#6-companycam) |
| ArcSite | No | No access to anything after trial or subscription ends (user complaint) | 14 days, full features | [additional](./_raw/additional-competitors.md#arcsite) |
| SimplyWise | No | — | 7 days | [direct §5](./_raw/direct-competitors.md#5-simplywise-cost-estimator) |
| RENDR | No | — | 14 days | [additional](./_raw/additional-competitors.md#rendr-homequote-inc) |
| Biltum | No | — | Trial with setup; 30-day money-back | [direct §4](./_raw/direct-competitors.md#4-biltum) |
| RoomScan Pro, Bluebeam | No | — | Trial | [additional](./_raw/additional-competitors.md#pricing-summary) |
| Autodesk Forma | No | — | 30-day money-back instead of trial | [additional](./_raw/additional-competitors.md#autodesk-construction-cloud--renamed-autodesk-forma-2026-03-24) |
| Procore, DocuSketch | No | — | None (Procore); none (DocuSketch) | [additional](./_raw/additional-competitors.md#pricing-summary) |
| OpenSpace | No | — | Pilot | [additional](./_raw/additional-competitors.md#openspace) |
| Cupix | Unverified | — | — | [additional](./_raw/additional-competitors.md#cupix) |

---

## 6. Pricing model patterns

1. **Free capture, paid deliverable.** Twindo, Roomio, CubiCasa and HOVER let users scan free and pay per plan, file or report.
2. **Per-sq-ft human CAD/BIM** with minimums and rush fees: Twindo ($0.14–$0.55; $10–$20 minimums; +20% rush), iGUIDE (CA$0.028–$0.14), Matterport (unpublished per-sq-ft BIM).
3. **Per-project with unlimited users**, often with commitments: magicplan (10/month minimum, 12–24 month terms, 50% early-exit fee), HOVER (per project plus optional annual plan), DocuSketch (monthly packs).
4. **Per-company tiers with bundled seats and seat minimums:** CompanyCam (1–3 users included, +$29/user), Houzz Pro (1 / 5 / unlimited), Biltum (+$49/seat).
5. **Per-seat feature tiers** for design and field tools: Polycam, ArcSite, Fieldwire, Bluebeam, Autodesk Forma. Floor plans, takeoff, API and team features gate the upper tiers.
6. **Volume- or asset-based enterprise pricing:** Procore and OpenSpace by annual construction volume; Matterport by Active Spaces; Cupix by captured area.
7. **Speed is monetized:** Matterport ($19.99–$39.99 floor plans by turnaround), HOVER ($19–$39 expedite; faster turnaround on higher plans), Roomio (+$4 Express), Twindo (+20% rush), DocuSketch (Express packs).
8. **APIs and AI as tier gates:** magicplan API and IFC on Report/PRO; Polycam API on Enterprise; Fieldwire API on $5K+ contracts; CompanyCam AI credits by tier (10 / 100 / unlimited); HOVER is the exception (API on every plan). Biltum pushes LLM cost to the customer.
9. **Hardware bundles:** Matterport Pro3 Plus Package ($1,995 with a 24-month Professional 50 commitment per PricingSaaS), iGUIDE PLANIX ($2,599), ArcSite iPad promo.
10. **Lock-in mechanics draw complaints:** magicplan exit fees, ArcSite lock-out after lapse, CompanyCam seat minimums, Matterport repricing.

## 7. Price anchors by segment

| Segment | Anchor range | Representative points |
|---|---|---|
| Solo capture apps | **$10–$40 per month** | RoomScan $9.99; magicplan Sketch $12.99 / Report $39.99; Polycam Basic $12.50–$30; SimplyWise $20–$30 |
| Pro capture with floor plans and team features | **$25–$75 per user per month** | Polycam Business $25–$33; SiteScape Pro $41.58–$49.99; magicplan Estimate $75–$90 |
| Remodeler scan-to-design and estimating | **$98–$160 per month** | Biltum $98 (+$49/seat); RENDR $149; ArcSite Takeoff $99–$119.99, Estimates $129–$159.99 |
| Marketing floor plans | **$0–$15 per plan** | CubiCasa free (US base); Roomio $11/$15; Matterport $14.99 |
| Human CAD/BIM | **$0.14–$0.30/sq ft residential; $0.28–$0.55 commercial**; $10–$20 minimum | Twindo; iGUIDE CA$0.028 DWG add-on |
| Interior measurement per project | **$9–$89** | HOVER interior floor plan tiers |
| Insurance sketches | **$30–$86 per sketch** | Matterport Cotality sketch from $30; iGUIDE ESX from CA$42; DocuSketch $48.75–$85.80 per sketch in packs |
| SMB photo documentation | **$63–$199 per company per month** | CompanyCam Core / Crew / Scale |
| Field management and takeoff seats | **$22–$117 per user per month** | Bluebeam $21.67–$49.17; Fieldwire $39–$89; Forma ~$66.67–$116.67 (Unverified) |
| Enterprise construction | Quote / ACV | Procore, OpenSpace, Cupix, Forma bundles |

## 8. Upcoming and recent price changes

| Effective | Change | Source |
|---|---|---|
| **2027-01-01** | **Twindo:** residential Starter rates +$0.01/sq ft (2D $0.19, Standard 3D $0.27, Premium 3D $0.30); Essentials, Scale, commercial and Point Cloud to BIM unchanged; sales tax for WA and TX billing addresses. 2020 deliverable switches from Design Live v13 to Design Flex v14 (v13 by request until February 1) | [twindo-cad §2.1, §3.2](./_raw/twindo-cad-compatibility.md#3-twindo-service-model-pricing-and-turnaround), verified 2026-12-12 |
| ~2026-10-11 | **Matterport:** Starter ($12/mo annual, 5–20 spaces) and Business ($296/mo annual, 100–300 spaces) removed; Professional entry rose from $58/mo (20 spaces) to $90/mo (10 spaces); Free shown only as a link | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) (PricingSaaS, third-party), verified 2026-12-12. Note: `business-model.md` cites another tracker with different figures (Starter $14, Professional $69, Business $355), also Unverified |
| Current | **Polycam** Business shown at $300/user/yr, discounted from $400 in a "winter sale"; may revert | [additional](./_raw/additional-competitors.md#polycam) |
| 2026-12-07 to 2027-01-29 | **ArcSite** annual Estimates-tier licenses include an iPad | [additional](./_raw/additional-competitors.md#arcsite) |
| Ongoing | **SimplyWise** says it runs pricing experiments; App Store IAP tiers ($4.99–$299.99) have Unverified meanings | [direct §5](./_raw/direct-competitors.md#5-simplywise-cost-estimator) |
| Ongoing | **Procore** renewal increases of 2–10%+ per year reported by reviewers (anecdotal) | [additional](./_raw/additional-competitors.md#procore) |
| Dec 2025 → | **Autodesk APS:** Revit/AutoCAD/Inventor Automation prices increase; rated APIs plus a free tier; AEC Data Model "data out" charges from 2026-10-06 | [cad-format-feasibility §4.3](./cad-format-feasibility.md#43-rvt--rfa-revit), [vertical §2.2](./_raw/integrations-vertical.md#22-autodesk-construction-cloud--aps) |
| 2027-04-01 | **Google Workspace APIs:** optional Scaled Tier billing above daily allowances ($0.10–$0.50 per 1K); Standard Tier stays free | [horizontal §2.4](./_raw/integrations-horizontal.md#24-google-drive) |
| Since 2025-07-28 | **Intuit App Partner Program** fees (Builder free to 500k reads/month; Silver ~$300/mo, Gold ~$1,700/mo, Platinum ~$4,500/mo, secondary figures) | [horizontal §2.1](./_raw/integrations-horizontal.md#21-quickbooks-online-intuit) |

Platform and licensing costs that Archisign itself would pay (ODA, APS, Verisk PRS, ServiceTitan, Intuit, Xero, Google CASA, Design Flex seat, Stripe) are listed in [integration-matrix.md §4](./integration-matrix.md#4-founder-decisions-and-costs).

## 9. Implications for Archisign pricing (input to `business-model.md`, not a decision)

- **Solo entry** must land inside the $10–$40/month anchor set by RoomScan, magicplan Sketch/Report, Polycam Basic and SimplyWise, and include floor plans and measurement (Polycam paywalls them at $25+/user).
- **Remodeler and K&B tiers** can price against RENDR ($149) and Biltum ($98 + seats) if they include design-tool exports and estimating.
- **Human Scan-to-CAD** has room under Twindo: placeholder COGS of ≈$0.04–$0.07/sq ft versus Twindo's $0.14–$0.30 residential. Drop the per-format multiplier and minimums where possible.
- **Avoid the patterns users complain about:** monthly project minimums, early-termination fees, seat minimums, lock-out after lapse, hidden prices (REQ-BIZ-01 to REQ-BIZ-04 in [competitor-feature-matrix.md](./competitor-feature-matrix.md#appendix-a-requirement-ids)).
- **Speed is a paid lever** across the market, so an instant self-serve CAD output is itself a premium feature, not only a cost saving.
