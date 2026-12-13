# Additional competitors: raw research notes

- **Research date:** 2026-12-12. Every source URL below was checked on 2026-12-12 ("verified 2026-12-12") unless a note says otherwise.
- **How this was gathered:** official sites, pricing pages, help centers, developer docs and App Store listings, plus G2, Capterra and third-party pricing trackers where noted. No sign-ups, trials, form submissions or downloads were made.
- **Conventions:**
  - "Unverified" means the claim couldn't be confirmed from a primary source during this session.
  - Accuracy claims are vendor claims unless the text says otherwise.
  - App Store ratings come from the US storefront and change over time.
- **Limits of this session:**
  - The shared web-search budget ran out partway through, so a few items stayed Unverified: some App Store ratings and Houzz Pro detail.
  - autodesk.com returned HTTP 403 to automated fetches, so Autodesk Forma (formerly ACC) per-seat prices come from third-party trackers and are flagged as such.

---

## Matterport (owned by CoStar Group since 2025-02-28)

**Status.** CoStar Group completed its acquisition of Matterport on **2025-02-28**, for about $1.9B in total consideration. Matterport now runs as a CoStar business.

**What it is.** A digital-twin platform built around 3D virtual tours ("Spaces"). Capture options:
- Matterport Pro3 / Pro2 LiDAR cameras
- 360 cameras (Insta360, Ricoh)
- iPhone/iPad

Spaces are processed in the cloud and shown in the Showcase web viewer.

**Target industries.** Residential and commercial real estate, AEC (as-builts), facilities/property management, insurance (claims sketches), travel/hospitality.

**Features**
- **Scanning:** Pro3 (LiDAR, ±20 mm at 10 m), Pro2, 360 cameras, and smartphone capture via the Matterport iOS app. The app supports Pro3/Pro2, Insta360 and Ricoh. Leica BLK360 G1 support was dropped in app v5.57+.
- **3D reconstruction:** Cloud-processed textured mesh "digital twin" with a dollhouse view. Point cloud export is E57 (paid add-on). Point-cloud import is Enterprise-only.
- **Measurement:** Point-to-point measurement in Showcase (Free and up).
- **Property Intelligence (AI):**
  - Automated room measurements and layouts, launched early 2024.
  - Auto room labels covering 20+ space types.
  - Editing walls/openings updates measurements live.
  - Property Report is shareable/exportable on Professional and up.
  - Matterport said the automated features carry no extra charge.
- **Other AI:** "Defurnish with AI" (Professional), auto-generated galleries and highlight reels.
- **Floor plans:** Schematic floor plans are a paid add-on (see Human-assisted services below).
- **CAD/BIM export:**
  - MatterPak (OBJ, XYZ point cloud, reflected ceiling images)
  - E57
  - DWG, RVT (BIM file add-on)
  - Xactimate-compatible sketches
- **BIM file add-on:**
  - LOD 200 Revit (.RVT) with generic families; Matterport says derived information "must be considered approximate".
  - Price is an estimate based on modeled sq ft and varies with complexity.
  - Delivery is marketed as "as few as two business days" for baseline LOD 200, with no SLA.
- **Estimating:** Integration with Cotality (formerly CoreLogic) Claims Estimate, where "Sketch for Cotality Claims Estimate" starts at $30. There's no native construction estimating.
- **Photo documentation:** Auto-generated photo gallery from scans, tags/labels, video clips. This isn't a field photo log.
- **Project management:** None native. Tags and notes only.
- **Collaboration:**
  - 2 users on Free, 10 users on Professional, custom on Enterprise.
  - Share links, embeds, MLS and Google Street View publishing.
  - Visitor analytics.
- **Integrations:**
  - Autodesk Forma and Procore connections (Enterprise).
  - Free Matterport plug-in for Revit (Autodesk App Store).
  - Cotality Claims.
  - The total count wasn't published (Unverified).
- **Public API/SDK:** developers.matterport.com:
  - Showcase SDK (control the 3D player, add content).
  - GraphQL Model API (query and manage models, assets, accounts, webhooks).
  - "Auth" (OAuth) for private models is limited to Enterprise and Strategic Partners.
  - The plans page lists "full APIs and SDKs" under Enterprise.
  - No published API pricing. Use falls under the Matterport SDK Agreement.

**Pricing (official plans page; dollar amounts didn't render in the fetch, so tier prices come from the PricingSaaS change log)**
- **Free:** 1 Active Space, 2 users. Since Oct 2026 it's shown only as a link, not a plan card (PricingSaaS).
- **Professional:**
  - 10–500 Active Spaces, 10 users, 100 GB storage, 2 archived reactivations/month.
  - Billed annually with a 12-month commitment.
  - Space-tier ladder (per month billed annually): 10 spaces $90 ($108 month-to-month; $1,080/yr), 20 $125, 30 $165, 50 $245, 75 $345, 100 $430, 150 $585. 200+ is contact sales.
- **Enterprise:** Custom pricing (contact sales). 5 TB storage, SSO/SAML, custom roles, audit logs, point-cloud import, full APIs/SDKs, Forma and Procore connectors.
- **Change on ~2026-10-11 (PricingSaaS):**
  - Starter ($12/mo annual, 5–20 spaces) and Business ($296/mo annual, 100–300 spaces) were removed.
  - Professional's entry price rose from $58/mo (20 spaces) to $90/mo (10 spaces).
- **Hardware:** Pro3 Plus Package is $1,995 plus a subscription. PricingSaaS reports it bundles Professional 50 at $245/mo for 24 months, with a $4,495 list price shown struck through.

**Human-assisted services (official plans page)**
- Schematic floor plans: $14.99 standard, $19.99 for 24-hour turnaround, $39.99 for 6-hour turnaround.
- MatterPak: $59 or $49. Two values are shown, apparently plan-dependent.
- BIM file: priced per sq ft estimate.
- Matterport also sells "Digital Twin services" (capture technicians). Pricing for those is Unverified.

**Accuracy claims**
- Pro3: "±20mm at 10 meters" (spec and blog). The blog also says dimensional accuracy is "typically within 1% to 2%".
- Matterport's own blog puts smartphone LiDAR at "±100–200mm".
- AEC Magazine repeats the Pro3 spec and puts Pro2 at ±44–58 mm at 4.5 m. That's secondary reporting of vendor data, not an independent test.

**App Store.** "Matterport" app: 4.7★ from 4.2K ratings (US). Complaints:
- One 2025 reviewer says their scan library was deleted after an acquisition and support couldn't recover it.
- UI changes added steps.
- Sign-in issues.
- Third-party summaries also cite upload failures and weak scans from non-LiDAR phones.

**Competitive advantages**
- Category-defining brand in real-estate tours.
- Largest library of spaces.
- Hardware ecosystem (Pro3).
- CoStar/Homes.com distribution.
- Mature SDK/API.
- One-click human add-ons: floor plans, BIM, E57.

**Weaknesses**
- Active-Space subscription model. October 2026 changes raised entry prices and removed the cheap tiers.
- Professional-grade CAD/BIM costs extra per model.
- LOD 200 BIM only.
- Little field/PM workflow.
- Smartphone capture is much less accurate than Pro3, by the vendor's own figures.
- Post-acquisition trust concerns (deleted-data review).

**Opportunities for Archisign**
- Undercut on per-model CAD/BIM (bundle DXF/IFC in-app instead of $49–$59 add-ons).
- Target Matterport Starter users displaced by the October 2026 repricing.
- Combine tour-style capture with estimating and field documentation, which Matterport doesn't do.

**Sources (verified 2026-12-12)**
- https://matterport.com/plans
- https://pricingsaas.com/companies/matterport/diffs/2026W42
- https://matterport.com/news/costar-group-completes-acquisition-of-matterport-ushering-in-a-new-era-of-3d
- https://www.sec.gov/Archives/edgar/data/1057352/000105735225000067/csgp-20250331.htm
- https://matterport.com/blog/lidar-accuracy
- https://matterport.com/getaxis/ (Pro3 spec, via search)
- https://aecmag.com/reality-capture-modelling/matterport-pro3-camera-places-greater-emphasis-on-aec/
- https://matterport.com/bim
- https://matterport.com/blog/matterport-2024-winter-release-automating-the-future
- https://developers.matterport.com/
- https://apps.apple.com/us/app/matterport/id701086043

---

## Polycam

**What it is.** A multi-mode 3D capture app for iOS, Android and the web.
- **Capture modes:** LiDAR Space/Floorplan mode, photogrammetry, Gaussian splats, 360, drone, and AI-generated captures.
- **Users:** Prosumer, AEC, real estate, VFX/gaming, and the Business/Enterprise tiers.

**Features**
- **Scanning:**
  - LiDAR Space Mode and Floorplan Mode. Floor plans need a LiDAR iPhone Pro or iPad Pro.
  - Non-LiDAR space captures, photogrammetry (up to 150 / 300 / 2,000 images depending on plan), Gaussian splats, drone/aerial.
- **Measurement:** Measurements on all paid plans. "Advanced measure tools" are on Business.
- **Floor plans:** 2D and 3D floor plans are a Business feature. Polycam describes a floor-plan pipeline that turns raw spatial data into plans. The extent of the editor is Unverified.
- **3D:** Mesh, point cloud, splats.
- **Exports:**
  - Free: glTF.
  - Basic: OBJ, FBX, DAE, USDZ, STL, PLY, LAS, PTS, XYZ, plus PDF/PNG/SVG/CSV and DXF CAD.
  - Business: adds point-cloud exports, geo-referenced LAS and TransformEngine.
  - The App Store listing also mentions .esx (Xactimate).
  - IFC/RVT: Unverified. Not listed.
- **AI:** AI-generated captures and AI-generated reports (Business).
- **Estimating/takeoffs:** None found.
- **Photo docs:** 360 tours, link sharing. Not a field photo log.
- **Collaboration:** Shared team library, org-wide access, centralized billing (Business). Role-based folders and custom branding (Enterprise).
- **Integrations:** Unverified. No integrations list found.
- **Public API:**
  - Content Management API (beta) at `https://poly.cam/api/v1`.
  - Auth is an API token with the `content_management` scope. Token management uses Firebase user auth.
  - Enterprise-only, enabled per developer through an account rep.
  - A "Reconstruction API" is listed on the site, but no public docs were found (Unverified).
  - No published API pricing.

**Pricing (official pricing page)**
- **Free ($0):**
  - Limited captures: 10 photogrammetry, 3 AI, 150 images per object.
  - glTF export only, public links only.
  - No floor plans or team features.
- **Basic:**
  - $150/yr ($12.50/mo billed yearly) or $30/mo billed monthly.
  - Unlimited space, object and splat captures.
  - Six or seven mesh formats (the page is inconsistent), private links.
  - 7-day trial on annual only.
- **Business:**
  - $300/user/yr, shown as discounted from $400 in a "winter sale".
  - Floor plans, advanced measure, walkthroughs, team library, point clouds, AI reports.
- **Enterprise:**
  - $1,200/user/yr, 3-user minimum.
  - Adds the API, admin controls, branding, role-based folders.
  - SSO, SOC 2 and regional storage are paid add-ons (contact sales).
- **App Store in-app purchases differ** (possibly legacy SKUs): Basic $29.99/mo, Basic yearly $149.99, Pro $26.99/mo, Pro yearly $199.99, Business yearly $549.99.

**Accuracy claims (help center)**
- "Standard accuracy of +/-½ inch on standard interior captures." Larger captures can drift more.
- A separate article says "up to 98%" under optimal conditions.
- Vendor claims only. No independent validation found.

**App Store.** 4.6★ from 44K ratings. Complaints:
- Paywalled dimensions and floor-plan detail.
- Price increases (export now "$150/year").
- Scans lost when the "scanning view turns blue".
- Billing disputes bounced between Polycam and Apple.

**Advantages**
- Broadest capture-mode coverage (LiDAR, photogrammetry, splats, drone).
- Huge consumer funnel.
- Cheap Basic tier.
- Many mesh/point-cloud formats.
- Web viewer.

**Weaknesses**
- Floor plans and advanced measure locked to Business ($300/user/yr).
- No estimating, takeoff or field-management workflow.
- API is Enterprise-only and in beta.
- Repeated pricing and paywall complaints.

**Opportunities for Archisign**
- Include floor plans and measurement in a lower tier.
- Add IFC/RVT (not offered by Polycam).
- Add estimating and photo-log workflows on top of capture.

**Sources (verified 2026-12-12)**
- https://poly.cam/pricing
- https://apps.apple.com/us/app/polycam-3d-scanner-lidar-360/id1532482376
- https://learn.poly.cam/hc/en-us/articles/50434745985556-How-Accurate-Are-Polycam-Scans
- https://learn.poly.cam/hc/en-us/articles/27488763119892
- https://learn.poly.cam/hc/en-us/articles/30299187161620-How-to-Create-Floorplan-Captures
- https://poly.cam/docs/api
- https://learn.poly.cam/hc/en-us/articles/49623303995284-Content-Management-API

---

## CubiCasa (owned by Clear Capital since 2021)

**Status.** Acquired by Clear Capital (Reno, NV) in 2021. Clear Capital also bought Restb.ai in May 2026, which is relevant for AI photo enrichment. No 2025–2026 ownership change was found.

**What it is.** A phone-scan-to-floor-plan service for real estate, appraisal (GLA), and insurance/MLS partners. The user walks the property with the phone camera ("no sketching, measuring on-site, or tapping on corners"). The scan is processed in the cloud into 2D/3D floor plans.

**Features**
- **Scanning:** Phone video scan. LiDAR is supported (CubiCasa 2.0 added LiDAR in 2021 per its PR). Works without LiDAR.
- **Floor plan tiers:**
  - LITE: 2D plan with room dimensions, PNG/JPG.
  - STANDARD: total area, branding, SVG, 24h.
  - PLUS: fixtures, CubiCasa Tour, Home report, Snapshots, 24h.
  - PLUS 3D: 3D plan with furniture and textures, 48h.
- **Add-ons:**
  - 6h express turnaround.
  - GLA report aligned to ANSI Z765 (Fannie Mae).
  - CAD files (.dwg, .dae, .obj, .fbx; PLUS only).
  - 3D video render (PLUS 3D).
- **AI:** AI photo editing (HDR blending) for real-estate photographers, with 300 free edits.
- **Measurement/editing:** Room dimensions and total area are computed by CubiCasa. A Quick Edit API exists. In-app manual editing depth is Unverified.
- **Estimating/takeoffs, PM, tasks:** None.
- **API/SDK:**
  - Integrate API (order management, status webhooks, custom styles, auto-delivery).
  - GoToScan (invite link, no account needed).
  - Conversion API, Exporter API, Quick Edit API.
  - iOS and Android scanning SDKs.
  - Docs at integrate.docs.cubi.casa and related subdomains.
  - API keys are found under Settings → Company → Developer (per Aryeo's integration guide).
  - "Fees may apply". Pricing via Sales.
- **Integrations:** Aryeo and many MLS partnerships (e.g. DoorifyMLS, Dec 2025). Clear Capital appraisal workflows. Total count Unverified.

**Pricing**
- The official pricing page lists tiers, but price fields were **blank or region-dependent** in the fetch. Review sites list "Contact sales" or "from $9.99".
- Official free offers: "First 2D floor plan is free!" and "Free listing floor plans!".
- App Store developer reply:
  - Base floor plans are free in the US. LITE gives unlimited free plans for properties up to 5k sq ft.
  - The fixed-furniture option "costs $15 per scan".
- Exact current USD per-scan prices for STANDARD/PLUS: **Unverified**.

**Human-assisted.** Turnarounds of 24h, 48h and 6h express imply back-office processing. CubiCasa's published materials reviewed here don't state how much is human vs automated, so it's marked Unverified. Every plan goes through CubiCasa processing; there's no "self-draft" option.

**Accuracy claims**
- A CubiCasa-affiliated MLS page (abor.com) says average dimensional accuracy "tested to be 95-97%", from internal 2021 studies.
- Clear Capital says GLA accuracy was reviewed by Fannie Mae and Freddie Mac in 2021 for appraisal-modernization use. That's vendor-sourced. No independent public test was found.

**App Store.** 4.0★ from 211 ratings. Complaints: inaccurate plans (missing island, phantom door, missing wall), and dislike of pricing changes.

**Advantages**
- Works on any phone.
- Free base plans in the US (MLS-subsidised distribution).
- GSE/appraisal (GLA ANSI Z765) positioning.
- Strong partner API and SDK for white-label scanning.

**Weaknesses**
- Not instant (hours of turnaround).
- Limited editing.
- No construction, estimating or AEC workflows.
- CAD only at PLUS tier.
- Accuracy complaints.

**Opportunities for Archisign**
- Instant on-device floor plans with editable geometry.
- ANSI Z765 GLA calculation as a feature.
- A white-label scanning SDK/API for partners, matching CubiCasa's partner model.

**Sources (verified 2026-12-12)**
- https://www.cubi.casa/pricing/
- https://www.cubi.casa/developers/
- https://apps.apple.com/us/app/cubicasa-2d-3d-floor-plans/id1439879192
- https://abor.com/cubicasa
- https://clearcapital.com/how-to-calculate-gross-living-area-digitally
- https://inman.com/2021/09/28/clear-capital-acquires-floor-plan-app-cubicasa
- https://www.mannpublications.com/mannreport/2026/05/12/clear-capital-acquires-restb-ai/
- https://support.aryeo.com/en/articles/9369985-integrate-with-cubicasa
- https://www.capterra.com/p/193054/CubiCasa/pricing/
- https://www.prnewswire.com/news-releases/cubicasa-introduces-cubicasa-2-0-with-total-square-footage-lidar-and-speech-recognition-support-301216919.html

---

## RoomScan Pro (Locometric)

**What it is.** A UK developer's LiDAR floor-plan app ("RoomScan Pro LiDAR floor plans") for iPhone Pro and iPad Pro, plus RoomScan Classic (non-LiDAR, tap-the-walls). The Locometric site also lists "Room Surveys" and "API & Custom Business Apps" (no details published).

**Features**
- LiDAR scanning, including "Brick Mode" (described as fast and accurate).
- 2D floor plans and 3D models, multi-room joining.
- **Exports:** PNG, PDF, DXF, IFC, FML, Xactimate ESX, Sweet Home 3D, OBJ, PLY, XYZ, RapidSketch, Metropix, among others.
- **Estimating:** None native. It exports to insurance estimators (Xactimate, Symbility).
- **API:** A page title exists. Specifics are Unverified.

**Pricing (US App Store in-app purchases)**
- LiDAR subscription $9.99 (two monthly SKUs) or annual $119.99.
- The Locometric site says "no usage fees" (no per-plan charges).
- A third-party review says the subscription must stay active to keep exporting PDF/DXF/IFC.

**Accuracy.** No developer numeric claim. A third-party review (illustrarch) estimates about 1 inch (1–3 cm) in normal rooms. Not independently validated.

**App Store.** 4.3★ from about 2.2K ratings. Latest version 11.18. Complaints:
- Crashes in multi-room scans.
- Dropped openings.
- Distorted room joins.
- Window-height errors after Symbility import (fix promised).

**Advantages:** Cheapest pro LiDAR plan app, IFC export, wide insurance export list.

**Weaknesses:** Small team, stability issues, no cloud collaboration or estimating found.

**Opportunity for Archisign:** Match the export breadth (ESX, IFC, DXF) at a similar price point, with better multi-room stability and editing.

**Sources (verified 2026-12-12)**
- https://apps.apple.com/us/app/-/id1504050801
- https://www.locometric.com/
- https://illustrarch.com/articles/design-softwares/110334-roomscan-pro-review.html

---

## SiteScape (FARO, now part of AMETEK)

**Status, verified**
- FARO acquired SiteScape on **2022-12-01**.
- AMETEK completed its acquisition of FARO on **2025-07-21** (about $920M). FARO now sits in AMETEK's Ultra Precision Technologies division.
- The SiteScape iOS app is still listed under FARO Technologies Inc.
- App v1.8.4 notes say **SiteScape.ai cloud services have retired** and cloud features moved to **FARO Sphere XG**. The app itself (on-device capture and export) is still live. No full app discontinuation was found.

**Features**
- iPhone/iPad Pro LiDAR point-cloud capture.
- Multi-scan.
- E57/PLY export, with RCP export reported for Pro by a third party.
- Export intended for Revit, AutoCAD, ArchiCAD, SketchUp, Navisworks and Revizto.
- Web sharing via secure link, now through Sphere XG.
- No floor-plan editor, estimating or PM.

**Pricing**
- App is free.
- SiteScape Pro $49.99/mo or $499.00/yr (App Store). The HoloBuilder help center and older listings cite $449.99/yr.
- Pro enables scans up to 5,000 ft² and batch export.
- Sphere XG has a third-party-reported starting price of $99/mo (Unverified).

**Accuracy.** App Store: "3D scans accurate to the inch", at building scale up to 5,000 ft² with Pro. Vendor claim, not independently validated.

**App Store.** 4.7★ from 951 ratings. Last update Aug (v1.8.4). Recent review flow is thin. Older complaints: point density at range, sensitivity to movement speed.

**Weaknesses and opportunity**
- The product is now a feeder into FARO's enterprise Sphere XG, and its cloud has been retired. Indie AEC users who relied on SiteScape.ai sharing are a displaced segment.
- Archisign could offer E57/RCP-class point-cloud export plus floor plans and sharing in one app.

**Sources (verified 2026-12-12)**
- https://apps.apple.com/app/id1524700432
- https://www.faro.com/en/News-Library/2025/AMETEK-Completes-Acquisition-of-FARO-Technologies
- https://www.sec.gov/Archives/edgar/data/1037868/000103786825000053/exhibit991faroclosing72125.htm
- https://www.gim-international.com/content/news/faro-acquires-lidar-software-innovator-sitescape
- https://help.holobuilder.com/en/articles/8178757-free-sitescape-accounts-sitescape-pro

---

## RENDR (HomeQuote Inc.)

**What it is.** A LiDAR scan-to-floor-plan sales and measurement platform for remodelers and kitchen/bath and cabinet dealers. It has iPhone, iPad and web apps, plus remote homeowner scanning.

**Features**
- LiDAR scanning (requires iPhone Pro/Pro Max 12+ or iPad Pro 11" 2nd gen+, iOS 16+).
- Interactive floor plans.
- Editing of walls, doors and windows via "Flex Core", which is single-version and overwrites the original.
- Photos, field notes and markups.
- Scaled PDF and CAD exports.
- Offline capture with later sync.
- **Integrations:**
  - CAD: Cabinet Vision, Chief Architect, 2020 Design Flex, ProKitchen.
  - Estimating: Buildxact, JobTread.
- **API:** "API access" is available to larger organizations through sales. No public docs found.

**Pricing (official)**
- RENDR Pro: $149/mo, with "Save 20%" on annual (annual total not shown). 14-day free trial.
- "Flex" plan-production add-on price: Unverified.
- Custom/volume/API/SSO: contact sales.

**Accuracy.** No vendor tolerance. One App Store reviewer said it was "off by half an inch" at most (anecdote).

**App Store.** 4.5★ from 48 ratings. Complaint: missed demos and slow support (2024).

**Opportunity for Archisign:** RENDR shows that remodelers pay about $149/mo for scan-to-design-tool export. Archisign can compete with broader export and native estimating at a lower price.

**Sources (verified 2026-12-12)**
- https://rendr.com/pricing
- https://apps.apple.com/us/app/rendr-floor-plans-in-seconds/id1668173852

---

## HOVER

**What it is.** Photo-based exterior 3D measurement (roof, siding, windows, gutters) from a few smartphone photos, plus interior scans (LiDAR or "Universal" non-LiDAR). It also does design visualization, estimates and proposals.
- **Users:** Roofing, siding and window contractors, home improvement, and insurance carriers/adjusters.

**Features**
- **Scanning:**
  - Exterior: photo capture, processed in the cloud.
  - Interior LiDAR: iPhone 12 Pro+ / iPad Pro 2020+, returned in about 1 minute.
  - Interior Universal: any iOS/Android device, returned in about 3 hours or less.
- **Outputs:**
  - Measurements of roof, siding, walls, windows and doors.
  - Interior measurements including cabinets, walls, windows, doors and openings.
  - 3D model, floor plans, Blueprint Exterior/Roof products.
  - Exports: PDF and ESX (Xactimate) on Starter, "full export formats" on Pro.
- **Estimating:**
  - Estimates with logo, estimate comparison, labor and fees, templates, production-ready estimates.
  - Pricing integrations, direct material ordering.
  - Hover Design (visualization).
  - Pro and above.
- **Photo docs:** Photo markups. Interior "Hover Inspections" (help center).
- **Collaboration:** "Invite to scan" (homeowner self-capture), virtual walkthrough. Up to 10 branches and SSO on Business.
- **Integrations:** CRM, pricing and ordering integrations on Pro+. Count Unverified.
- **Public API:**
  - developers.hover.to, OAuth 2.0 Authorization Code grant.
  - Client ID/Secret created by a Team Admin under Settings → Developer. Postman collection provided.
  - API access is listed as included on all plans (Starter through Enterprise). No separate API fee published.

**Pricing (official; plan fees are annual-only)**
- **Starter:** Pay per project, first 3 projects free, 12h turnaround, PDF/ESX export, API included.
- **Pro:** $999/yr. $20 off each project, 4h turnaround, estimates, integrations. $1,000 in credits per $10,000 spent.
- **Business:** $2,999/yr. Flat per-project rates, 10 branches, SSO.
- **Enterprise:** Custom (contact sales). 2h turnaround, Hover Design Embed.

Per-project prices (Starter / Pro / Business flat):

| Project type | Starter | Pro | Business (flat) |
|---|---|---|---|
| Exterior | $59–$139 | $39–$119 | $79 |
| Roof | $29–$69 | $9–$49 | $39 |
| Interior floor plan (<200, 201–600, >600 ft²) | $29 / $59 / $89 | $9 / $39 / $69 | $49 |
| Blueprint Exterior | $99–$299 | $79–$279 | $189 |
| Blueprint Roof | $49–$149 | $29–$129 | $99 |

Expedited delivery costs $39 (Starter) or $19 (Pro/Business).

**Human-assisted.** Exterior and Universal interior processing takes hours (12h/4h/2h by plan). HOVER doesn't state how much is human QA vs automated, so it's Unverified.

**Accuracy claims**
- App Store: "Gold standard 3D measurements validated by industry experts", with reports accepted by "leading insurance carriers".
- Interiors marketing (via search): carriers report measurements "within 2-5%" of traditional methods. An April 2025 press release cites a carrier study without methodology.
- Not independently validated.

**App Store.** 4.4★ from 3.1K ratings (v5.43.0). Complaints: regressions and bugs (2024), can't handle outbuildings, report access problems, extensive tracking-data privacy label. Capterra: 4.8/5 (59 reviews).

**Advantages**
- Exterior measurement from photos (no roof climb).
- Insurance acceptance.
- Estimate → proposal → material ordering.
- Homeowner self-capture.
- API on every plan.

**Weaknesses**
- Per-project fees add up.
- Interior is secondary.
- Not instant for exterior.
- Weak for AEC design/CAD/BIM.

**Opportunities for Archisign**
- Instant interior LiDAR measurements with no per-project fee.
- Pair them with estimating.
- Exterior-from-photos is a gap Archisign shouldn't chase early, but should integrate with or export to.

**Sources (verified 2026-12-12)**
- https://hover.to/pricing
- https://apps.apple.com/us/app/hover-measure-design-quote/id942568673
- https://help.hover.to/en/articles/9268585-how-to-scan-an-interior-space-lidar
- https://help.hover.to/en/articles/8195180-interior-capture-faqs
- https://hover.to/interiors/
- https://www.businesswire.com/news/home/20250402052052/en
- https://developers.hover.to/docs/oauth-20-authentication
- https://developers.hover.to/reference/get-authorization-code
- https://capterra.com/p/239375/HOVER/reviews/

---

## OpenSpace

**What it is.** 360° reality-capture platform for construction progress documentation. Walk the site with a 360 camera on a hardhat, and AI pins images to the plans. It also covers:
- Smartphone photos (AI time-stamping and pinning)
- LiDAR 3D scans on iPhone/iPad
- Drone (OpenSpace Air: orthomosaics, meshes, point clouds)
- Laser-scan import for BIM coordination
- **Users:** GCs, owners, specialty trades.

**Features**
- **Scanning:** 360 walk (views ready in about 15 min), phone LiDAR 3D scan, drone, point-cloud import.
- **Measurement:** "two-inch accuracy measurements" from LiDAR scans.
- **BIM:** BIM coordination and comparison. BIM+ add-on (multi-model, Saved Views).
- **AI:**
  - Auto-location of 360 frames and photos.
  - Track (visual progress tracking add-on).
  - "OpenSpace Agents" and AI Agents & APIs (promoted, details Unverified).
- **Field Notes & Issue Tracking:** Issues, RFIs and punch items with visual context.
- **Services:** "Walk & Pilot" (OpenSpace staff do 360 walks or drone flights). Price Unverified.
- **Integrations (10 on the integrations page):** Procore (bi-directional, SSO), Autodesk (Forma Build/Docs, 3-legged OAuth), Revizto, Oracle P6, Asta Powerproject, Microsoft Project, Excel, ALPHAZ, FieldAI, Teleworker AI.
- **Public API:**
  - Included with Enterprise only.
  - Third-party guide (Datagrid): the Usage API is a separate purchase with a profile-generated API key, and no public OAuth developer flow is documented.
  - No public developer portal found (Unverified).

**Pricing (official)**
- Based on **annual construction volume (ACV)** and tier. Not per user or per project.
- **Core:** Any device, unlimited capture, issues/RFIs/punch context, BIM comparison, guided onboarding.
- **Enterprise:** Adds SSO, API access, standardization, enterprise services.
- **Track:** Add-on.
- No published prices and no free tier (pilot available).

**Accuracy.** "two-inch accuracy" for LiDAR 3D scans (vendor, conditions not stated). Not independently validated.

**App Store.** Rating Unverified (not retrieved in this session).

**Advantages:** Fastest 360 site documentation, strong Procore/Autodesk embedding, drone plus 360 plus LiDAR in one record.

**Weaknesses:** ACV pricing excludes small firms, no floor-plan/CAD authoring, LiDAR accuracy only about 2".

**Opportunity for Archisign:** A self-serve, per-seat priced "OpenSpace-lite" for small GCs, remodelers and facility managers, combining photo pinning on plans with LiDAR measurement.

**Sources (verified 2026-12-12)**
- https://www.openspace.ai/pricing/
- https://www.openspace.ai/platform/capture/
- https://www.openspace.ai/integrations/
- https://datagrid.com/integrations/openspace
- https://aecmag.com/technology/openspace-3d-scans-to-use-iphone-ipad-lidar-sensors
- https://construction.autodesk.com/integrations/openspace/

---

## Cupix

**What it is.** 360-video-based "CupixWorks" digital-twin platform for construction, industrial plants and infrastructure. The CupixHomes consumer product is being deprecated.

**Features**
- **CupixWorks 4.0** (production) and **5.0** (private beta):
  - Consumer 360 camera walk → measurable 3D map via the "CupixOmniSLAM" engine.
  - Georeferenced captures.
  - Combine drone and laser scans.
- **AI:**
  - Capture Intelligence (walk summaries, safety flags).
  - Semantic segmentation.
  - Custom Object Locator (few-shot counting).
  - PhotoNote analysis (e.g. corrosion).
  - "Compass" natural-language query.
  - **Cupix MCP** for external AI agents.
- **SiteInsights:** AI progress tracking against BIM and schedules. Requires BIM. PDF reports, 4D/Gantt, forecasting.
- **CupixField:** Mobile AR overlay of BIM and past captures.
- **Integrations:**
  - Autodesk (ACC/Forma model import, issues), Procore, Revizto, Oracle Primavera Cloud / P6, MS Project.
  - CSV import from IBM Maximo, IFS, SAP.
- **Public API:** None documented. Cupix MCP is the agent interface.

**Pricing.** Quote-based, by plan and captured area (official page and Capterra). No free tier confirmed. Third-party estimates are unreliable.

**Accuracy.** No numeric claim found.

**Opportunity for Archisign:** Cupix shows that MCP and agent access is becoming table stakes in reality capture. Archisign's API should plan for an MCP surface.

**Sources (verified 2026-12-12)**
- https://www.cupix.com/pricing
- https://www.cupix.com/cupixworks-v5
- https://www.cupix.com/product/smart-progress-tracking
- https://www.capterra.co.uk/software/172374/cupix
- https://www.autodesk.com/integrations/partner/cupix (via search)
- https://homes.cupix.com/homes/pricing.html

---

## ArcSite

**What it is.** Mobile-first CAD drawing, takeoff and estimating/proposal tool (iPad-centric) for field sales.
- **Users:** Contractors such as fencing, flooring, HVAC, decks/patio, solar, remodelers.

**Features**
- **Drawing:** Mobile CAD with shape libraries, layers/versioning, markups, satellite map access.
- **Scanning:** "AR Room Scanner" for LiDAR Apple devices (Draw Pro and up) → scaled floor plan.
- **Measurement:** Bosch, Leica and Moasure laser/measuring-device integrations.
- **Export:** PNG, PDF, DXF, DWG (Draw Pro and up).
- **Takeoff tier:** Automated material takeoffs, product library, price book, bundles, forms, reports/dashboards, topographic heatmaps.
- **Estimates tier:**
  - Estimates/proposals, branded templates, digital approvals.
  - Payments, invoicing, change orders, client financing.
  - Advanced integrations and API.
- **Compliance:** SOC 2 Type II, ISO 27001, GDPR.
- **Integrations (19 listed):** Bosch, Housecall Pro, improveit 360, Jobber, JobNimbus, Leica, Moasure, mySalesman, Open API, QuickBooks, Salesforce, ServiceTitan, Smart Level, SolutionView, Sunlight Financial, True, Wisetack, Zapier, Zoho CRM.
- **Public API:**
  - dev.arcsite.com, REST at `https://api.arcsite.com/v1`.
  - Bearer tokens generated in the admin console.
  - Third-party guide reports a 5,000 requests/hour company limit.
  - API is on the Estimates tier and up.

**Pricing (official; monthly billing vs. annual billing per month)**
- Draw Basic: $14.99/mo or about $10/mo annual
- Draw Pro: $34.99/mo or $30/mo annual
- Takeoff: $119.99/mo or $99/mo annual
- Estimates: $159.99/mo or $129/mo annual
- Enterprise: custom
- 14-day full-feature trial. No ongoing free tier.
- Promo: annual Estimates-tier licenses signed Dec 7, 2026 – Jan 29, 2027 include an iPad.
- The page doesn't say whether prices are per user. Draw Pro includes a "Shared Team Account".

**Accuracy.** No claim found.

**App Store.** 4.7★ from 9.4K ratings. Complaints:
- Price (even the lowest tier).
- No access to anything after the trial or subscription ends.
- Clunky multi-floor layering.
- Harder for complex spaces.

**Advantages:** Field-sales loop from drawing through takeoff, proposal, signature and payment. Strong trade CRM integrations. Public API.

**Weaknesses:** Scanning is basic. No 3D model, BIM/IFC or photo-log depth. Paywall lock-out angers lapsed users.

**Opportunities for Archisign**
- LiDAR-first capture plus ArcSite-style takeoff and proposals.
- A "read-only forever" free tier for lapsed users.
- Integrate with the same trade CRMs (Jobber, ServiceTitan, Housecall Pro).

**Sources (verified 2026-12-12)**
- https://www.arcsite.com/pricing
- https://www.arcsite.com/integrations
- https://dev.arcsite.com/
- https://dev.arcsite.com/authentication/
- https://nango.dev/docs/api-integrations/arcsite/connect
- https://apps.apple.com/app/id986274256

---

## Fieldwire (by Hilti)

**Status.** The pricing page is branded "Fieldwire by Hilti". The Hilti acquisition (widely reported in 2021) wasn't re-verified from a primary source this session.

**What it is.** Plan-centric field management for jobsites: drawings, tasks/punch, forms, RFIs. Strong with specialty contractors and small/mid GCs.

**Features**
- **Basic:** Plan viewing, tasks, specs, files, photos, checklists.
- **Pro:**
  - Reports and exports, sheet compare, project templates.
  - Custom task statuses, photo metadata stamps.
  - Submittal extractor (AI-assisted per name; Unverified).
- **Business:** Custom forms, app integrations, BIM viewer, custom task fields, 360° photos.
- **Business Plus:** RFIs, submittals, change orders, budget.
- **Scanning/LiDAR:** None found.
- **CAD/BIM:** BIM viewer only. No authoring/export.
- **Public API:**
  - developers.fieldwire.com.
  - A long-lived API key (refresh token) is exchanged at `https://client-api.super.fieldwire.com/api_keys/jwt` for a short-lived JWT bearer token.
  - API access must be enabled. The pricing page ties API access to custom contracts of $5,000+.

**Pricing (official; per user per month, billed annually)**
- **Basic (free):** 5 users, 3 projects, 100 sheets.
- **Pro:** $39.
- **Business:** $64.
- **Business Plus:** $89.
- **Custom contracts:** Contact sales. Unlimited-user options, SSO, API.
- Monthly-billing prices weren't shown.

**App Store.** Rating Unverified (fetch blocked this session).

**Advantages:** Generous free tier, transparent per-seat pricing, strong offline plan/task workflow (offline Unverified this session), Hilti distribution.

**Weaknesses:** No reality capture or measurement. API gated behind custom contracts.

**Opportunities for Archisign**
- Become the capture and measurement layer that pushes plans, photos and punch items into Fieldwire.
- Build a Fieldwire integration once API access is negotiated.

**Sources (verified 2026-12-12)**
- https://www.fieldwire.com/pricing/
- https://developers.fieldwire.com/
- https://developers.fieldwire.com/docs/authentication.md

---

## Houzz Pro

**What it is.** All-in-one business software for remodelers and interior designers. Covers CRM/leads, estimates/proposals, 3D floor planner, takeoffs, project management and client dashboard, and it's tied to the Houzz marketplace.

**Features (official pricing page; comparison checkmarks didn't render, so several items are Unverified)**
- 3D floor planner with monthly "conversions" caps: Pro 5, Teams 20, Enterprise unlimited (fair use).
- "Mobile Room Scan" listed under Houzz AI. LiDAR use isn't stated (Unverified).
- Estimates and CRM on all plans.
- Takeoffs on Teams and Enterprise.
- Enterprise QuickBooks Online support.
- Project management and client dashboard: Unverified.

**Pricing**
- Prices aren't shown on the page (demo or contact sales).
- Pro: 1 user. Teams: 5 users plus $50/user/mo extra. Enterprise: unlimited users, contact sales.
- 30-day free trial. A "free Basic plan" is also mentioned.

**Public API:** None found (Unverified).

**App Store:** Not retrieved (Unverified).

**Opportunity for Archisign:** Houzz Pro bundles design, estimating and CRM for residential pros, but its scanning is thin. Archisign could export scans into Houzz-style planners or compete on scan-to-estimate.

**Sources (verified 2026-12-12)**
- https://www.houzz.com/houzz-pro/pricing

---

## Procore

**What it is.** The leading construction management platform for GCs, owners and specialty contractors. Covers project management, quality and safety, financials, drawings, photos, takeoff/estimating, workforce, and Procore Helix AI.

**Features**
- **Field (mobile app):**
  - Photo capture with GPS/date/direction stamps.
  - Photos → punch items/RFIs, 360° room views.
  - Drawings with offline access and markups.
  - Punch lists, RFIs, daily logs, time entry.
  - Inspections, materials inventory.
  - 3D model streaming with live RFI/submittal/inspection status.
- **Takeoff and estimating:**
  - Procore Takeoff with AI symbol recognition. Vendor claims it counts fixtures, doors and outlets across hundreds of sheets, and "up to 50%" less takeoff time.
  - Takeoff quantities push to the estimating catalog and budget.
- **AI (Procore Helix):**
  - Agent Builder (open beta from Groundbreak, Oct 2025).
  - RFI Creation Agent.
  - Procore Assist photo analysis (progress summaries, safety insights).
  - Agentic APIs built on Datagrid infrastructure. Announced 2026-03-02, targeting late-March GA, monetized by consumption (prices unpublished).
- **Reality capture/LiDAR:** Not native. Comes through partners (OpenSpace, Matterport, Cupix, etc.).
- **Integrations:**
  - Procore says its APIs have powered "over 500 integrations".
  - The marketplace is moving to a curated **Managed Marketplace**. New partners are reviewed immediately; existing partners must recertify in FY26.
- **Public API:**
  - developers.procore.com, OAuth 2.0.
  - Authorization Code grant (user-context; code expires in 10 min) and Client Credentials (Developer Managed Service Accounts).
  - Token endpoint `login.procore.com/oauth/token`.
  - Sandbox at sandbox.procore.com.
  - No published fee for the standard REST API. Agentic APIs are consumption-priced.

**Pricing (official)**
- Upfront **annual fee per product based on Annual Construction Volume (ACV)**. Unlimited users, storage and 24/7 support included.
- Field Productivity is priced per FTE.
- No list prices. No free trial or tier.
- Reviewers report renewal increases of 2–10%+ per year (Reddit, TrustRadius; anecdotal).

**Accuracy:** N/A.

**App Store.** 4.6★ from about 47K ratings (v2026.1202). Complaints:
- Drawings-navigation redesign.
- iPad app feels like a scaled-up iPhone app.
- Offline re-downloads.
- Submittal revision confusion.
- Capterra: 4.3–4.5. Main complaint is cost for small firms.

**Advantages:** Platform breadth, unlimited users, huge ecosystem, owner and GC mandate power.

**Weaknesses:** Expensive and opaque ACV pricing, a weak small-contractor fit, no native LiDAR/floor-plan capture.

**Opportunities for Archisign**
- **Be a Procore Marketplace capture partner:**
  - Push LiDAR measurements, floor plans and photos into Procore Photos, Drawings and Observations.
  - Budget for Managed Marketplace certification.
- Target sub-$10M-volume firms that Procore prices out.

**Sources (verified 2026-12-12)**
- https://www.procore.com/pricing
- https://apps.apple.com/app/id374930542
- https://www.procore.com/fr/blog/building-the-foundation-for-ai-in-construction-the-next-era-of-the-procore
- https://www.procore.com/press/procore-advances-the-future-of-construction-with-new-ai-innovations
- https://www.procore.com/fc/takeoff
- https://www.procore.com/helix-intelligence
- https://developers.procore.com/reference/rest/authentication?version=latest
- https://developers.procore.com/documentation/content/quick-start-guide
- https://developers.procore.com/documentation/content/developer-managed-service-accounts
- https://www.capterra.com/p/56250/Procore/pricing/
- https://www.trustradius.com/reviews/procore-2024-03-21-02-43-37

---

## Autodesk Construction Cloud → renamed "Autodesk Forma" (2026-03-24)

**Status (verified).** On **2026-03-24** Autodesk rebranded ACC into the **Autodesk Forma** industry cloud.

| Old name | New name |
|---|---|
| Autodesk Build | Forma Build |
| Autodesk Docs | Forma Data Management |
| BIM Collaborate Pro | Forma Design Collaboration |
| Autodesk Takeoff | Forma Takeoff |
| Autodesk Estimate | Forma Estimate |
| Original Autodesk Forma | Forma Site Design |
| ACC [x] API | Forma [x] API |

Autodesk says URLs, logins, APIs and integrations are unchanged.

**What it is.** Autodesk's construction platform: document management, Build (field and project management), Takeoff, Estimate (ProEst), BuildingConnected/TradeTapp (bidding), Design Collaboration and Model Coordination, Assemble, Tandem (digital twins), Pype AutoSpecs/Closeout.

**Bundles (official pricing page)**
- **Forma for Model Management:** Model Coordination, Design Collaboration, Data Management, Insight, Assemble, Tandem for AEC, Navisworks Manage, ReCap Pro.
- **Forma for Preconstruction:** Data Management, ProEst, BuildingConnected Pro, Bid Board Pro, TradeTapp, Forma Takeoff, Forma Estimate.
- **Forma for Construction Operations:** Data Management, Forma Build, Pype AutoSpecs/Closeout.
- All bundles are quote-based. 30-day money-back guarantee instead of a trial.

**Per-seat pricing (third-party trackers; autodesk.com returned 403 to automated fetch, so treat as Unverified)**
- Forma Build Essentials: about $800/user/yr ($100/user/mo monthly).
- Forma Build: about $1,400/user/yr ($175/user/mo monthly).
- Older listings show Autodesk Build at $1,625/yr.
- Unlimited-user option: contact sales.

**Features relevant to Archisign**
- Issues, RFIs, photos, sheets, forms/checklists, schedules, cost.
- 2D takeoff (Forma Takeoff).
- BIM coordination.
- ReCap Pro (point clouds, in the Model Management bundle).
- Native Revit/IFC ecosystem.
- No native phone-LiDAR floor-plan capture found. Relies on partners (OpenSpace, Cupix, Matterport).

**Public API.** Autodesk Platform Services (APS):
- OAuth 2.0 (2-legged and 3-legged; partners such as OpenSpace use 3-legged).
- ACC/Forma APIs are unchanged by the rename.
- APS pricing page redirected to autodesk.com (403), so API pricing is Unverified this session.

**App Store:** Not retrieved (Unverified).

**Opportunities for Archisign**
- Export IFC/RVT-compatible geometry and push to Forma Data Management through APS.
- Target small AEC firms priced out of about $800–$1,400/seat/yr.

**Sources (verified 2026-12-12)**
- https://construction.autodesk.com/pricing/
- https://aps.autodesk.com/blog/get-know-new-autodesk-forma-industry-cloud
- https://architosh.com/2026/03/autodesk-construction-cloud-acc-is-now-autodesk-forma/
- https://esub.com/blog/autodesk-construction-cloud-pricing (third-party)
- https://helonic.com/blog/autodesk-construction-cloud-pricing (third-party)
- https://www.capterra.com/p/255145/Autodesk-Build/pricing/
- https://construction.autodesk.com/integrations/openspace/

---

## Other relevant competitors discovered

### magicplan (Technologies magicplan Inc.)

- **What it is:** Camera/LiDAR floor plans plus photos, notes, forms/checklists, 360 panoramas, reports, price lists and estimates. Direct Xactimate and CoreLogic (Cotality) integrations.
- **Users:** Restoration and insurance, remodelers.
- **Recent update:** Multiple project assignees, user roles, activity feed.
- **Pricing (US App Store in-app purchases):**
  - Sketch $12.99/mo or $129.99/yr
  - Report $39.99/mo or $399.99/yr
  - Estimate $89.99/mo or $899.99/yr
- **Web pricing page:** Prices didn't load. Page says plans are per project with unlimited users, start at 10 new projects/month with rollover, extra projects cost $40 each, and the API is included.
- **Rating:** 4.7★ from about 42K ratings.
- **Complaints (mostly 2022):** Learning curve, objects only visible in 2D, wall-thickness limits.
- **Sources (verified 2026-12-12):** https://apps.apple.com/us/app/magicplan/id427424432 ; https://www.magicplan.app/pricing

### DocuSketch

- **What it is:** 360-camera capture for restoration and insurance. Sketches delivered as "Enhanced ESX or FML with photo documentation", each "validated by a real person". Optional estimates written by in-house certified estimators.
- **Pricing (official, monthly):**
  - Standard 5/10/20 packs: $379 / $575 / $975 (2-business-day sketches).
  - Express packs: $429 / $649 / $1,095 (overnight).
  - Extra sketch credits (up to 2,500 ft²): $42–$55.
  - Additional office: $129.
- **Estimating service:** $500/mo for $50K estimate volume up to $1,950 for $300K+, plus 0.8–1.0% overage.
- **Accuracy claim:** "99% accuracy" (vendor, unvalidated).
- **No free tier.**
- **Source (verified 2026-12-12):** https://www.docusketch.com/pricing

### iGUIDE (Planitar)

- **What it is:** Proprietary camera (PLANIX R1, $2,599 USD) plus per-property processing.
- **Processing prices (CAD, from the CAD price table):**
  - Standard from $48 (up to 1,500 ft², then $0.032/ft²).
  - Premium from $66.
  - Advanced Drawing Package $210 ($0.14/ft²).
- **Add-ons:**
  - CAD floor plan (DWG; includes LiDAR point cloud in DXF): $0.028/ft².
  - Elevations / reflected ceiling plan: $0.042/ft².
  - 3D model: $0.11/ft².
  - Xactimate ESX from $42.
  - Express Sketch $39.99.
- **Turnaround:** 24h processing. Not guaranteed over 10,000 ft².
- **Other:** Capture Plans from $425 CAD/mo (24 months). No numeric accuracy claim or API found on the pricing page.
- **Source (verified 2026-12-12):** https://goiguide.com/pricing

### Twindo by Occipital (formerly Canvas)

- **Status:** canvas.io now redirects to twindo.com. The page says "Twindo™ (formerly Canvas)", sold by Occipital Inc.
- **What it is:** Human-reviewed scan-to-CAD/BIM service.
- **Plans:** Starter $0/mo (≤2 projects/mo), Essentials $29/mo (≤5), Scale $100/mo billed annually.
- **Per-ft² residential rates:**

| Deliverable | Starter / Essentials |
|---|---|
| 2D floor plan | $0.18 / $0.14 |
| 3D CAD/BIM | $0.26 / $0.22 |
| Point cloud → BIM (Revit/Archicad) | $0.40 / $0.36 |

- **Commercial rates:** About $0.28–$0.55/ft².
- **Order minimums and rush:** $20 (3D) or $10 (2D). Rush adds 20%.
- **Price change:** Prices change 2027-01-01.
- **Outputs:** AutoCAD, PDF, Revit, SketchUp, Chief Architect, Vectorworks, Archicad, 2020.
- **Accuracy claim:** "Up to 99% accuracy, reviewed by a human operations team" (vendor).
- **Source (verified 2026-12-12):** https://www.twindo.com/pricing

### Bluebeam (Nemetschek)

- **What it is:** PDF markup and 2D takeoff standard in AEC.
- **Pricing (official, per user/yr):**
  - Basics $260
  - Core $330 (advanced measurements, compare, Studio hosting)
  - Complete $440 (Quantity Link to Excel, Dynamic Fill)
  - Max $590 introductory (AI drawing review, "AI integration via MCP", Revit-connected Studio)
- **Platforms:** Windows desktop plus web and mobile. No reality capture.
- **Relevance:** Benchmark for takeoff pricing, and a likely export target (PDF with scale).
- **Source (verified 2026-12-12):** https://www.bluebeam.com/pricing/

---

## Pricing summary

All prices USD unless noted.

| Product | Free tier | Entry paid | Mid / pro | Top / enterprise | Billing / model | Notes |
|---|---|---|---|---|---|---|
| Matterport | 1 Active Space, 2 users (now link-only) | Professional 10 spaces $90/mo (annual), $108 month-to-month | 20–150 spaces $125–$585/mo | Enterprise: contact sales | Annual, 12-month commit; per Active Space | Tiers per PricingSaaS (Oct 2026). Floor plans $14.99–$39.99, MatterPak $49–$59, BIM priced by sq ft |
| Polycam | Yes (10 photogrammetry, 3 AI captures, glTF only) | Basic $150/yr or $30/mo | Business $300/user/yr (sale; list $400) | Enterprise $1,200/user/yr, 3-user min | Annual or monthly | Floor plans only on Business+. API Enterprise-only |
| CubiCasa | First 2D plan free; US base plans free (App Store reply) | Unverified (page prices blank) | PLUS / PLUS 3D: Unverified | Contact sales | Per scan | Fixed furniture $15/scan (App Store reply) |
| RoomScan Pro | Trial | $9.99/mo | $119.99/yr | — | Subscription, "no usage fees" | App Store in-app purchases |
| SiteScape | Free app (exports, limited) | Pro $49.99/mo | Pro $499/yr | FARO Sphere XG (Unverified $99/mo) | Subscription | Cloud retired → Sphere XG |
| RENDR | 14-day trial | Pro $149/mo (20% off annual) | Flex add-on: Unverified | Contact sales | Monthly or annual | — |
| HOVER | First 3 projects free | Starter pay-per-project ($9–$299/project) | Pro $999/yr plus discounted per-project fees | Business $2,999/yr; Enterprise custom | Annual plus per project | Interior $9–$89/project |
| OpenSpace | Pilot only | Core: contact sales | — | Enterprise: contact sales | Annual by ACV | Track add-on |
| Cupix | Unverified | Contact sales | — | — | By plan and captured area | — |
| ArcSite | 14-day trial | Draw Basic $14.99/mo (~$10 annual) | Draw Pro $34.99 ($30); Takeoff $119.99 ($99) | Estimates $159.99 ($129); Enterprise custom | Monthly or annual | Per-user basis not stated |
| Fieldwire | Basic: 5 users, 3 projects, 100 sheets | Pro $39/user/mo | Business $64 | Business Plus $89; custom (API ≥ $5K contract) | Annual per user | — |
| Houzz Pro | 30-day trial; "free Basic plan" | Pro (1 user): price not shown | Teams (5 users) + $50/extra user/mo | Enterprise: contact sales | Monthly/annual (Unverified) | — |
| Procore | None | Contact sales | — | — | Annual by ACV per product, unlimited users | Renewal increases reported |
| Autodesk Forma (ACC) | None (30-day money-back) | Build Essentials ~$800/user/yr (third-party) | Forma Build ~$1,400/user/yr (third-party) | Bundles: contact sales | Annual or monthly | Renamed 2026-03-24 |
| magicplan | 2 free projects | Sketch $12.99/mo or $129.99/yr | Report $39.99/mo or $399.99/yr | Estimate $89.99/mo or $899.99/yr | App Store in-app purchases; web is per project | $40 per extra project (web) |
| DocuSketch | None | Standard 5-pack $379/mo | 10-pack $575 / 20-pack $975 | Express up to $1,095/mo; Enterprise custom | Monthly packs | Estimating service $500–$1,950/mo |
| iGUIDE | — | Camera $2,599 USD + Standard from $48 CAD/property | Premium from $66 CAD | Capture Plans from $425 CAD/mo | Hardware plus per property | — |
| Twindo (Canvas) | Starter $0/mo (pay per ft²) | Essentials $29/mo | Scale $100/mo (annual) | — | Subscription plus per ft² | 2D $0.14–$0.18/ft²; BIM $0.22–$0.40/ft² (residential) |
| Bluebeam | Trial | Basics $260/user/yr | Core $330 / Complete $440 | Max $590 | Annual per user | — |

---

## Feature rows

The cells are judgments based on the sources above. "Unverified" means the feature couldn't be confirmed during this session; it doesn't mean the feature is absent. The CAD export formats column is Yes/No only here; the formats themselves are listed in each section above.

| Competitor | Scanning | Live AR measure | Quick measure | Post-scan measure | Floor plan editor | 3D model | CAD export formats | BIM/IFC | Estimating | Takeoffs | Photo docs | Tasks/checklists | Reports | Collaboration | Integrations count | Public API | Human-assisted CAD | Web app | Offline |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Matterport | Yes | Unverified | Unverified | Yes | Partial | Yes | Yes | Partial | Partial | No | Partial | Unverified | Yes | Yes | Unverified | Yes | Yes | Yes | Unverified |
| Polycam | Yes | Unverified | Unverified | Yes | Partial | Yes | Yes | Unverified | No | No | Partial | No | Partial | Yes | Unverified | Partial | Unverified | Yes | Unverified |
| CubiCasa | Yes | No | No | Partial | Partial | Partial | Yes | Unverified | No | No | Partial | No | Yes | Partial | Unverified | Yes | Unverified | Yes | Unverified |
| RoomScan Pro | Yes | Unverified | Unverified | Yes | Yes | Partial | Yes | Yes | No | No | Unverified | No | Partial | Unverified | Unverified | Unverified | No | Unverified | Unverified |
| SiteScape | Yes | No | Unverified | Unverified | No | Yes | Partial | Partial | No | No | No | No | No | Partial | Unverified | No | No | Partial | Unverified |
| RENDR | Yes | Unverified | Unverified | Yes | Yes | Unverified | Yes | Unverified | No | No | Yes | Unverified | Partial | Yes | Unverified | Partial | Unverified | Yes | Yes |
| HOVER | Yes | No | No | Yes | Unverified | Yes | Partial | No | Yes | Partial | Yes | Unverified | Yes | Yes | Unverified | Yes | Unverified | Yes | Unverified |
| OpenSpace | Yes | No | Unverified | Yes | No | Yes | No | Partial | No | No | Yes | Yes | Unverified | Yes | Yes | Partial | No | Yes | Unverified |
| Cupix | Yes | Partial | Unverified | Yes | No | Yes | Unverified | Partial | No | No | Yes | Unverified | Yes | Yes | Unverified | No | No | Yes | Unverified |
| ArcSite | Partial | Unverified | Yes | Partial | Yes | No | Yes | No | Yes | Yes | Yes | Partial | Yes | Yes | Yes | Yes | No | Unverified | Unverified |
| Fieldwire | No | No | No | No | No | No | No | Partial | No | No | Yes | Yes | Yes | Yes | Unverified | Partial | No | Yes | Unverified |
| Houzz Pro | Partial | Unverified | Unverified | Unverified | Yes | Yes | Unverified | Unverified | Yes | Partial | Unverified | Unverified | Unverified | Yes | Unverified | Unverified | No | Yes | Unverified |
| Procore | No | No | No | No | No | Partial | No | Partial | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Yes | No | Yes | Partial |
| Autodesk Forma (ACC) | No | No | No | No | No | Partial | Unverified | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Unverified | Yes | No | Yes | Unverified |
| magicplan | Yes | Unverified | Unverified | Yes | Yes | Partial | Unverified | Unverified | Yes | Partial | Yes | Yes | Yes | Yes | Partial | Yes | No | Unverified | Unverified |
| DocuSketch | Yes | No | No | Unverified | No | Partial | Partial | No | Partial | No | Yes | Unverified | Unverified | Unverified | Partial | Unverified | Yes | Unverified | Unverified |
| iGUIDE | Yes | No | No | Yes | No | Partial | Yes | Unverified | No | No | Partial | No | Partial | Partial | Unverified | Unverified | Yes | Yes | Partial |
| Twindo (Canvas) | Unverified | No | No | Unverified | No | Yes | Yes | Yes | No | No | No | No | Partial | Unverified | Unverified | Unverified | Yes | Unverified | Unverified |
| Bluebeam | No | No | Partial | No | No | Partial | Unverified | Unverified | Partial | Yes | Partial | Partial | Yes | Yes | Unverified | Unverified | No | Yes | Unverified |

**Notes on selected cells**

Matterport:
- **Human-assisted CAD = Yes:** paid schematic floor plans and BIM files.
- **BIM/IFC = Partial:** RVT LOD 200 only; IFC not confirmed.

Polycam:
- **Public API = Partial:** Enterprise-only, beta.

CubiCasa:
- **Human-assisted CAD = Unverified:** turnaround-based processing; human share not stated.

SiteScape:
- **CAD export = Partial:** point-cloud formats only (E57/PLY, RCP reported).
- **BIM/IFC = Partial:** point cloud intended for Revit.

RoomScan Pro:
- **BIM/IFC = Yes:** IFC export per the App Store listing.

HOVER:
- **CAD export = Partial:** ESX/PDF on Starter; "full export formats" on Pro are unspecified.

OpenSpace:
- **Integrations count = Yes:** 10 listed.
- **Public API = Partial:** Enterprise-only, limited public docs.

ArcSite:
- **Integrations count = Yes:** 19 listed.
- **Scanning = Partial:** AR Room Scanner only.

Fieldwire:
- **Public API = Partial:** custom contracts of $5K+ only.

Procore:
- **Integrations count = Yes:** 500+ per Procore.
- **Offline = Partial:** drawings offline; reviewers report re-download issues.
- **3D model = Partial:** model viewer only.

Twindo:
- It's a conversion service; its scanning app status after the rebrand is Unverified.

---

## Published accuracy claims

| Product | Claim | Conditions | Source | Independently validated? |
|---|---|---|---|---|
| Matterport Pro3 | "±20mm at 10 meters"; dimensional accuracy "typically within 1% to 2%" | Raw depth at 10 m range; error grows beyond 10 m; best measured within about 10 m | https://matterport.com/blog/lidar-accuracy ; https://matterport.com/getaxis/ (verified 2026-12-12) | No. AEC Magazine repeats vendor spec only |
| Matterport (on smartphone LiDAR generally) | "±100–200mm" | Within a few meters; slow steady movement | https://matterport.com/blog/lidar-accuracy (verified 2026-12-12) | No (vendor comparison) |
| Matterport Pro2 | ±44–58 mm at 4.5 m | As reported by AEC Magazine | https://aecmag.com/reality-capture-modelling/matterport-pro3-camera-places-greater-emphasis-on-aec/ (verified 2026-12-12) | No (secondary report of vendor data) |
| Polycam | "+/-½ inch on standard interior captures" | Single rooms and smaller spaces; larger captures may drift | https://learn.poly.cam/hc/en-us/articles/50434745985556-How-Accurate-Are-Polycam-Scans (verified 2026-12-12) | No |
| Polycam | "up to 98%" | "Optimal conditions" | https://learn.poly.cam/hc/en-us/articles/27488763119892 (verified 2026-12-12) | No |
| CubiCasa | Average dimensional accuracy "tested to be 95-97%" | Internal 2021 studies; depends on scanning style, lighting, occlusion | https://abor.com/cubicasa ; https://clearcapital.com/how-to-calculate-gross-living-area-digitally (verified 2026-12-12) | Partial. Vendor says the GSEs (Fannie Mae, Freddie Mac) reviewed it in 2021; no public independent report |
| SiteScape | "3D scans accurate to the inch" | Building scale up to 5,000 ft² with Pro; LiDAR iPhone/iPad Pro | https://apps.apple.com/app/id1524700432 (verified 2026-12-12) | No |
| HOVER | Carriers report measurements "within 2-5%" of traditional methods; "Gold standard 3D measurements validated by industry experts" | Interior measurements vs. adjusters; carrier study, no methodology published | https://hover.to/interiors/ ; https://www.businesswire.com/news/home/20250402052052/en ; https://apps.apple.com/us/app/hover-measure-design-quote/id942568673 (verified 2026-12-12) | No (carrier study not public) |
| OpenSpace | "two-inch accuracy" | LiDAR-enabled iPhone/iPad 3D Scan | https://www.openspace.ai/platform/capture/ (verified 2026-12-12) | No |
| RoomScan Pro | About 1 inch (1–3 cm) in normal rooms | Third-party reviewer estimate; developer gives no number | https://illustrarch.com/articles/design-softwares/110334-roomscan-pro-review.html (verified 2026-12-12) | No (single reviewer) |
| DocuSketch | "99% accuracy" | 360° visual records; conditions not stated | https://www.docusketch.com/pricing (verified 2026-12-12) | No |
| Twindo (formerly Canvas) | "Up to 99% accuracy, reviewed by a human operations team" | Scan-to-CAD deliverables | https://www.twindo.com/pricing (verified 2026-12-12) | No |
| Procore Takeoff | Takeoff time cut "by up to 50%" (productivity, not dimensional) | Automated symbol recognition | https://www.procore.com/fc/takeoff (verified 2026-12-12) | No |
| RENDR | No vendor figure; one user reports "off by half an inch" at most | Anecdotal App Store review | https://apps.apple.com/us/app/rendr-floor-plans-in-seconds/id1668173852 (verified 2026-12-12) | No |
| Cupix, iGUIDE, magicplan, ArcSite | No numeric accuracy claim found | — | Product and pricing pages above (verified 2026-12-12) | n/a |

**Takeaway for Archisign.**
- No phone-LiDAR competitor publishes an independently validated accuracy study. Claims range from "±½ inch" (Polycam) to "two-inch" (OpenSpace) to percentage-of-length figures.
- A published, third-party-validated accuracy benchmark is open positioning territory. For example: an independent surveyor comparing against a total station or terrestrial laser scan, across N rooms, using iPhone/iPad Pro models.
