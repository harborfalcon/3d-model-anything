# Competitor analysis (synthesis)

- **Status:** M0 research synthesis, for founder review
- **Date:** 2026-12-12
- **Scope:** The 25 products and platforms covered in Archisign's raw competitor and integration research, organized into a market map, per-competitor profiles, recent market events, gaps, opportunities and threats.
- **Companion documents:**
  - [competitor-feature-matrix.md](./competitor-feature-matrix.md): merged feature matrix, capability matrix, traceability seed, requirement appendix (`REQ-*` IDs used below)
  - [competitor-pricing.md](./competitor-pricing.md): normalized pricing
  - [integration-matrix.md](./integration-matrix.md): integration master table and roadmap
- **Raw sources (detail, quotes and URLs live there):**
  - [_raw/direct-competitors.md](./_raw/direct-competitors.md): magicplan, Twindo, Roomio, Biltum, SimplyWise, CompanyCam (+ CompanyCam integration catalog)
  - [_raw/additional-competitors.md](./_raw/additional-competitors.md): Matterport, Polycam, CubiCasa, RoomScan Pro, SiteScape, RENDR, HOVER, OpenSpace, Cupix, ArcSite, Fieldwire, Houzz Pro, Procore, Autodesk Forma, DocuSketch, iGUIDE, Bluebeam
  - [_raw/twindo-cad-compatibility.md](./_raw/twindo-cad-compatibility.md): Twindo's CAD/BIM list, Chief Architect, Home Designer, Archicad, Vectorworks
  - [_raw/integrations-vertical.md](./_raw/integrations-vertical.md) and [_raw/integrations-horizontal.md](./_raw/integrations-horizontal.md)
  - [2020-design-integration.md](./2020-design-integration.md) and [cad-format-feasibility.md](./cad-format-feasibility.md)

## Method and evidence rules

- This document **summarizes** the raw files. No new web research was done. Contradictions between raw files were resolved by preferring the deeper, primary-sourced section; each resolution is listed in [§9](#9-contradictions-resolved-in-this-synthesis).
- Labels are carried over unchanged. "Verified 2026-12-12" means a raw file read the source on that date. **Unverified** means the raw file could not confirm it, and it stays Unverified here. Vendor accuracy figures are vendor claims unless marked independent.
- Demand, priority and "opportunity" ratings are analyst judgement, not measured data.
- Quotes are kept under 15 words.
- **Prompt-injection note:** one upstream research pass reported a search result that contained embedded instructions aimed at the research agent. They were ignored. All raw-file content is treated as data, and nothing in this synthesis acts on instructions found inside sources.

---

## 1. Executive summary

1. **The market splits into "instant but shallow" and "deep but slow".** Self-serve capture apps (magicplan, Polycam, RoomScan Pro, RENDR, Biltum) produce plans in minutes but stop at neutral or 2D formats (no DWG/RVT in magicplan; no IFC/RVT in Polycam). Native CAD/BIM (Revit, Archicad, Chief, SketchUp, Vectorworks, 2020 Design) comes from **human-in-the-loop services** (Twindo, Matterport add-ons, iGUIDE) at $0.14–$0.55/sq ft and **days** of turnaround, multiplied per format at Twindo. No one combines instant, editable, accurate geometry with design-grade CAD/BIM handoff.
2. **Nobody publishes independently validated accuracy.** Claims range from "±½ inch" (Polycam) to "two-inch" (OpenSpace) to "up to 99%" (Twindo, DocuSketch). The only independent figures are a small 2020 magicplan test (about 50–170 mm error). Matterport's own blog puts smartphone LiDAR at "±100–200mm". This is open positioning territory.
3. **Estimating is rarely tied to geometry.** SimplyWise estimates from descriptions and photos, and its plan cannot be edited or attached. Biltum writes JobTread budgets but needs the customer's own Claude/ChatGPT subscription. magicplan has the best scan-linked estimate module but sells it through per-project commitments with a 10-project monthly minimum.
4. **Photo documentation is flat.** CompanyCam (the category leader, 94 integrations) has no floor plans or 3D, and its own blog sends users to magicplan, Twindo and Polycam. OpenSpace pins photos to plans but prices by annual construction volume, which excludes small firms.
5. **AI agents and MCP are now table stakes.** magicplan (MCP + seven skills), CompanyCam (MCP server), Cupix (MCP), Bluebeam Max ("AI integration via MCP") and Procore (Helix agents, consumption-priced agentic APIs) all ship or announce agent interfaces.
6. **Pricing friction is the most common complaint.** Minimums and lock-ins (magicplan 10 projects/month and a 50% early-termination fee; CompanyCam 3-seat minimum on higher tiers), paywalls (Polycam floor plans only on Business), lock-out after lapse (ArcSite), and repricing (Matterport raised its entry price in Oct 2026).
7. **Ecosystem gatekeepers matter as much as competitors.** Procore (Managed Marketplace recertification), Verisk (Xactimate PRS partner program: 2-year commitment plus SOC 2 Type II), ServiceTitan (paid program), Buildertrend (no public API), Cyncly (`.kit` undocumented) and Trimble (SketchUp SDK by request) control access to large user bases.
8. **Consolidation continues.** CoStar owns Matterport (2025-02-28), AMETEK owns FARO/SiteScape (2025-07-21, SiteScape.ai cloud retired), Clear Capital owns CubiCasa and bought Restb.ai (May 2026), Autodesk renamed ACC to Autodesk Forma (2026-03-24), Canvas became Twindo, and CoConstruct is closing into Buildertrend (new projects end 2027-03-31).
9. **Chief Architect's free As-Built iOS app** feeds Premier X18 directly, so Archisign cannot win Chief users on wall capture alone. It must win on measurement fidelity, cabinets and fixtures, and cross-tool output.
10. **Recommended stance:** compete head-on with capture-first apps on accuracy, editing and CAD/BIM breadth; **integrate with** photo-doc and enterprise platforms (CompanyCam, Procore, JobTread, Autodesk Forma) as their spatial layer; offer an optional human Scan-to-CAD tier priced under Twindo. See the [top 10 opportunities](#6-top-10-opportunities-for-archisign).

---

## 2. Market map

Segments below follow the brief. Several vendors span segments; each is listed under its **primary** segment with secondary segments noted.

| Segment | What buyers get | Players (primary) | Also present (secondary) | Typical price anchor |
|---|---|---|---|---|
| **A. Capture-first apps** (self-serve scan → plan/model) | Phone LiDAR or camera scan; instant plan or mesh; self-serve export | magicplan, Polycam, RoomScan Pro, SiteScape (FARO/AMETEK), RENDR, Biltum, Chief Architect As-Built (free) | Matterport (smartphone capture), HOVER (interior LiDAR), CompanyCam (LiDAR Mode), ArcSite (AR Room Scanner), Houzz Pro ("Mobile Room Scan"), SimplyWise (LiDAR room scan) | $10–$150 per month per user or company |
| **B. Human-drafting services** (scan → people build files) | Native CAD/BIM or marketing plans in hours to days | Twindo (formerly Canvas), Roomio, CubiCasa (Clear Capital), iGUIDE (Planitar), DocuSketch | Matterport (schematic plans, BIM add-on, MatterPak), HOVER (hours-long processing; human share Unverified) | $11–$15 per marketing plan; $0.14–$0.55/sq ft for CAD/BIM |
| **C. Photo-doc and field-workflow platforms** (SMB) | Photos, checklists, reports, proposals, takeoff, estimating, CRM | CompanyCam, ArcSite, Houzz Pro, SimplyWise | Fieldwire (plans + tasks), magicplan (forms, reports, estimates), Biltum (budgets into JobTread) | $15–$200 per month per company or user |
| **D. Enterprise construction platforms** | PM, drawings, RFIs, takeoff, BIM coordination, reality capture | Procore, Autodesk Forma (ex-ACC), OpenSpace, Cupix, Fieldwire (Hilti), Bluebeam (Nemetschek) | Matterport Enterprise (Forma and Procore connectors) | Annual construction volume (ACV), quote-based, or ~$260–$1,400 per seat per year |
| **E. Insurance and restoration** | Claim sketches (ESX/FML), moisture logs, carrier-accepted measurements | DocuSketch, HOVER, magicplan (restoration positioning), Xactimate/XactAnalysis (Verisk, gatekeeper), Encircle, Cotality (ex-CoreLogic/Symbility) | Matterport (Xactimate sketches, Cotality), iGUIDE (ESX), RoomScan Pro (ESX, Symbility), CubiCasa (insurance/appraisal partners) | Per sketch $30–$55; packs $379–$1,095/month |

**Two axes that explain the map** (analyst framing):

- **Automation vs. human labor.** Segment A is automated and instant; segment B is human and slow. Twindo sits at the boundary ("AI with a human touch", plus an instant "Draft" model).
- **Capture vs. workflow.** Segments A and B own capture; C and D own the workflow and rely on partners for capture (Procore and Autodesk get reality capture through OpenSpace, Cupix and Matterport). CompanyCam explicitly points users to capture apps.

**Where Archisign sits:** an automated capture-first app (A) whose output is good enough to replace much of segment B, with enough site documentation and estimating (C) to stand alone for small firms, and integrations that make it the spatial layer inside C, D and E.

---

## 3. Competitor profiles

Each profile is one paragraph. Full detail, sources and verification labels are in the linked raw file.

### 3.1 Capture-first apps

**magicplan** ([raw](./_raw/direct-competitors.md#1-magicplan)). The established leader (4.7 from about 42K App Store ratings), now positioned around **restoration and insurance**: LiDAR or AR capture, moisture mapping, forms, 360 photos, reports, and a full estimate module with price lists, versions, markups and e-signature. Strengths: Xactimate ESX and Cotality FML exports, Bluetooth laser meters (Leica, Bosch, DeWalt, Stanley, Stabila, MILESEEY), a public REST API with a project-updated webhook, an **MCP server with seven skills** for Claude and ChatGPT, a built-in "From magicplan cloud" importer inside 2020 Design Flex, unlimited users on PRO, and 36 listed integrations (many likely Zapier-powered; Unverified). Weaknesses: no DWG or RVT, DXF exported without dimensions, no published accuracy tolerance (an independent 2020 test found about 50 mm error in simple rooms and about 170 mm in complex ones), and a per-project business model with a 10-project monthly minimum and a 50% early-termination fee. Per-project list prices are **Unverified** (the pricing page did not render). Complaints: learning curve, objects shown only in 2D, fixed wall thickness, awkward dimension edits, measurement drift, and a restrictive 2-project free sampler.

**Polycam** ([raw](./_raw/additional-competitors.md#polycam)). The broadest capture-mode app (LiDAR, photogrammetry, Gaussian splats, 360, drone, AI captures) with a large consumer funnel (4.6 from 44K ratings) and many mesh and point-cloud formats, including DXF and ESX. Floor plans and advanced measurement are locked to **Business ($300/user/yr on sale, $400 list)**, and the API is Enterprise-only and in beta. IFC/RVT are not listed (Unverified). Vendor accuracy claim: "+/-½ inch" on standard interiors. Complaints: paywalled dimensions and floor plans, price increases, scans lost mid-capture, and Apple/Polycam billing disputes.

**RoomScan Pro (Locometric)** ([raw](./_raw/additional-competitors.md#roomscan-pro-locometric)). The cheapest pro LiDAR plan app ($9.99/mo or $119.99/yr, "no usage fees") with a wide export list: DXF, **IFC**, FML, Xactimate ESX, OBJ, PLY and more. A small team with stability problems: crashes in multi-room scans, dropped openings and distorted room joins (4.3 from about 2.2K ratings). No cloud collaboration or estimating was found. A third-party reviewer estimated about 1 inch accuracy; the developer gives no number.

**SiteScape (FARO, now AMETEK)** ([raw](./_raw/additional-competitors.md#sitescape-faro-now-part-of-ametek)). A free iPhone/iPad LiDAR point-cloud app with Pro at $49.99/mo or $499/yr (E57/PLY, RCP reported). Its **SiteScape.ai cloud was retired** and moved into FARO Sphere XG, so it now feeds FARO's enterprise stack. No floor-plan editor, estimating or PM. Independent AEC users who relied on SiteScape.ai sharing are a displaced segment.

**RENDR (HomeQuote)** ([raw](./_raw/additional-competitors.md#rendr-homequote-inc)). LiDAR scan-to-plan for remodelers and kitchen/bath and cabinet dealers at **$149/mo**, with remote homeowner scanning, offline capture, photos and notes, and integrations into Cabinet Vision, Chief Architect, 2020 Design Flex, ProKitchen, Buildxact and JobTread. Its "Flex Core" editor is single-version and overwrites the original. Small review base (4.5 from 48 ratings); one complaint about missed demos and slow support. It proves remodelers pay about $149/mo for scan-to-design-tool export.

**Biltum** ([raw](./_raw/direct-competitors.md#4-biltum)). A very small company (analyst inference) that turns a RoomPlan "Job Scan" plus recorded customer conversations into **JobTread budgets** using a custom Claude plugin trained on the company's past budgets. $98/mo per company plus $49 per seat, and **customers must pay for their own Claude or ChatGPT**. Exports DXF tuned for Chief Architect, ProKitchen, CabBuilder and 2020 Design. Its LiDAR field guide is the most candid accuracy statement in the set (about ½–1 in on careful walls; ducted ceilings can read 1 ft or more low; RoomPlan simplifies to flat walls and boxes). App Store presence and reviews: **Unverified** (not searched).

**Chief Architect As-Built** ([raw](./_raw/twindo-cad-compatibility.md#42-chief-architect-premier-and-interiors)). A **free** first-party iOS LiDAR app that captures walls, windows, doors and annotations and syncs through Chief Cloud into Premier X18+. No third-party access to this pipeline is documented, and cabinets are not mentioned. It removes "wall capture into Chief" as a reason to buy a third-party app.

### 3.2 Human-drafting services

**Twindo (formerly Canvas, Occipital)** ([raw](./_raw/direct-competitors.md#2-twindo-formerly-canvas-by-occipital), [CAD detail](./_raw/twindo-cad-compatibility.md)). The scan-to-CAD/BIM reference: scan with a LiDAR iPhone/iPad (or upload point clouds and 2D plans, both beta), and AI plus human modelers deliver **native** Revit, Archicad, SketchUp, Chief Architect, Vectorworks and 2020 Design files (plus DWG, IFC, DAE and a measurement report) at LOD 200. Pricing is transparent: free Starter, Essentials $29/mo, Scale $100/mo billed annually, then $0.14–$0.55/sq ft depending on deliverable and plan, with $10–$20 minimums. Turnaround is about 2–7+ business days and **multiplies by the number of formats**; rush (+20%) is not guaranteed. Vendor claims 12,000+ users and "up to 99%" accuracy, with no independent validation. Strong reviews (4.8 from about 1.1K) praising time savings; no complaints visible, thin independent coverage. No self-serve plan editor, no estimating, and no public API documentation despite an "SDK + API" claim. Prices change on 2027-01-01, and its 2020 deliverable moves to Design Flex v14.

**Roomio (PHORIA)** ([raw](./_raw/direct-competitors.md#3-roomio)). Pay-per-plan marketing floor plans for real-estate agents and photographers: **$11 (2D) / $15 (3D)**, 12–24 h human drafting, Express +$4, first plan free, multi-currency, ANSI Z765 and RICS area standards applied by address (vendor claim), iOS and Android, and an API with webhooks. Output is marketing images only (no DWG/DXF/IFC), and the editor changes text, not geometry. Very small review base.

**CubiCasa (Clear Capital)** ([raw](./_raw/additional-competitors.md#cubicasa-owned-by-clear-capital-since-2021)). Phone video scan (any phone, LiDAR optional) processed into 2D/3D plans within 6–48 h; strong in real estate, appraisal (GLA aligned to ANSI Z765) and MLS partnerships, with free base plans in the US and a mature partner API and scanning SDK. CAD files (DWG, DAE, OBJ, FBX) only at PLUS. Paid per-scan prices are **Unverified** (page fields blank). Vendor-affiliated accuracy claim of 95–97% from internal 2021 studies. Complaints: inaccurate plans (missing island, phantom door, missing wall) and pricing changes (4.0 from 211 ratings).

**iGUIDE (Planitar)** ([raw](./_raw/additional-competitors.md#iguide-planitar)). Proprietary PLANIX camera ($2,599 USD) plus per-property processing priced in CAD (Standard from CA$48; DWG floor plan add-on CA$0.028/ft²; Xactimate ESX from CA$42), 24 h turnaround. No numeric accuracy claim or API on the pricing page.

**DocuSketch** ([raw](./_raw/additional-competitors.md#docusketch)). 360-camera capture for restoration and insurance, with human-validated ESX/FML sketches sold in monthly packs ($379 for 5 to $1,095 for 20 express) and an optional in-house estimating service ($500–$1,950/mo plus overage). Vendor claims "99% accuracy". No free tier.

### 3.3 Photo-documentation and field-workflow platforms

**CompanyCam** ([raw](./_raw/direct-competitors.md#6-companycam)). The category-defining contractor photo platform (4.8 from about 33K ratings): stamped photos, galleries, checklists, reports, AI captions and reports, sales suite (AI proposals, price book, invoicing), and **the largest integration ecosystem in the set** (94 named integrations plus Zapier and a Chrome extension). Modern OAuth 2.0 public API with webhooks, OpenAPI spec, a partner program and an MCP server; the legacy v2 API sunsets in 2027 (date conflict noted in §9). LiDAR Mode (Scale plan only) stores depth with a photo for later line measurements, but there are **no floor plans, room scans or 3D models**. Pricing: Core $63, Crew $129, Scale $199 per month (billed annually, 1–3 users included), +$29/user. Complaints: price, the seat minimum, aggressive sales follow-up, photo counts not matching, and background location use.

**ArcSite** ([raw](./_raw/additional-competitors.md#arcsite)). iPad-first mobile CAD for field sales (fencing, flooring, HVAC, decks, solar, remodeling): drawing, AR Room Scanner on LiDAR devices, laser meters (Bosch, Leica, Moasure), automated takeoff, estimates, proposals, e-signature, payments, change orders and financing. 19 integrations, a public REST API (Estimates tier and up), SOC 2 Type II and ISO 27001. $14.99–$159.99/mo. Exports DXF/DWG but no 3D model or IFC. Complaints: price, **no access to anything after the trial or subscription ends**, clunky multi-floor layering (4.7 from 9.4K ratings).

**Houzz Pro** ([raw](./_raw/additional-competitors.md#houzz-pro)). All-in-one business software for remodelers and interior designers (CRM, estimates, 3D floor planner with monthly conversion caps, takeoffs on higher tiers) tied to the Houzz marketplace. Prices are not shown publicly; Teams adds $50/user/mo. "Mobile Room Scan" is listed, but LiDAR use is **Unverified**. No public Pro back-office API; Zapier only pushes data into Houzz Pro.

**SimplyWise Cost Estimator** ([raw](./_raw/direct-competitors.md#5-simplywise-cost-estimator)). A low-price ($29.99/mo or $239.99/yr) AI estimator for residential repair and remodel trades: estimates from photos, voice, text, plans or a LiDAR room scan in seconds, with markups, AI upsells, client forms, signatures and invoicing. Pricing comes from national cost databases plus the nearest Home Depot. Photos are not used to measure, the 2D plan **cannot be edited or attached to the estimate**, and there are no change orders, CAD, integrations or API. 4.8 from about 45K ratings (the count may be inherited from an earlier app; Unverified).

### 3.4 Enterprise construction platforms

**Procore** ([raw](./_raw/additional-competitors.md#procore)). The leading construction management platform (4.6 from about 47K ratings): field photos, drawings, punch, RFIs, daily logs, Procore Takeoff with AI symbol recognition, and Helix AI (Agent Builder, RFI agent, photo analysis, consumption-priced agentic APIs announced 2026-03-02). Annual pricing by annual construction volume with unlimited users, no public prices; reviewers report 2–10%+ renewal increases (anecdotal). **No native LiDAR or floor-plan capture**; it relies on partners. Over 500 integrations; the marketplace is becoming a curated **Managed Marketplace**, and existing partners must recertify in FY26. Free REST API with OAuth 2.0 and a sandbox.

**Autodesk Forma (renamed from Autodesk Construction Cloud on 2026-03-24)** ([raw](./_raw/additional-competitors.md#autodesk-construction-cloud--renamed-autodesk-forma-2026-03-24)). Document management, Build, Takeoff, Estimate, BIM coordination, ReCap Pro and the native Revit/IFC ecosystem, sold as quote-based bundles; third-party trackers put Build at about $800–$1,400 per user per year (**Unverified**; autodesk.com blocked fetches). No native phone-LiDAR capture. APIs (APS) unchanged by the rename; APS moved to rated APIs plus a free tier in Dec 2025.

**OpenSpace** ([raw](./_raw/additional-competitors.md#openspace)). 360 hardhat-camera walks auto-pinned to plans, plus phone LiDAR scans ("two-inch accuracy"), drone capture, BIM comparison, issues and RFIs, Procore and Autodesk integrations. Priced by annual construction volume with no published prices or free tier; API on Enterprise only. Strong for GCs, out of reach for small firms.

**Cupix** ([raw](./_raw/additional-competitors.md#cupix)). 360-video digital twins for construction, plants and infrastructure, with AI progress tracking against BIM, AR overlay, and a **Cupix MCP** for external agents (no documented REST API). Quote-based pricing; no numeric accuracy claim.

**Fieldwire (by Hilti)** ([raw](./_raw/additional-competitors.md#fieldwire-by-hilti)). Plan-centric field management with a generous free tier (5 users, 3 projects) and transparent per-seat pricing ($39–$89/user/mo, annual). No reality capture or measurement. API access requires custom contracts of $5,000+ or a sales add-on. Natural integration target for plan and photo uploads.

**Bluebeam (Nemetschek)** ([raw](./_raw/additional-competitors.md#bluebeam-nemetschek)). The AEC standard for PDF markup and 2D takeoff ($260–$590/user/yr); the Max tier adds AI drawing review and "AI integration via MCP". No reality capture. Relevant as a takeoff price benchmark and a scaled-PDF export target.

**Matterport (CoStar since 2025-02-28)** ([raw](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28)). The digital-twin and virtual-tour leader (Pro3 camera ±20 mm at 10 m; smartphone capture far less accurate by its own figures), with free automated room measurements ("Property Intelligence"), paid human add-ons (schematic floor plans $14.99–$39.99, MatterPak $49–$59, LOD 200 Revit priced by sq ft), Xactimate sketches and Cotality, and Forma/Procore connectors on Enterprise. Active-Space subscriptions; in about October 2026 the cheap Starter and Business tiers were removed and Professional's entry price rose from $58 to $90/mo (PricingSaaS, third-party). Complaints include a scan library deleted after an acquisition, added UI steps and sign-in issues. Little field or estimating workflow.

### 3.5 Insurance and restoration specialists

**HOVER** ([raw](./_raw/additional-competitors.md#hover)). Photo-based **exterior** 3D measurement (roof, siding, windows) plus interior LiDAR (about 1 minute) and non-LiDAR "Universal" capture (about 3 hours), estimates, proposals, design visualization and material ordering. Insurance acceptance is its moat ("within 2-5%" per a carrier study without public methodology). Per-project fees ($9–$299) plus Pro ($999/yr) or Business ($2,999/yr); first 3 projects free; API included on every plan. Interior is secondary and nothing is instant for exteriors. Complaints: bugs, outbuildings, report access, extensive tracking-data privacy label.

**magicplan** and **DocuSketch** (profiled above) are the other restoration-focused competitors. **Xactimate/XactAnalysis (Verisk)**, **Encircle** and **Cotality** are covered as integration targets in [integration-matrix.md](./integration-matrix.md); Verisk's PRS partner program is the gate to native ESX delivery.

### 3.6 Adjacent first-party capture

**Cyncly Scan / Room Survey** ([source](./2020-design-integration.md#5-cyncly-developer-and-partner-channels)). Cyncly's own LiDAR iPhone app (announced 2024-10-23) feeds Winner Flex, Spaces Flex and Innoplus, **not** Design Flex. Cyncly could extend it to Design Flex, which would compete with any third-party 2020 route.

---

## 4. Recent market events

| Date | Event | Why it matters | Source (raw file) |
|---|---|---|---|
| 2021 | Clear Capital acquires CubiCasa | Appraisal/GSE distribution for phone-scan plans | [additional](./_raw/additional-competitors.md#cubicasa-owned-by-clear-capital-since-2021), verified 2026-12-12 |
| 2021 (reported) | Hilti acquires Fieldwire | Pricing page is branded "Fieldwire by Hilti"; acquisition itself **not re-verified** | [additional](./_raw/additional-competitors.md#fieldwire-by-hilti) |
| Feb 2021 | Buildertrend acquires CoConstruct | CoConstruct is migrating into Buildertrend | [vertical](./_raw/integrations-vertical.md#23-buildertrend-and-coconstruct), verified 2026-12-12 |
| 2022-12-01 | FARO acquires SiteScape | SiteScape becomes a FARO feeder | [additional](./_raw/additional-competitors.md#sitescape-faro-now-part-of-ametek), verified 2026-12-12 |
| 2024-10-23 | Cyncly announces Cyncly Scan (LiDAR) for Winner/Spaces Flex and Innoplus | First-party scanning in the kitchen/bath design ecosystem | [2020 doc](./2020-design-integration.md), verified 2026-12-12 |
| Early 2024 | Matterport launches automated room measurements ("Property Intelligence") at no extra charge | Free automated measurements raise the floor for tours | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28), verified 2026-12-12 |
| 2025-02-28 | CoStar completes its Matterport acquisition (about $1.9B) | Homes.com distribution; post-acquisition trust complaints | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28), verified 2026-12-12 |
| 2025-05-29 | Slack throttles history reads for non-Marketplace commercial apps | Low impact for notify-only use | [horizontal](./_raw/integrations-horizontal.md#28-slack), verified 2026-12-12 |
| 2025-07-21 | AMETEK completes its FARO acquisition (about $920M); SiteScape.ai cloud retired into FARO Sphere XG | Displaced independent SiteScape users | [additional](./_raw/additional-competitors.md#sitescape-faro-now-part-of-ametek), verified 2026-12-12 |
| 2025-07-28 | Intuit App Partner Program fees begin (QuickBooks API) | Metered reads; Premium APIs need paid tiers | [horizontal](./_raw/integrations-horizontal.md#21-quickbooks-online-intuit), verified 2026-12-12 (dollar amounts secondary) |
| Oct 2025 | Procore Helix Agent Builder enters open beta | Procore building agents on its own data | [additional](./_raw/additional-competitors.md#procore), verified 2026-12-12 |
| Dec 2025 | Autodesk APS moves to rated APIs and a free tier; Revit/AutoCAD Automation prices rise | Native RVT via Design Automation gets costlier; rate not public as text | [cad-format-feasibility](./cad-format-feasibility.md#43-rvt--rfa-revit), verified 2026-12-12 |
| Dec 2025 | Xero API pricing change; reported ban on training AI/ML on Xero API data | Legal review needed before any ML use of accounting data | [horizontal](./_raw/integrations-horizontal.md#22-xero), verified 2026-12-12 (secondary for the AI clause) |
| 2026-03-02 | Procore announces agentic APIs (Datagrid infrastructure), consumption-priced | Agent access to Procore data becomes a paid layer | [additional](./_raw/additional-competitors.md#procore), verified 2026-12-12 |
| 2026-03-02 | Xero requires granular scopes for new apps | Affects Archisign's Xero adapter design | [horizontal](./_raw/integrations-horizontal.md#22-xero), verified 2026-12-12 |
| 2026-03-24 | Autodesk Construction Cloud renamed **Autodesk Forma** (Build, Data Management, Takeoff, Estimate…) | Naming only; URLs, logins and APIs unchanged per Autodesk | [additional](./_raw/additional-competitors.md#autodesk-construction-cloud--renamed-autodesk-forma-2026-03-24), verified 2026-12-12 |
| May 2026 | Clear Capital (CubiCasa owner) acquires Restb.ai | AI photo enrichment joins a phone-scan floor-plan business | [additional](./_raw/additional-competitors.md#cubicasa-owned-by-clear-capital-since-2021), verified 2026-12-12 |
| 2026-05-18 to 22 | Microsoft retires Office 365 Connectors in Teams | Teams notifications must use Workflows webhooks or a bot | [horizontal](./_raw/integrations-horizontal.md#29-microsoft-teams), verified 2026-12-12 |
| 2026-07-28 | New MCP specification revision (stateless, Client ID Metadata Documents) | Target spec for an Archisign MCP server | [horizontal](./_raw/integrations-horizontal.md#219-remote-mcp-server), verified 2026-12-12 |
| ~2026-10-11 | Matterport removes Starter and Business tiers; Professional entry rises from $58 to $90/mo; Free shown only as a link | Price-sensitive tour users displaced | [additional](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) (PricingSaaS, third-party), verified 2026-12-12 |
| 2026-10-06 | Autodesk AEC Data Model API "data out" pricing takes effect | Cost input for any Forma read integration | [vertical](./_raw/integrations-vertical.md#22-autodesk-construction-cloud--aps), verified 2026-12-12 |
| FY26 | Procore Managed Marketplace: existing partners must recertify | Budget certification effort for a Procore listing | [additional](./_raw/additional-competitors.md#procore), verified 2026-12-12 |
| 2026-12-07 to 2027-01-29 | ArcSite promo: annual Estimates-tier licenses include an iPad | Aggressive bundling in field-sales CAD | [additional](./_raw/additional-competitors.md#arcsite), verified 2026-12-12 |
| Current | Polycam "winter sale": Business $300/user/yr from $400 | Business tier price may revert | [additional](./_raw/additional-competitors.md#polycam), verified 2026-12-12 |
| Current (date not captured) | Canvas renamed **Twindo**; canvas.io redirects to twindo.com | Brand change only; same Occipital product | [direct](./_raw/direct-competitors.md#2-twindo-formerly-canvas-by-occipital), verified 2026-12-12 |
| 2027-01-01 | Twindo pricing change (residential Starter +$0.01/sq ft; others unchanged; WA/TX sales tax) and 2020 deliverable moves to Design Flex v14 | See [pricing](./competitor-pricing.md#8-upcoming-and-recent-price-changes) | [twindo-cad](./_raw/twindo-cad-compatibility.md#3-twindo-service-model-pricing-and-turnaround), verified 2026-12-12 |
| 2027 (early 2027 or Sept 2027) | CompanyCam legacy v2 API sunset | Build only on the new Public API | [direct](./_raw/direct-competitors.md#public-api-1); dates conflict, see §9 |
| 2027-02-01 / 2027-04-01 | Google Workspace APIs: AI-agent quota rule, then optional Scaled Tier billing | Stay on `drive.file` and Standard Tier | [horizontal](./_raw/integrations-horizontal.md#24-google-drive), verified 2026-12-12 |
| 2027-03-31 | Last date to add new CoConstruct projects | Do not build for CoConstruct | [vertical](./_raw/integrations-vertical.md#23-buildertrend-and-coconstruct), verified 2026-12-12 |

Also noted: Matterport dropped Leica BLK360 G1 support in app v5.57+, and magicplan recently added project assignees, user roles and an activity feed (both verified 2026-12-12 in the raw files).

---

## 5. Cross-cutting gaps

Each gap is a pattern across several competitors, with the evidence.

| # | Gap | Evidence |
|---|---|---|
| G1 | **No independently validated accuracy** anywhere in phone LiDAR | Every claim in the accuracy table of [_raw/additional-competitors.md](./_raw/additional-competitors.md#published-accuracy-claims) is a vendor claim; magicplan publishes no figure; Twindo "up to 99%" is unvalidated; the only independent test (magicplan, 2020) is old and single-trial |
| G2 | **Instant and native CAD/BIM are never offered together** | Self-serve apps stop at DXF/IFC/mesh (magicplan no DWG/RVT; Polycam no IFC/RVT listed; RoomScan IFC but no DWG). Native files come from people: Twindo days × formats, Matterport BIM add-on "as few as two business days", CubiCasa CAD only at PLUS with hours of turnaround |
| G3 | **Weak geometry editing** | Roomio edits text only; SimplyWise plan not editable; magicplan wall thickness and dimension edits criticized; RENDR overwrites the original; Twindo has no editor |
| G4 | **RoomPlan-level geometry limits** | Biltum: flat walls, one height per wall, ducted ceilings 1 ft+ low, vaulted 2 ft+ off; magicplan objects 2D-only; RoomScan multi-room crashes and distorted joins; CubiCasa missing walls and phantom doors |
| G5 | **Estimating disconnected from measured geometry** | SimplyWise (description-driven, no change orders, no tax jurisdiction, no O&P); Biltum (JobTread-only, BYO LLM); HOVER and ArcSite estimate well but lack interior 3D/BIM |
| G6 | **Site photos are not spatial for SMBs** | CompanyCam flat feed, no plans; OpenSpace and Cupix pin to plans but are ACV/quote priced |
| G7 | **Pricing friction and lock-in** | magicplan minimums and 50% exit fee; CompanyCam seat minimums and price complaints; Polycam paywalls; ArcSite lock-out after lapse; Matterport repricing; Procore renewal increases (anecdotal) |
| G8 | **APIs gated to enterprise** | Polycam (Enterprise, beta), Fieldwire ($5K+ contracts), OpenSpace (Enterprise), Matterport (full APIs on Enterprise); Twindo has no public docs. Open APIs exist at CompanyCam, HOVER (all plans), ArcSite (Estimates tier) and magicplan (Report/PRO) |
| G9 | **AI that needs the customer's own LLM, or no AI at all** | Biltum requires a customer Claude/ChatGPT subscription; Roomio, Twindo and RoomScan advertise none |
| G10 | **Design-tool handoff is either human or partner-gated** | `.kit`, `.plan`, `.pln`, `.vwx` have no public writers; SKP needs Trimble approval; RVT needs APS or ODA; only Twindo (human) and magicplan (Cyncly import) reach 2020 Design today |
| G11 | **Portfolio and multi-site surveys are service-only** | Twindo targets multi-site retail, QSR, hospitality and fire safety through its drafting service; no self-serve portfolio survey workflow appears in the raw research (analyst inference from absence) |

---

## 6. Top 10 opportunities for Archisign

Ordered by expected impact (analyst judgement). Requirement IDs refer to the appendix in [competitor-feature-matrix.md](./competitor-feature-matrix.md#appendix-a-requirement-ids).

| # | Opportunity | Evidence | Requirements |
|---|---|---|---|
| 1 | **Instant, self-serve CAD/BIM from the scan**: IFC4/IFC2x3 and dimensioned DXF in minutes, all formats from one scan with no per-format surcharge or turnaround; DWG and native RVT in later phases | Twindo turnaround multiplies per format and rush is not guaranteed; Matterport charges $49–$59 for MatterPak and sq-ft pricing for BIM; magicplan DXF has no dimensions; IFC/DXF/OBJ/E57 are $0-licensing on Linux ([cad-format-feasibility](./cad-format-feasibility.md#1-executive-summary)) | REQ-CAD-01, -02, -03, -04, -13, -14 |
| 2 | **Published, independently validated accuracy with per-value provenance** | No competitor has independent validation (G1); Biltum's candid guide shows buyers value honesty; magicplan independent error 50–170 mm | REQ-MEAS-06, -08, -09; REQ-BIZ-09 |
| 3 | **Scan → editable plan → estimate, with quantities linked to geometry** (change orders, tax jurisdictions, O&P, e-signature, deposits) | SimplyWise plan not editable or attachable, no change orders; Biltum JobTread-only and BYO LLM; magicplan estimate behind per-project commitments | REQ-EST-01, -03, -04, -05, -06; REQ-PLAN-04 |
| 4 | **Be the spatial layer inside CompanyCam, Procore and JobTread** instead of fighting them on photo docs or PM | CompanyCam has no floor plans and refers users to magicplan/Twindo/Polycam; Procore and Autodesk rely on capture partners; JobTread courts CoConstruct refugees and already integrates CompanyCam and Hover | REQ-INT-08, -10, -01 |
| 5 | **Spatial site documentation for SMBs ("OpenSpace-lite")**: photos, issues and 360s pinned to plan and 3D, with branded reports | OpenSpace/Cupix priced by ACV or quote; CompanyCam flat feed; magicplan already links photos to rooms in restoration | REQ-DOC-02, -04, -05, -06; REQ-WEB-02, -06 |
| 6 | **Design-tool export profiles for residential and K&B designers**: 2020 Design-ready DWG (R2013, inches), Chief "CAD to Walls" DXF plus 3D symbols, Archicad/Vectorworks IFC presets | Twindo prices 2020 and Archicad output at its premium tier; RENDR at $149/mo and Biltum DXF prove demand; magicplan's 2020 cloud import shows the partner route | REQ-CAD-09, -10, -11 |
| 7 | **Fair, transparent pricing**: real free tier, read-only access forever, solo plans with no seat minimums, usage option without lock-in | magicplan minimums and exit fee; CompanyCam seat minimums; ArcSite lock-out; Polycam floor-plan paywall; Matterport entry price raised from $58 to $90/mo | REQ-BIZ-01, -02, -03, -04 |
| 8 | **Optional human Scan-to-CAD tier priced below Twindo, without per-format multipliers** | Twindo $0.14–$0.55/sq ft with $10–$20 minimums; offshore COGS estimated at about $0.04–$0.07/sq ft in [business-model.md](./business-model.md#2-outsourced-scan-to-cad--drafting-labor-cogs-inputs) (placeholder assumptions) | REQ-CAD-15; REQ-BIZ-05; REQ-WEB-07 |
| 9 | **Agent-ready platform on day one**: public API, Standard Webhooks, Zapier and an MCP server, with AI included in the subscription | magicplan, CompanyCam, Cupix and Bluebeam ship MCP; Procore monetizes agentic APIs; Biltum makes customers buy their own LLM; Polycam/Fieldwire/OpenSpace gate APIs | REQ-INT-01, -02, -03, -04; REQ-BIZ-08 |
| 10 | **Geometry beyond RoomPlan, and stable multi-room capture**: retained mesh and point cloud, wall thickness, sloped ceilings and soffits, 3D objects, crash-safe autosave | Biltum's RoomPlan limits; RoomScan multi-room crashes; magicplan 2D-only objects and fixed wall thickness; Polycam lost scans | REQ-SCAN-02, -03, -06; REQ-PLAN-02, -03 |

**Further opportunities (not top 10):** instant ANSI Z765/RICS marketing plans that undercut Roomio's 12–24 h wait (REQ-MEAS-04, REQ-PLAN-06); win displaced SiteScape.ai and Matterport Starter users (REQ-CAD-07, REQ-BIZ-01); a white-label capture SDK and order API like CubiCasa's (REQ-INT-12); invite-to-capture for remote clients like Twindo, HOVER and RENDR (REQ-SCAN-07).

---

## 7. Threats

| Threat | Evidence | Severity (judgement) | Mitigation | Requirements |
|---|---|---|---|---|
| **Chief Architect's free As-Built app** feeds Premier X18 natively; no third-party pipeline | [twindo-cad §4.2](./_raw/twindo-cad-compatibility.md#42-chief-architect-premier-and-interiors) | High for Chief users | Compete on accuracy, cabinets and fixtures, multi-tool output and estimating; ship a Chief-tuned DXF | REQ-CAD-09, REQ-MEAS-09, REQ-PLAN-02 |
| **magicplan's AI and ecosystem lead**: MCP + 7 skills, Xactimate ESX, Cotality FML, built-in 2020 Design Flex import, 36 integrations, laser meters, 42K ratings | [direct §1](./_raw/direct-competitors.md#1-magicplan), [2020 doc](./2020-design-integration.md) | High in restoration; medium elsewhere | Out-execute on CAD/BIM fidelity and accuracy for architects/designers; match MCP and laser meters; avoid head-on restoration fight until ESX is resolved | REQ-INT-03, REQ-MEAS-07, REQ-CAD-12 |
| **CompanyCam's ecosystem**: 94 integrations, Zapier, Chrome extension, OAuth API, MCP, LiDAR Mode, sales suite; could add floor plans | [direct §6](./_raw/direct-competitors.md#6-companycam) | High (distribution) | Integrate early as a partner; differentiate with plans, 3D and pinned photos | REQ-INT-10, REQ-DOC-02 |
| **Procore's Managed Marketplace and Helix agents**: certification and recertification, consumption-priced agentic APIs, Takeoff AI | [additional, Procore](./_raw/additional-competitors.md#procore); [vertical §2.1](./_raw/integrations-vertical.md#21-procore) | Medium | Budget certification; keep a Procore integration narrow (photos, drawings, observations) | REQ-INT-08, REQ-SEC-04 |
| **Matterport under CoStar**: distribution via Homes.com, free automated measurements, BIM add-ons, Forma/Procore connectors | [additional, Matterport](./_raw/additional-competitors.md#matterport-owned-by-costar-group-since-2025-02-28) | Medium (real estate, facilities) | Avoid tour-centric positioning; win on editable plans, CAD and estimating | REQ-PLAN-04, REQ-CAD-01 |
| **Twindo's human-QA native files**, including `.kit` and Flex v14, plus a Graphisoft partnership and instant "Draft" | [twindo-cad](./_raw/twindo-cad-compatibility.md) | Medium-high with architects and K&B | Instant neutral formats now, human tier later, faster SLA, no per-format multiplier | REQ-CAD-14, -15 |
| **First-party scanning by design-software vendors** (Cyncly Scan, Chief As-Built) | [2020 doc §5](./2020-design-integration.md#5-cyncly-developer-and-partner-channels) | Medium | Seek Cyncly partnership early; stay multi-tool | REQ-CAD-11 |
| **Low price anchors** from SimplyWise ($20–$30/mo), RoomScan ($10/mo), Roomio ($11/plan), CubiCasa (free US base plans) | [pricing](./competitor-pricing.md) | Medium | Free tier plus clear value tiers; avoid competing on per-plan price alone | REQ-BIZ-01, -03 |
| **Gatekeeper costs and approvals**: Verisk PRS (2-year minimum, SOC 2 Type II, insurance), ServiceTitan dues, SketchUp SDK by request, APS price increases, Intuit fees, Buildertrend with no public API | [integration-matrix](./integration-matrix.md#4-founder-decisions-and-costs) | Medium | Sequence by demand; founder decisions listed there | REQ-SEC-04, REQ-INT-11 |
| **Platform commoditization** (analyst inference): Apple RoomPlan makes basic floor plans cheap for everyone, so plain "scan to plan" stops being a differentiator | Most capture apps in this set rely on Apple LiDAR hardware; Biltum is RoomPlan-only | Medium-long term | Differentiate on measurement trust, CAD/BIM fidelity and workflow, not on capture alone | REQ-MEAS-09, REQ-SCAN-03 |
| **HOVER's insurance acceptance** and API on every plan | [additional, HOVER](./_raw/additional-competitors.md#hover) | Medium (exteriors, insurance) | Integrate (EagleView/Hover) rather than build exterior-from-photos early | REQ-INT-11 |

---

## 8. Implications for the roadmap (summary)

Milestone names follow [docs/development/roadmap.md](../development/roadmap.md).

- **M1–M2 (capture and trust):** semantic scan, measurement modes with provenance, physical accuracy lab from M1, post-scan measurement and corrections (REQ-SCAN-*, REQ-MEAS-*).
- **M3 (plans and open exports):** plan editor, takeoff-lite, DXF/PDF/SVG/CSV/XLSX/glTF/USDZ/OBJ, IFC4 spike, export validation lab (REQ-PLAN-*, REQ-CAD-01, -02, -06, -08, -13, REQ-EST-01).
- **M4 (cloud and platform):** web dashboard, public API, webhooks, Zapier ([integration-matrix §2](./integration-matrix.md#2-recommended-integration-roadmap)).
- **M5–M6 (site docs and estimating):** pinned photos, reports, price books, estimates, change orders, Stripe (REQ-DOC-*, REQ-EST-*).
- **M7 (professional CAD/BIM):** DWG, IFC hardening, SKP, 2020 Design path, Scan-to-CAD service, all founder-gated (REQ-CAD-03, -04, -05, -10, -11, -15).
- **M8 (natives):** QuickBooks, Google Drive, OneDrive/SharePoint, CompanyCam, JobTread, Procore, Jobber, remote MCP server. Given competitor MCP pressure, a read-only MCP preview could be pulled into M4 (founder decision).

---

## 9. Contradictions resolved in this synthesis

| Topic | Conflict | Resolution |
|---|---|---|
| Twindo scanning | `additional-competitors.md` marks Scanning "Unverified"; `direct-competitors.md` and `twindo-cad-compatibility.md` both verified the LiDAR capture app from the App Store listing | Scanning = **Yes** (two raw files verified it). Not an upgrade of an Unverified claim |
| magicplan export and BIM cells | `additional-competitors.md` row says CAD export and BIM "Unverified"; `direct-competitors.md` read magicplan's export-format and IFC help pages | Use the direct file: DXF, IFC, OBJ, USDZ, SVG, PDF, ESX; IFC = Yes |
| HOVER integration count | `additional-competitors.md`: Unverified; `integrations-vertical.md`: 42 listed on hover.to/integrations (verified) | 42 listed (from the vertical file) |
| HOVER export formats | `additional-competitors.md`: "full export formats" on Pro unspecified; `business-model.md` lists PDF/XLS/XML/JSON/ESX/SKP/DWG/DXF | Raw file wording kept; the longer list is noted as from `business-model.md` and not re-checked here |
| CompanyCam MCP | `integrations-horizontal.md` calls it secondary; `direct-competitors.md` verified the MCP endpoint on CompanyCam's developer portal | MCP = Yes (verified in the direct file) |
| CompanyCam legacy API sunset | Developer portal: supported until September 2027; legacy docs: "early 2027" | Both dates reported; plan for the earlier one |
| CompanyCam catalog size | `direct-competitors.md`: 94 integrations from sitemaps; `integrations-vertical.md`: about 22 on the static hub and 117 help articles | 94 named integrations (sitemap method); help articles include setup and API topics, so counts differ |
| Matterport tier prices | Raw file (PricingSaaS diff): Starter $12, Professional $58 → $90, Business $296; `business-model.md` (another tracker): Starter $14, Professional $69, Business $355 | Raw-file figures used; both are third-party and the official page did not render dollar amounts |
| QuickBooks and storage priority | `integrations-vertical.md` §5 (provisional): QBO P2, storage P1; `integrations-horizontal.md` (researched): QBO P0, Drive P0, OneDrive/SharePoint P0 | Use the horizontal file's researched priorities |
| Laser meters | `integrations-vertical.md`: P1, hardware SDKs; `hardware-compatibility.md`: no public SDKs, plan on partner approval; master scope makes laser meters P0 for measurement | Priority P0 (Leica, Bosch) per master scope; classification "Requires partner approval" |
