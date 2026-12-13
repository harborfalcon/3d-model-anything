# Archisign business model research (DRAFT)

Status: research draft · Prepared: 2026-12-12 · Owner: founder (approval pending)

> **Pricing in this document is NOT final.** All plan names, prices, credit values and margins are proposals for founder review. Cost of goods sold (COGS) figures are rough placeholders. Infrastructure costs are modelled in `docs/research/infrastructure-costs.md`. Section 6.0 below uses its per-active-user figures; the figures are not duplicated here. This is not legal or tax advice. App Store payment questions are flagged for counsel in section 4.

## Sourcing conventions

- Each claim carries a source tag such as `[S12]`. Section 9 lists every source with its URL. Every source was checked on **2026-12-12** unless the table says otherwise.
- **Fetched** means the official page was read directly. **Search summary** means the figure came from a search-engine result or a third-party listing, not from a page fetched in full. Treat search-summary figures as indicative.
- **UNVERIFIED** marks an item that could not be confirmed from an official source on 2026-12-12. Many competitor pricing pages load prices with JavaScript, so the fetcher could not see them.
- The session's web-search budget ran out before every item was checked. The remaining gaps are listed in section 8.

---

## 1. How competitors monetize

### 1.1 Price table (USD unless stated)

| Competitor | Model | Prices found | Confidence | Src |
|---|---|---|---|---|
| **magicplan** | Pay per project. Unlimited users. Every feature in every plan | 2 free projects to start. Plans start at 10 projects per month, and unused projects roll over. Overage is **$40 per extra project**. Pro Flex is monthly; Pro 12 and Pro 24 are 12- and 24-month terms. The base per-project rate did not render on the page (**UNVERIFIED**). A third-party listing shows "$600/mo for 15 projects" (≈$40/project), but it may reflect an older plan structure | Fetched (structure, overage) / search summary (base rate) | S1, S2, S3 |
| **Twindo** (formerly Canvas) | Free scanning app, plus per-sq-ft human/AI Scan-to-CAD, plus optional subscription | Starter $0 (≤2 projects/mo). Essentials **$29/mo** (≤5 projects/mo, up to $0.04/sq ft off). Scale **$100/mo** billed annually (6+ projects). Scan-to-CAD residential: **2D $0.14–$0.18/sq ft**, **3D CAD/BIM $0.22–$0.26/sq ft**, 3D plus measurement report $0.25–$0.29. Commercial: 2D $0.28–$0.32, 3D $0.40–$0.44. Point-cloud-to-BIM: residential $0.36–$0.40, commercial $0.51–$0.55. Minimums: $20 (3D) and $10 (2D). Rush adds 20%. **The page says prices change on 2027-01-01** | Fetched | S4, S5 |
| **Polycam** | Freemium consumer/prosumer, plus seats | Free: limited captures, GLTF export only, watermarks. Basic **$30/mo or $150/yr**. Business **$300/yr per user** (shown with a $100 seasonal discount from $400). Enterprise **$1,200/yr per user**, 3-user minimum. Business adds floor plans, point-cloud export and a team library | Fetched | S6 |
| **Matterport** | Subscription by "Active Spaces", plus paid add-ons per space | Free: 1 Active Space, 2 users. Professional: 10–500 Active Spaces, 10 users, annual commitment (price not rendered). Enterprise: custom. **Add-ons:** schematic floor plan **$14.99** ($19.99 for 24 h, $39.99 for 6 h). MatterPak **$59** (Professional) / **$49** (Enterprise). E57, CAD, BIM and TruePlan are "priced by space size" with no list price. A tracker reports Starter $14/mo, Professional $69/mo and Business $355/mo, and that Starter and Business were removed in Oct 2026 (**UNVERIFIED**, third party) | Fetched (add-ons) / search summary (tiers) | S7, S8 |
| **CubiCasa** | Free scan, pay per deliverable | Tiers: Lite, Standard, Plus, Plus 3D. Add-ons: 6-hour turnaround, GLA report "aligned with ANSI Z765", CAD files (.dwg/.dae/.obj/.fbx). The price fields were blank. An App Store listing says base floor plans are free in the US and a fixed-furniture plan costs **$15 per scan** (**search summary**) | Fetched (structure) / search summary (price) | S9, S10 |
| **HOVER** | Per-project measurement fees, plus optional annual subscription | Starter: pay per project, first 3 free. Pro **$999/yr**. Business **$2,999/yr**. Interior floor plan per project: Starter $29–$89, Pro $9–$69, Business flat $49. Exterior: Starter $59–$139, Pro $39–$119, Business $79. Expedited delivery $19–$39. Pro and higher get PDF/XLS/XML/JSON/ESX/SKP/DWG/DXF exports; Starter gets PDF/ESX only | Fetched | S11 |
| **ArcSite** | Per-seat mobile CAD, plus takeoff/estimating tiers | Draw Basic **$14.99/mo** ($10/mo yearly). Draw Pro **$34.99/mo** ($30 yearly), includes the AR Room Scanner and DXF/DWG export. Takeoff **$119.99/mo** ($99 yearly). Estimates **$159.99/mo** ($129 yearly). Enterprise custom | Fetched | S12 |
| **RoomScan Pro** (Locometric) | Auto-renewing subscription through IAP | US App Store: LiDAR subscription **$9.99/mo**, annual **$119.99** (listing dated 2025, so prices may have changed) | Search summary | S13 |
| **Roomio** | Free app, pay per plan | AU App Store: **AUD 15 per floor plan**, +AUD 5 for 3D. A third party lists subscriptions of $15–$50/mo (**UNVERIFIED**) | Search summary | S14 |
| **CompanyCam** (photo documentation) | Flat per-company tiers with included seats | Core **$63/mo** (1 user, max 2). Crew **$129/mo** (3 users). Scale **$199/mo** (3 users). Extra users $29 each. Enterprise custom (50+ users). These are annual-billed figures; annual saves 20%. Marketing Suite add-on. SSO available | Fetched | S15 |
| **SiteScape / FARO** | Enterprise, sales-led | No SiteScape price found. Third parties list FARO Sphere XG at about **$125/user/mo** (**UNVERIFIED**) | Search summary | S16 |
| **Houzz Pro** | Per-company tiers: Pro (1 user), Teams (5), Enterprise (unlimited) | The official page lists 3D floor plans in every tier, with 5, 20 and "unlimited" (fair use 415/mo) product-to-3D conversions. A "Mobile Room Scan" feature is listed. Prices did not render. Third parties conflict: $55–$399/mo (**UNVERIFIED**) | Fetched (structure) / search summary (price) | S17, S18 |
| **Procore** | Annual fee by product and Annual Construction Volume (ACV). Unlimited users | Not published. Third-party estimates are unreliable | Search summary of official page | S19 |

### 1.2 Patterns

1. **Free capture, paid deliverable.** Twindo, CubiCasa, Roomio and HOVER Starter let users scan for free and charge per output (plan, CAD file, measurement report). This lowers adoption friction and ties revenue to value delivered [S4, S9, S11, S14].
2. **Per-sq-ft pricing for human-assisted CAD/BIM.** Twindo publishes rates; Matterport prices BIM/E57/TruePlan "by space size". Residential 2D sits at roughly $0.14–$0.18/sq ft and 3D/BIM at $0.22–$0.40/sq ft [S4, S7].
3. **Per-project pricing with unlimited users** (magicplan, HOVER) suits contractors and insurers whose volume follows jobs, not headcount [S1, S11].
4. **Seat tiers** (Polycam, ArcSite, Houzz Pro) suit design professionals. Team features (shared library, roles, branding) gate the higher tiers [S6, S12, S17].
5. **Flat company tiers with included seats** (CompanyCam) work for field photo documentation [S15].
6. **Enterprise / ACV / custom** pricing (Procore, Matterport Enterprise, Polycam Enterprise) bundles SSO, SOC 2, data residency and APIs. Polycam lists SSO and SOC 2 as paid enterprise add-ons [S6, S19].
7. **Speed is monetized.** Rush and expedited fees are standard: Matterport $19.99–$39.99, HOVER $19–$39, Twindo +20% [S4, S7, S11].
8. **Volume credits and rebates.** HOVER gives $1,000 of credits per $10,000 spent [S11].
9. **APIs and white-label** are enterprise features (Polycam Enterprise has a "content management API" and custom branding) [S6]. Twindo markets an "LLM API" page [S5]. No public per-call API price was found (**UNVERIFIED**).

---

## 2. Outsourced Scan-to-CAD / drafting labor (COGS inputs)

| Data point | Value | Type | Src |
|---|---|---|---|
| US drafters, median pay | **$32.74/h** ($68,090/yr), May 2025 data | Official (BLS) | S20 |
| US architectural and civil drafters, median | **$66,150/yr** (≈$31.80/h at 2,080 h, our calculation) | Official (BLS) | S20 |
| Offshore drafting firms (India, Philippines, Vietnam) | **$8–$35/h**. Domestic firms for the same work: $75–$150/h | Vendor blog | S21 |
| India freelance architectural drafters (Upwork) | Typical **$15–$25/h**. Listings from $8–$18/h | Marketplace | S22 |
| Philippines remote CAD roles | **$6–$10/h** in job postings | Job board | S21 |
| Fiverr (India) Scan-to-BIM in Revit | **$50 per 1,000 sq ft (LOD 300)**, $60 per 1,000 sq ft (LOD 350), so ≈$0.05–$0.06/sq ft | Marketplace asking price | S23 |
| IndiaMART Scan-to-BIM | ₹1,200–₹2,000 per m² (asking prices; scope unclear, may include scanning) | Marketplace | S23 |
| Scan-to-BIM cost guide (US-oriented) | LOD 200 commercial **$0.40–$0.80/sq ft**. Multi-family LOD 200–300 $0.60–$1.20/sq ft. Modelers $50–$150/h | Vendor blog | S24 |
| Revizto BIM pricing article | $0.30/sq ft (bare minimum) to $0.90/sq ft (full BIM) | Vendor blog | S24 |

**COGS assumptions (placeholders, not quotes):**

- A clean LiDAR/RoomPlan capture of a 2,000 sq ft home needs **about 3 offshore drafter-hours for 2D** and **about 6 hours for 3D/BIM**, plus **0.5 h of US-based QA**. These hour counts are our assumption. Validate them with 2–3 paid vendor pilots before launch.
- Offshore rate **$20/h** (mid-range of S21/S22). QA rate **$35/h** (≈BLS median, S20). Platform/storage **$5 per job**.
- Result: 2D ≈ **$82.50/job (≈$0.041/sq ft)** and 3D ≈ **$142.50/job (≈$0.071/sq ft)**. This is consistent with the Fiverr asking price of ≈$0.05–$0.06/sq ft (S23).
- Automation (our own plan extraction, see `docs/architecture/`) should cut drafter hours over time. Do not bake that saving into launch pricing.

---

## 3. Apple In-App Purchase (IAP) rules: what MUST use IAP vs may be sold on the web

> Not legal advice. Apple applies these guidelines with discretion, and the US court position is still moving. Counsel and an App Review pre-submission check are recommended (section 4).

### 3.1 Rules as written (App Review Guidelines, fetched 2026-12-12)

The fetched page showed no "last updated" date.

- **3.1.1**: digital features, content, subscriptions and "full versions" unlocked in the app must use IAP. Developer license keys, QR codes and similar unlock mechanisms are not allowed. **Purchased credits and currencies may not expire** [S25].
- **3.1.1(a)**: link-out entitlements apply per storefront. In **US storefront apps**, no entitlement is needed for buttons, external links or other calls to action [S25].
- **3.1.2**: auto-renewing subscriptions must give ongoing value and last at least 7 days. SaaS and cloud support are listed as acceptable. Subscriptions may include consumable credits [S25].
- **3.1.3 (other purchase methods)**: apps in this section may not encourage other purchase methods inside the app, **except in the US storefront** [S25].
  - **(a) Reader apps**: limited to magazines, books, audio, music and video. **Archisign does not qualify.**
  - **(b) Multiplatform services**: users may access content and subscriptions bought on the web, **provided those items are also available as IAP in the app**.
  - **(c) Enterprise services**: apps sold **directly to organizations** for their employees or students may skip IAP. **Consumer, single-user or family sales must use IAP.**
  - **(d) Person-to-person services**: real-time one-to-one services between two people (for example tutoring or real-estate tours) may use other payment methods. One-to-few and one-to-many services must use IAP.
  - **(e) Goods and services outside the app**: physical goods and services consumed outside the app must use non-IAP methods (Apple Pay or card).
  - **(f) Free stand-alone apps**: companion apps for paid web tools may skip IAP only if the app has no purchasing and no calls to action. Apple's examples are VoIP, cloud storage, email and web hosting.
- **3.1.4**: hardware-specific content may unlock without IAP. This could matter if Archisign ever bundles a laser measure [S25].

### 3.2 Commission rates (fetched)

| Program | Rate | Src |
|---|---|---|
| Standard auto-renewing subscriptions | 30% in the subscriber's first year, **15% after one year** of paid service | S26 |
| Small Business Program (≤$1M proceeds in the prior calendar year, counted across associated accounts) | **15%** on paid apps and IAP | S27 |
| Stripe (web), for comparison | 2.9% + $0.30 per card transaction. Stripe Billing adds 0.7% | S28 |

### 3.3 United States: external purchase links after *Epic v. Apple* (status as of 2026-12-12)

- **2025-04-30**: the district court found Apple in violation of the 2021 injunction. The 2025 injunction bars Apple from imposing any commission on purchases consumers make outside the app [S29].
- **2025-12-11**: the Ninth Circuit largely affirmed. It held that Apple may require **parity in size, form and placement** between IAP and external links, and may charge **some commission** on link-out purchases tied to genuine costs. It remanded to the district court to set that [S29, S30].
- **2026-05-21**: Apple petitioned the Supreme Court. **2026-06-30**: the Supreme Court **granted review** of the civil-contempt standard (Apple FY2026 10-K) [S29].
- **2026-08-13**: on remand, Apple proposed link-out commissions of **15% standard, 10%** for partner programs and subscription renewals, and **5% for Small Business Program apps**. Epic opposes them. **No final rate had been set** in the sources found [S31, S32].
- **Current practical position:** Apple's FY2026 10-K (fiscal year ended 2026-09-26) describes Apple as still "currently subject to a court-ordered injunction" that prevents a commission on external-link purchases [S29]. The guidelines exempt US storefront apps from the entitlement [S25]. **Expect a link-out commission (likely 5–15%) and placement-parity rules to arrive in 2027.** Do not build a business case that relies on 0% link-out lasting.

### 3.4 European Union (DMA): unified terms in effect from 2026-10-01 [S33]

| Path | Standard | Reduced (Small Business, etc., or subscriptions after year 1) |
|---|---|---|
| Apple IAP | 26% | 15% |
| Alternative in-app payment processing | 20% | 10% |
| Link-out (actionable link). Commission applies to sales within 7 days of the tap | 15% | 10% |
| Core Technology Commission (alternative marketplace or web distribution) | 5% | — |

The Initial Acquisition Fee and Store Services Fee were removed, and the per-install Core Technology Fee was replaced by the Core Technology Commission [S33]. Developers must keep their chosen payment options for 12 months [S33].

### 3.5 Classification for Archisign's revenue lines (draft; **counsel to confirm**)

| Revenue line | Likely rule | Recommendation |
|---|---|---|
| Pro subscription for an individual (unlocks features, exports, cloud) | 3.1.1 + 3.1.3(b): **IAP required in the app**. Web purchase is allowed, but IAP must also be offered | Offer IAP. In the US storefront, optionally add a web-checkout link, while tracking the remand outcome. Elsewhere, send no in-app calls to action; email and website marketing are allowed outside the app (3.1.3) |
| Team / Enterprise sold by contract to an organization for its employees | 3.1.3(c) enterprise services: **IAP not required** for org-purchased access | Sell through sales or web invoice. The app shows sign-in only, with no in-app price or purchase CTA outside the US. **Risk:** small "teams" bought by a sole trader may look like consumer sales to App Review. Consider an in-app IAP Team tier too |
| Export credits (DWG/IFC/RVT conversions, cloud processing) | Digital content consumed or delivered digitally: **IAP (consumable)**. **IAP credits may not expire** (3.1.1) | IAP consumables. Web packs for org accounts. **Design implication:** individual credits bought through IAP must not expire |
| Human-assisted CAD drafting (per sq ft) | **Unclear.** A human produces it outside the app, which argues for 3.1.3(e), but the deliverable is a digital file. App Review may treat it as digital content requiring IAP. Developer-forum opinions differ (S34) | **Counsel and a pre-submission App Review inquiry.** Conservative default: sell it to individuals through IAP (consumable, with price tiers per area bracket) and to orgs by invoice. Model margins at 15–30% IAP |
| API usage, white-label, data residency | Enterprise or web; not used through the iOS app | Web or invoice |
| Hardware bundles (for example a Bluetooth laser) | 3.1.3(e) physical goods, so non-IAP; 3.1.4 hardware unlocks | Apple Pay or web |

---

## 4. Items for counsel and App Review

1. Whether human-assisted CAD drafting qualifies under 3.1.3(e) "services consumed outside the app" or counts as digital content needing IAP.
2. Whether a self-serve "Team" plan bought by a company on the web qualifies under 3.1.3(c), and the minimum seat count or contract form that makes that defensible.
3. US link-out design: parity requirements and the commission that will apply after the remand or Supreme Court decision. Monitor the district court docket and the Supreme Court case.
4. EU: whether alternative payment processing at 20%/10%, plus our own processor costs, beats IAP at 15% under the Small Business Program. The 12-month lock-in applies [S33].
5. Sales tax and VAT on web sales of digital services. Apple remits taxes on IAP; we remit on web sales. Not researched here.
6. Non-expiring IAP credits: the accounting treatment (breakage) and refund policy.

---

## 5. Packaging options (**DRAFT — not final, founder approval required**)

### Option A: "Free capture, paid output" with seats plus credits (recommended)

| Plan | Draft price | Includes | Channel |
|---|---|---|---|
| **Free Measure** | $0 | Unlimited on-device scans and Quick Measure. 3 active projects. PDF floor plan and photo report with watermark. USDZ/GLB export. Local storage only | App |
| **Pro** (1 user) | **$29/mo or $249/yr** | Unlimited projects. All on-device exports (PDF, DXF, OBJ, GLB, USDZ, CSV takeoffs). Cloud sync (quota TBD from infra doc). Photo documentation. Estimating basics. **10 cloud credits/mo** | IAP (all storefronts). Web optional in US |
| **Team** (min 3 seats) | **$49/seat/mo billed annually** | Everything in Pro, plus shared library, roles, branding on reports, client sign-off, **25 pooled credits per seat per month**, priority support | Org contract or web. An IAP variant is optional |
| **Enterprise** | Custom (anchor around **$15k+/yr**, UNVALIDATED) | SSO/SAML, audit log, DPA and sub-processor notice, data residency, API, white-label, volume human-CAD rates | Sales contract |
| **Credits** | Draft: 1 credit ≈ $1. Advanced CAD/BIM export (DWG/IFC/RVT) = 5–10 credits | Cloud reconstruction, format conversion | IAP consumable (non-expiring) for individuals; org packs on the web |
| **Human-assisted CAD** | Draft **2D $0.16/sq ft, 3D/BIM $0.28/sq ft**. Minimum $25. Rush +25% | Drafter-produced DWG/RVT/SKP with QA | IAP or invoice (see 3.5) |

Benchmarks: Polycam Basic $12.50/mo annual and Business $25/user/mo annual [S6]. ArcSite Draw Pro $30–$34.99 [S12]. CompanyCam Crew $129 for 3 users [S15]. Twindo 2D $0.14–$0.18 and 3D $0.22–$0.26/sq ft residential [S4]. Archisign Pro sits above Polycam because it adds CAD exports and estimating. It is close to ArcSite Draw Pro. Human CAD is priced at parity with Twindo, and the margin comes from the capture quality that lowers drafter hours.

### Option B: Per-project (contractor and insurer focus)

- Free: 2 projects. Then **$X per project** in packs of 10/mo with rollover, plus unlimited users. This mirrors magicplan's structure (overage $40/project) [S1] and HOVER (interior $9–$89/project) [S11].
- Draft anchor: $25–$35 per project in packs, $40 overage. **Pros:** aligns with job economics, no seat friction for crews. **Cons:** penalizes architects who scan often. IAP must also be offered for individual purchases.

### Option C: Pay-per-deliverable (consumer and real-estate focus)

- Free app. Pay per floor plan ($9–$19), per CAD file ($25+) and per human CAD job. This mirrors CubiCasa ($15 fixed-furniture plan, search summary) [S10] and Roomio (AUD 15) [S14].
- **Pros:** lowest friction, App Store-friendly. **Cons:** unpredictable revenue, high Apple take on every unit, weak lock-in.

**Recommendation:** use Option A as the core. Offer a "project pack" add-on for contractors, borrowed from Option B, and keep pay-per-deliverable (Option C) for Free users through IAP consumables. That way one credit system serves all three audiences.

---

## 6. Unit economics (DRAFT; placeholders clearly marked)

### 6.0 Infrastructure cost input (from `infrastructure-costs.md`)

The infra model (§1 and §7.1 of `docs/research/infrastructure-costs.md`) gives an all-in infrastructure cost per active user per month, at month 12 of steady usage. That figure **already includes GPU reconstruction, CPU export jobs and cloud AI**.

| Active users | Low | Base | High |
|---|---|---|---|
| 1,000 | $0.25 | **$0.74** | $3.23 |
| 10,000 | $0.14 | **$0.61** | $3.03 |

At 100 users the Base figure is $1.82 and the High figure is $4.38. See that document for assumptions and line items.

**Pro monthly ($29) with infra from that model**, plus $1.00/user-month support:

| Infra case | IAP 15% gross margin | Web gross margin |
|---|---|---|
| Base @1k users ($0.74) | **79.0%** | 89.4% |
| Base @10k users ($0.61) | 79.4% | 89.8% |
| High @1k users ($3.23) | 70.4% | 80.8% |
| High @100 users ($4.38) | 66.4% | 76.8% |

At Base infra, Pro-only break-even against the $65k placeholder falls to **≈2,840 subscribers**.

The tables below keep the earlier, more conservative placeholder: $2.50 infra plus $1.50 of credit cost, $4.00 in total. That is close to the infra model's **High** case, so treat the figures below as a downside view.

**COGS placeholders used in the tables below (conservative, roughly the High case):**

- Infra (storage, sync, CDN) **$2.50 per active user-month**
- Support **$1.00 per Pro user-month** and **$5 per Team account-month**
- Cloud credit cost **$0.30 per credit**, assuming 50% of allotted credits are used
- Human-CAD labor per section 2

Payment fees per S26–S28.

| Line | Price | Channel fee | COGS | Contribution | Gross margin |
|---|---|---|---|---|---|
| Pro monthly | $29.00 | IAP Small Business 15%: $4.35 | $5.00 | $19.65 | **67.8%** |
| Pro monthly | $29.00 | IAP standard yr-1 30%: $8.70 | $5.00 | $15.30 | **52.8%** |
| Pro monthly | $29.00 | Web/Stripe ≈ $1.34 | $5.00 | $22.66 | **78.1%** |
| Pro annual | $249 | IAP 15%: $37.35 | $60.00 | $151.65 | **60.9%** |
| Pro annual | $249 | Web ≈ $9.26 | $60.00 | $179.74 | **72.2%** |
| Team (3 seats) monthly-equivalent | $147 | Web ≈ $5.59 | $23.75 | $117.66 | **80.0%** |
| Team (3 seats), if bought via IAP | $147 | 15%: $22.05 | $23.75 | $101.20 | **68.8%** |
| Human CAD 2D, 2,000 sq ft | $320 | IAP 15%: $48 / web ≈ $9.60 | $82.50 | $189.50 / $227.90 | **59.2% / 71.2%** |
| Human CAD 3D/BIM, 2,000 sq ft | $560 | IAP 15%: $84 / web ≈ $16.50 | $142.50 | $333.50 / $401 | **59.6% / 71.6%** |

Reference points: secondary aggregators put median B2B SaaS gross margin at ≈75% (pure SaaS ≈82%, SaaS plus services ≈72%), and the KeyBanc-derived private-SaaS median at ≈71–74% [S35]. These come from secondary sources, so verify them against the primary reports. Pro sold via IAP and human CAD sold via IAP fall below the benchmark. **Implication:** push org purchases to contracts, and keep human CAD a minority of revenue or sell it mostly by invoice.

### 6.1 Break-even scenarios

Assume **$65k/month fixed operating cost**: about 4 FTE fully loaded plus tools. This is a placeholder; the founder should supply actual burn. Contribution per unit is taken from the table: Pro (IAP 15%) $19.65, Team-3 (web) $117.66, and human CAD jobs at a blended ≈$208.71.

| Scenario | Pro subs | Team-3 accounts | Human-CAD jobs/mo | Monthly contribution | vs $65k |
|---|---|---|---|---|---|
| Pro-only | 3,308 | 0 | 0 | ≈$65.0k | Break-even |
| Balanced | 1,500 | 150 | 80 | ≈$63.8k | Just short |
| B2B-leaning | 800 | 250 | 120 | ≈$70.2k | Above |
| Prosumer-leaning | 3,000 | 50 | 20 | ≈$69.0k | Above |

**Takeaway:** 250 Team accounts contribute about as much as 1,500 Pro subscribers. Teams and Enterprise are the efficient path; Pro is the funnel.

### 6.2 CAC and LTV benchmarks (public, mostly secondary)

- A construction-software CAC benchmark of **$610–$750** in 2026 comes from an agency blog, so treat it as directional. The same source gives a target LTV:CAC above 3:1 and payback under 12 months [S36].
- From the Aleph × Benchmarkit 2026 report, as cited secondhand: median CAC payback **16 months** (top quartile ≤6). Vertical SaaS median LTV:CAC **5.6×** vs 4.1× for horizontal. SMB/self-serve (<$5k ACV) median payback ≈11 months with NRR ≈97% [S36, S37].
- Draft LTV, with churn as our assumption:
  - Pro at 4%/mo churn: LTV ≈ $491, so LTV:CAC = **0.65–0.81×** at $610–$750 CAC. **Pro cannot sustain paid acquisition.** It must grow through App Store search, organic content and referrals (product-led growth).
  - Team at 2%/mo churn: LTV ≈ $5,883, so LTV:CAC = **7.8–9.6×**, with payback ≈6.4 months at a $750 CAC. **Paid and sales acquisition should target Teams.**
- No public construction-specific SMB logo-churn benchmark was found (**gap**).

---

## 7. Decisions needed from the founder

1. Choose the core packaging (A recommended), plus which of the B/C elements to include.
2. Price points for Pro, Team and human-CAD rates, and whether to run price tests before 2027-01-01, when Twindo changes its prices [S4].
3. Whether to offer human-assisted CAD at launch (it needs a vendor, QA staffing and an SLA) or after automated plan extraction ships.
4. Credit design: unit value, what consumes credits, and acceptance that IAP credits never expire.
5. Channel policy: IAP-only at launch, or US web link-out from day one with the risk that the remand changes the terms.
6. Enroll in the Apple Small Business Program before first sales (15%) [S27].
7. Fixed-cost budget and the target break-even month, to replace the $65k placeholder.

## 8. Gaps and unverified items

- Base magicplan per-project price, Matterport subscription prices, CubiCasa tier prices, Houzz Pro prices, SiteScape pricing and Roomio subscription pricing did not render or were not published. The figures shown are third-party or App Store search summaries.
- No public API pricing was found for competitors.
- CAC, LTV and gross-margin benchmarks are secondary sources. Pull the primary KeyBanc 2026 and Benchmarkit 2026 reports before using them in fundraising.
- The labor-hour assumptions for human CAD are unvalidated. Run vendor pilots.
- The web-search budget was exhausted during this session. Re-check the competitor prices marked UNVERIFIED in a later pass.

## 9. Sources (all verified 2026-12-12 unless noted)

| ID | Source | URL | Access |
|---|---|---|---|
| S1 | magicplan pricing | https://www.magicplan.app/pricing | Fetched; prices not rendered |
| S2 | magicplan help: payment terms | https://help.magicplan.app/payment-terms-magicplan-pro-plans | Search summary |
| S3 | SaaSworthy magicplan listing | https://www.saasworthy.com/product/magicplan-app/pricing | Search summary (third party) |
| S4 | Twindo pricing (canvas.io/pricing redirects here) | https://www.twindo.com/pricing | Fetched |
| S5 | "Canvas Is Now Twindo" | https://www.twindo.com/blog/canvas-is-now-twindo/ | Search summary |
| S6 | Polycam pricing | https://poly.cam/pricing | Fetched |
| S7 | Matterport plans | https://matterport.com/plans | Fetched |
| S8 | PricingSaaS Matterport tracker | https://pricingsaas.com/companies/matterport | Search summary (third party) |
| S9 | CubiCasa pricing | https://www.cubi.casa/pricing/ | Fetched; prices blank |
| S10 | CubiCasa App Store listing | https://apps.apple.com/us/app/cubicasa-2d-3d-floor-plans/id1439879192 | Search summary |
| S11 | HOVER pricing | https://hover.to/pricing/ | Fetched |
| S12 | ArcSite pricing | https://www.arcsite.com/pricing | Fetched |
| S13 | RoomScan Pro App Store (US) | https://apps.apple.com/us/app/-/id1504050801 | Search summary |
| S14 | Roomio App Store (AU) | https://apps.apple.com/au/app/id6752274376 | Search summary |
| S15 | CompanyCam pricing | https://companycam.com/pricing | Fetched |
| S16 | GetApp / Krowdbase FARO Sphere XG listings | https://www.krowdbase.com/software/faro-sphere-xg | Search summary (third party) |
| S17 | Houzz Pro pricing | https://houzz.com/houzz-pro/pricing | Fetched; prices not rendered |
| S18 | Capterra Houzz Pro pricing | https://www.capterra.com/p/199689/Houzz-Pro/pricing/ | Search summary (third party) |
| S19 | Procore pricing | https://www.procore.com/pricing | Search summary of official page |
| S20 | US BLS Occupational Outlook: Drafters | https://www.bls.gov/ooh/architecture-and-engineering/drafters.htm | Fetched |
| S21 | Cad Crowd: CAD drafting cost (2026) | https://www.cadcrowd.com/blog/how-much-do-cad-drafting-services-cost/ | Search summary (vendor) |
| S22 | Upwork: drafters in India | https://www.upwork.com/hire/drafting-freelancers/in/ | Search summary |
| S23 | Fiverr Scan-to-BIM gig; IndiaMART listing | https://fiverr.com/naeem_bim/do-accurate-scan-to-bim-3d-modeling-in-revit-from-point-cloud ; https://m.indiamart.com/proddetail/scan-to-bim-service-2856600691312.html | Search summary |
| S24 | Scan-to-BIM cost 2026; Revizto BIM cost | https://scan-to-bim.pages.dev/blog/scan-to-bim-cost ; https://revizto.com/en/bim-cost-price/ | Search summary (vendor) |
| S25 | Apple App Review Guidelines (3.1.x, 4.8, 5.1.x) | https://developer.apple.com/app-store/review/guidelines/ | Fetched |
| S26 | Apple: auto-renewable subscriptions | https://developer.apple.com/app-store/subscriptions/ | Fetched |
| S27 | Apple Small Business Program | https://developer.apple.com/app-store/small-business-program/ | Fetched |
| S28 | Stripe pricing | https://stripe.com/pricing | Fetched |
| S29 | Apple Form 10-K FY2026 (Legal Proceedings) | https://www.sec.gov/Archives/edgar/data/0000320193/000032019326000026/aapl-20260926.htm | Fetched |
| S30 | Fenwick: Ninth Circuit largely upholds ruling | https://www.fenwick.com/insights/publications/ninth-circuit-largely-upholds-ruling-in-epic-v-apple | Search summary |
| S31 | 9to5Mac: Apple proposes up to 15% link-out commission (2026-08-13) | https://9to5mac.com/2026/08/13/apple-proposes-commissions-of-up-to-15-for-off-app-store-purchases-in-the-us/ | Fetched |
| S32 | AppleInsider: Epic not satisfied (2026-08-13) | https://appleinsider.com/articles/26/08/13/apples-latest-commission-rates-for-external-app-store-purchases-havent-satisfied-epic | Search summary |
| S33 | Apple: Changes for apps in the EU | https://developer.apple.com/support/dma-and-apps-in-the-EU | Fetched |
| S34 | Apple Developer Forums: 3.1.3(e) digital vs physical | https://developer.apple.com/forums/thread/712635 | Search summary (opinions, not Apple policy) |
| S35 | SaaSRise 2026 benchmarks; Stealth Agents gross margin | https://saasrise.com/blog/saas-benchmark-report-2026 ; https://stealthagents.com/research/startup-gross-margin-benchmarks-2026 | Search summary (secondary) |
| S36 | SaaS Hero: construction software CAC 2026 | https://www.saashero.net/strategy/construction-software-cac-metrics-2026/ | Search summary (agency) |
| S37 | Aleph: 2026 SaaS benchmarks takeaways | https://www.getaleph.com/blog/2026-saas-benchmarks-takeaways | Search summary |
