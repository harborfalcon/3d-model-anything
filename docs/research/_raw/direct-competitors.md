# Direct competitors: raw research notes

Research date: 2026-12-12. Every source below was read on 2026-12-12 ("verified 2026-12-12") unless marked otherwise. Prices are USD unless stated. All text is summarized; short quotes are marked.

Evidence labels used throughout:
- **Vendor claim**: stated by the company on its own site, help center, or App Store listing.
- **Independent**: third-party test, review site, or user review.
- **Unverified**: could not be confirmed from a reachable public source on 2026-12-12.

Research limits on this pass:
- The web-search budget ran out partway through. Biltum's App Store presence, Reddit and Trustpilot threads, and G2 or Capterra detail for Biltum, Roomio, and SimplyWise were not searched. Treat review coverage for those three as thin.
- magicplan's pricing page renders its prices client-side ("Loading available plans..."), so its per-project list prices could not be read directly.
- CompanyCam's integrations hub loads most entries through a "Load More" control that was not exercised. The catalog below was rebuilt from CompanyCam's public sitemaps and per-integration pages (see that section).

---

## 1. magicplan

### Overview and target industries
- Canadian company (Technologies magicplan Inc.). Its mobile app captures floor plans, photos, 360s, and job data, and the magicplan Cloud web app handles the office side.
- Current positioning is heavily **restoration**: water, fire, and mold mitigation, Xactimate-centric workflows, moisture mapping, and adjuster handoff. Flooring and damage assessment are also mentioned. The homepage cites 4.7 stars from 290K+ ratings across all stores.
- Platforms: iOS, iPadOS, visionOS (App Store), Android (Google Play link on homepage), and a web app (magicplan Cloud).

### Features
- Sketch and room capture, with conditions and damage documented during the walkthrough.
- Photos, videos, and 360 tours linked to the floor plan. Supports Insta360 and Ricoh 360 cameras.
- Forms, checklists, and SOPs. Moisture readings, moisture mapping, affected areas, and equipment placement.
- Reports that combine floor plans, photos, moisture logs, and scope.
- Recent App Store releases added project assignees, user roles, and an activity feed.

### Pricing and plans
- **Business (PRO) plans, per-project model** (vendor):
  - PRO FLEX: month-to-month.
  - PRO 12 and PRO 24: committed terms.
  - Minimum of 10 new projects per month. Unused projects roll over.
  - Unlimited users. Every plan has the same features ("All features included, no add-ons").
  - Overage is $40 per extra project.
  - Early termination of PRO 12 or PRO 24 costs 50% of the remaining contracted balance. All payments are non-refundable.
  - Cancellation notice: 7 days (FLEX), 30 days (PRO 12), 60 days (PRO 24).
- **Per-project list prices by term: Unverified.** The pricing page did not render prices. A search-index summary attributed $40 (FLEX), $30 (12-month), and $25 (24-month) per project to a third-party site, but this was not confirmed on a vendor page. Only the $40 overage is confirmed by the vendor.
- **Individual in-app subscriptions** (App Store, US):
  - Sketch Plan: $12.99/mo or $129.99/yr
  - Report Plan: $39.99/mo or $399.99/yr
  - Estimate Plan: $89.99/mo or $899.99/yr
- **Free tier:** 2 free projects with full features. No time limit is stated.
  - Independent: a 2022 App Store review complained that deleting projects still used up the free project slots.
- Gating: IFC export and API access need a Report or PRO subscription. The MCP/AI connector is included with PRO.

### Scanning technology
- LiDAR room scan (needs an iOS Pro device) and AR camera capture on non-LiDAR devices.
- Bluetooth laser measures: Leica DISTO, Bosch, DeWalt, Stanley, Stabila, and MILESEEY.
- 360 cameras: Insta360 and Ricoh.

### Measurement and accuracy
- **Vendor claim:** the LiDAR Auto-Scan blog post lists "High accuracy of measurements" with no figure attached. No percentage or tolerance claim was found.
- **Independent:** Mavric Research (blog post dated 2020-11-10) compared magicplan against a Leica disto baseline. It found:
  - LiDAR mode: about 50 mm average error in a small simple room and about 170 mm in complex rooms.
  - Corner Mode: about 100 mm.
  - It recommends pairing magicplan with a laser disto for accuracy.
  - This was a single trial per room on a 2020 app version, so it is old and small-sample.
- **Independent (G2):** reviewers note limits on adjusting measurements and drift when turning to measure a room.

### 3D reconstruction
- A 3D view of the project is available.
- 3D exports: IFC, OBJ, and USDZ. USDZ is the only format that carries objects from the 3D view.
- Independent (App Store review, 2022): objects appear only in 2D, not in 3D or elevation, and wall thickness can't be changed.

### Floor plan editing
- Full sketch editor in the app. Editing a sketch dimension updates the scope quantities.
- Independent complaints:
  - Clunky object placement.
  - Limited tile and object library, and no wall-thickness edits (2022).
  - Changing a dimension is awkward, and there's no way to override measurement constraints (G2).

### CAD/BIM exports
- PDF (report and sketch), SVG, JPG, PNG, DXF (dimensions not included), IFC, OBJ, USDZ.
- CSV and PDF statistics. Estimates as PDF and XLS.
- ESX for Xactimate.
- No DWG or RVT found.

### AI features
- **MCP server** with official ChatGPT and Claude plugins and seven "skills":
  - project summary
  - drying report
  - photo review
  - mitigation scope with Xactimate line items
  - adjuster handoff
  - workspace report
  - estimate status
- The MCP server can read project data and create or update scopes, contents inventory, and photos.
- Auth uses the workspace Customer ID plus API key. Included with PRO.
- No in-app AI features are described on the reviewed pages.

### Estimating and takeoffs
- Estimate module:
  - Custom price lists, set in the Cloud.
  - Line items applied to a project or room, with auto-calculated quantities.
  - Templates by job type.
  - Versions with Sent, Approved, and Rejected status.
  - Markups, discounts, and taxes.
  - E-signature approval and a customer view.
- Scope of Work (early access): pick line items on site, take quantities from the sketch, and export ESX to Xactimate.

### Photo documentation, project management, collaboration
- Photos, videos, 360s, notes, tags, and annotations tied to rooms and items. Field-to-office sharing.
- Assignees, user roles, and an activity feed.
- Unlimited users on PRO.

### Integrations
- The integrations page lists 36 named integrations plus an MCP entry. They span:
  - estimating: Xactimate, Cotality
  - measurement hardware: laser brands, MILESEEY
  - moisture meters: Tramex
  - 360 cameras: Insta360, Ricoh
  - CRM and project management: Salesforce, HubSpot, Jobber, Housecall Pro, JobNimbus, Pipedrive, Zoho CRM, ServiceM8, ServiceTrade, CompanyCam, Asana, Trello, Slack, and others
  - storage: Google Drive, OneDrive, Box, Dropbox
  - accounting: QuickBooks
  - Floorplanner, H2X, viaSocket
- The help center also covers Zapier, 2020 Design and Design Flex, CoConstruct, and PlanGrid.
- Many of the CRM and project-management entries are probably Zapier or viaSocket-powered. That is an analyst inference and is unverified.

### Public API
- **Yes.** REST API documented at apidocs.magicplan.app.
- Auth uses an API key plus Customer ID, generated under API & Integrations in the magicplan Cloud. The key can be rotated.
- Resources: projects and plans (CRUD), workspaces and teams, data exports, and a "Plan Exchange XML" format.
- A webhook exists for a project-updated event ("Custom Export Button").
- Needs a Report or PRO plan.
- Base URL, rate limits, and versioning are not shown on the overview page (Unverified).

### Human-assisted services
- None found. No drafting service is advertised.

### Reviews and ratings
- App Store (US): 4.7 from about 42K ratings. Version 2026.48.0. Size 371 MB. Needs iOS 16.4+.
- G2: 4.3 (12 reviews). Capterra: 4.5 (11 reviews). Both come from a search-index snapshot, not opened directly.
- Recurring complaints (independent):
  - steep learning curve and no tutorials
  - limited object and tile customization
  - 2D-only objects
  - measurement drift
  - awkward dimension edits
  - the restrictive free sampler
  - pricing in a separate spreadsheet (older G2 review)

### Infrastructure clues
- The marketing site is served by Framer (`server: Framer`, AWS us-east-1 region hint).
- The cloud.magicplan.app host returns `server: Apache`.
- Feature requests are tracked on Canny (magicplan.canny.io). The help center is at help.magicplan.app.

### Competitive advantages
- Long-established brand with a huge ratings base.
- Deep Xactimate and Cotality ties for insurance and restoration.
- Broad laser and 360 hardware support.
- Public API and MCP server, with an early move into AI agents.
- Unlimited seats on PRO.

### Weaknesses
- The per-project commitment model (10/month minimum, 50% early-exit fee) is heavy for small firms and occasional users.
- Prices aren't published transparently on the pricing page.
- No DWG or RVT export. DXF lacks dimensions.
- Independent accuracy evidence is weak and old. No published tolerance.
- Its focus has narrowed to restoration, so architects and designers are under-served.

### Opportunities for Archisign
- Target architects and designers with true CAD/BIM fidelity (DWG/RVT/IFC with dimensions and wall thickness) where magicplan is thin.
- Publish a measured-accuracy methodology with tolerances (magicplan publishes none).
- Offer seat- or usage-based pricing without 10-project minimums or termination penalties.
- Match the laser-meter Bluetooth integration and 360 support; both are table stakes for its users.
- Match the MCP/AI-agent integration, since magicplan already ships it.

### Sources (all verified 2026-12-12)
- https://apps.apple.com/us/app/magicplan/id427424432
- https://www.magicplan.app/ and https://www.magicplan.app/llms.txt
- https://www.magicplan.app/pricing and https://www.magicplan.app/pricing/business
- https://help.magicplan.app/payment-terms-magicplan-pro-plans
- https://help.magicplan.app/export-formats
- https://help.magicplan.app/ifc-and-bim
- https://help.magicplan.app/api-integrations
- https://help.magicplan.app/how-to-generate-an-api-key-in-the-magicplan-cloud
- https://apidocs.magicplan.app/
- https://www.magicplan.app/ai
- https://magicplan.app/integrations
- https://magicplan.app/product/scope
- https://magicplan.app/product/estimate
- https://magicplan.app/blog/lidar-auto-scan (seen via search index only)
- Independent: https://mavricresearch.com/2020/11/10/magicplan-now-with-added-lidar-🧂
- Independent: https://www.g2.com/products/magicplan/reviews and https://www.capterra.com/p/210335/magicplan/reviews/ (seen via search index only)
- Unreachable: https://www.magicplan.app/pricing/individual (HTTP 404)

---

## 2. Twindo (formerly Canvas, by Occipital)

CAD export formats are covered in depth by a separate agent. This section only lists the advertised CAD apps.

### Overview and target users
- Occipital Inc. (Colorado), the maker of the Structure Sensor and RedLaser, rebranded its Canvas product as Twindo.
- It describes itself as a "spatial intelligence platform" that turns LiDAR scans, 2D plans, and point clouds into editable as-built CAD and BIM.
- **Vendor claims:** 12,000+ professional users, 500,000+ scans, and 100M+ sq ft modeled.
- Targets architects, interior designers, GCs and remodelers, multifamily, multi-site retail, quick-service restaurants, hospitality, and fire safety.

### Features and service model
- **Scan to CAD:** capture on a LiDAR iPhone or iPad Pro (2020+), then receive CAD/BIM files, floor plans, and measurement reports.
- **Plan to CAD (beta):** 2D plan to 3D model.
- **Point Cloud to BIM (beta).**
- **Web Viewer:** a 3D viewer in the browser with measuring and annotation.
- **Invite to Capture:** secure links so clients or partners can scan a space remotely.
- **AutoLayout**, and a **Draft** option (instant simplified model).
- Exterior modeling for single-story and most two-story buildings.
- Photo, note, and document uploads tied to a space. Markup on viewer snapshots, photos, and PDFs. Multi-user collaborator invites.
- Users without LiDAR can view scans, add files, and place orders.
- **Hybrid service model:** AI-assisted processing, then expert human modelers who review and refine the output. The vendor's "AI With a Human Touch" blog post covers this.

### Pricing and plans (vendor; currency shown as "$", treated as USD; the page says pricing changes on 2027-01-01)
- **Memberships:**
  - Starter: $0/mo, up to 2 projects per month.
  - Essentials: $29/mo, up to 5 projects per month, discounted rates (up to $0.04/sq ft off), Invite to Capture, priority support.
  - Scale: $100/mo billed annually, 6+ projects, priority delivery, volume discounts, account manager, team accounts.
- **Per-sq-ft as-built rates.** The columns are unlabeled on the page and were read as Starter / Essentials:

| Deliverable | Residential | Commercial |
|---|---|---|
| Standard 3D CAD/BIM | $0.26 / $0.22 | $0.44 / $0.40 |
| Select 3D + Measurement Report | $0.29 / $0.25 | $0.44 / $0.43 |
| 2D floor plan | $0.18 / $0.14 | $0.32 / $0.28 |
| Point Cloud to BIM | $0.40 / $0.36 | $0.55 / $0.51 |
| Point Cloud to 2D (AutoCAD) | $0.30 / $0.26 | $0.44 / $0.40 |

- Order minimums are $20 for 3D or report orders and $10 for 2D.
- Rush delivery adds 20% and is "not guaranteed"; the fee is waived if the rush deadline is missed.
- Multiple formats are priced separately and added together.
- Billing is on the actual square footage delivered.
- The App Store lists in-app purchases at the same rates: Essentials $29, 2D from $0.18/sq ft, 3D from $0.26/sq ft.

### Turnaround (vendor help center)
- **Standard**, in business days (approx.):
  - up to 1,000 sq ft: 2
  - 1,001–2,000 sq ft: 3
  - 2,001–3,000 sq ft: 4
  - 3,001–4,000 sq ft: 5
  - 4,001–5,000 sq ft: 6
  - 5,001–8,000 sq ft: 7
  - above 8,000 sq ft: 7+
- **Rush:**
  - up to 1,000 sq ft: about 1 day
  - 1,001–2,000 sq ft: about 2 days
  - 2,001–4,000 sq ft: about 3 days
  - above 4,000 sq ft: not guaranteed
- Turnaround is **multiplied by the number of formats** ordered.
- Orders placed after 6 pm local time start at 8 am on the next business day.

### Scanning technology
- Apple LiDAR on iPhone or iPad Pro. Uploaded point clouds and 2D plans are also accepted.
- The App Store listing requires iOS 18.0+.

### Measurement and accuracy
- **Vendor claims:**
  - "Twindo models are up to 99% accurate" when proper scanning technique is used (homepage FAQ).
  - "Typically within 1–2%" of manually verified field measurements (llm-api page).
  - Users can submit field measurements to override scan data.
- **Independent validation:** none found (Unverified).

### 3D reconstruction and floor plans
- 3D as-built CAD/BIM models are produced by people with AI assistance.
- No self-serve floor plan editor was found. Users mark up and annotate; editing happens in the delivered CAD files.

### CAD/BIM apps advertised (summary level)
- Revit, AutoCAD, Archicad, SketchUp, Chief Architect, Vectorworks, and Design Live / 2020 Design, plus PDF.
- 2D plans come as an editable AutoCAD file plus PDF.
- Measurement reports give schedules of quantities: floors, walls, doors, windows, and countertops.
- Native file extensions and IFC support: see the separate CAD-formats research.

### AI features
- AI-assisted modeling with human QA. AutoLayout. Draft instant models.
- A public "LLM JSON API" page (/llm-api/) is company information written for LLMs. It is not a developer API.

### Estimating, takeoffs, project management
- No estimating. The measurement report gives quantity schedules, which act as a partial takeoff.
- Project management is limited to projects, collaborators, files, and markup.

### Integrations and public API
- The CAD/BIM app compatibility listed above. Twindo is listed as a Graphisoft partner solution (seen via search index).
- **API:** the llm-api page claims "Integrations (SDK + API)", but **no public API documentation was found** (Unverified).

### Reviews and ratings
- App Store (US): 4.8 from about 1.1K ratings. Version 4.22.1. Size 498 MB.
- All four visible reviews were positive. They praised time savings ("I easily save 6 hours on each project") and support. The CEO replies to reviews.
- A third-party aggregator (AppFollow, via search index) reports about 1,040 reviews averaging 4.8.
- No complaints were visible. Independent coverage is thin.

### Infrastructure clues
- twindo.com sits behind Cloudflare.
- The support center moved from support.twindo.com to twindo.com/article/....

### Competitive advantages
- Human-verified CAD/BIM deliverables in the native formats architects use.
- Transparent per-sq-ft pricing with a free tier.
- Point-cloud intake. Occipital's long history in 3D sensing (20+ patents claimed).

### Weaknesses
- Turnaround is measured in days and multiplies per format. Rush isn't guaranteed.
- Per-sq-ft costs grow on large commercial jobs; for example, 10,000 sq ft commercial 3D at $0.40–0.44/sq ft comes to $4,000–4,400.
- No live editing, estimating, or field-ops features.
- The accuracy claim is vague ("up to 99%"), with no independent validation.
- No public API docs.

### Opportunities for Archisign
- **Instant, self-serve CAD/BIM** (minutes, not days) with an optional human QA upsell at a lower per-sq-ft rate than Twindo.
- Offer DWG/IFC/RVT on-device or in the cloud without multiplying turnaround per format.
- Publish verified accuracy against laser and total-station baselines.
- Bundle estimating and documentation, which Twindo lacks.

### Sources (all verified 2026-12-12)
- https://www.twindo.com/
- https://www.twindo.com/pricing/
- https://www.twindo.com/llm-api/
- https://www.twindo.com/article/721-how-long-will-it-take-to-receive-my-order (redirected from support.twindo.com)
- https://apps.apple.com/us/app/twindo-formerly-canvas/id1169235377
- https://www.twindo.com/blog/ai-with-a-human-touch-why-twindo-doesnt-let-machines-do-it-all/ (seen via search index only)
- https://www.graphisoft.com/es-ad/partner-solutions/twindo/ (seen via search index only)
- Independent: https://apps.appfollow.io/ios/twindo-formerly-canvas/1169235377?country=us (seen via search index only)

---

## 3. Roomio

### Overview and target users
- Published by PHORIA Pty Ltd (Australia). It's a phone-scan floor plan service for **real-estate agents and photographers**, and also mentions valuations, appraisals, renovations, and commercial spaces.
- Scan in under 5 minutes; a human drafting team returns a marketing floor plan.

### Features
- One scan covers interior and exterior. Scanning works offline, with upload later.
- 2D or 3D floor plan templates, custom branded templates, and disclaimers.
- Site plans (when the exterior is scanned), fixtures, and total area calculations. Units in sq ft or m².
- A web portal for orders, amendments, and billing. Role-based team invites.
- A text-only floor plan editor for labels, dimension text, and disclaimers. No geometry editing was found.
- Free amendments, handled by the design team.
- Measurement standards: ANSI Z765 (US) and RICS Code of Measuring Practice (England), applied automatically from the property address (vendor claim).

### Pricing and plans (vendor)
- Pay per order, with no subscriptions or minimums. The first floor plan is free.

| Currency | 2D plan | 3D plan | Express (8 h) add-on |
|---|---|---|---|
| USD | $11 | $15 | +$4 |
| AUD | $15 | $20 | +$5 |
| CAD | $15 | $20 | +$5 |
| EUR | €9 | €13 | +€3 |
| GBP | £8 | £10 | +£3 |
| NZD | $18 | $25 | +$7 |

- Branding is included free.
- The App Store notes mention monthly billing for eligible accounts.

### Scanning technology
- Phone-only.
- Devices: iPhone 13 and later; iPhone 12 Pro and later Pro models; iPad Pro; Android phones with 8 GB+ RAM and Android 13+. No Android tablets.
- Works on non-LiDAR devices at lower precision.

### Measurement and accuracy
- **Vendor claim:** LiDAR iPhone Pro models deliver "within 1 to 2cm". Other devices are said to give slightly lower precision.
- **Independent validation:** none found.

### 3D, editing, CAD/BIM
- "3D floor plans" are marketing renders, not CAD models.
- Exports: PNG, JPG, SVG, and PDF. **No DWG, DXF, or IFC.**

### AI, estimating, photo documentation, project management
- No AI features advertised. No estimating, takeoffs, or photo documentation.
- Project management is limited to order tracking and scan history.

### Turnaround and human services
- Standard: 12–24 hours. Express: 8 hours for 2D (the App Store says about 10 hours).
- A human drafting team calculates square footage, and a design team handles amendments.

### Integrations and public API
- No named third-party integrations.
- **Public API: Yes**, documented at docs.roomio.io. Auth uses API keys. You can fetch scan and order data and download delivered files.
- Webhooks: order delivered, order updated, amendment completed.
- Access and pricing are by contact (vendor).

### Reviews and ratings
- App Store (AU store; the US listing returned HTTP 429): 4.5 from 55 ratings. Version 1.0.529. Needs iOS 18.0+. All four visible reviews were positive.
- G2: 4.8 (4 reviews). One reviewer noted iPhone-only use; Android has since been added (seen via search index).
- Capterra: 0 reviews.
- A We Get Around Network video review is by a declared Roomio marketing partner, so it is not independent.
- Review volume is too low to judge reliability.

### Infrastructure clues
- WordPress site (wp-content) behind Cloudflare, Freshdesk help desk, and docs on docs.roomio.io.

### Competitive advantages
- Very low price per plan, a 12–24 h human-drafted turnaround, and real-estate measurement standards.
- Android support. Multi-currency. An API with webhooks.

### Weaknesses
- Marketing output only: no CAD, BIM, or estimating.
- The editor changes text only.
- Small review base.

### Opportunities for Archisign
- Offer an instant automated 2D marketing plan, with ANSI Z765/RICS area calcs, as a low-cost tier that undercuts Roomio's wait.
- Upsell the same scan into CAD/BIM, a step Roomio cannot offer.
- Real-estate photographers are a distribution channel Archisign could court.

### Sources (all verified 2026-12-12)
- https://roomio.io/
- https://roomio.io/features/
- https://roomio.io/features/developers/
- https://roomio.io/features/floor-plan-editor/
- https://roomio.freshdesk.com/support/solutions/articles/51000502102-floor-plan-pricing
- https://apps.apple.com/au/app/id6752274376
- Unreachable: https://apps.apple.com/app/id6752274376 (US store, HTTP 429)
- Independent: https://www.g2.com/products/roomio-roomio/reviews (seen via search index only)
- Independent: https://www.capterra.com/p/10033408/Roomio/ (seen via search index only)
- Not independent (marketing partner): https://www.wegetaroundnetwork.com/topic/21485/roomio-app-review-quick-and-easy-floorplans-with-your-phone/ (seen via search index only)

---

## 4. Biltum

### Overview and target users
- A tool for **interior remodelers who run JobTread**: kitchen, bath, basement, and whole-home companies.
- It turns a site walkthrough (a "Job Scan") into a JobTread budget in the company's own format.
- Appears to be a very small or early-stage company: setup calls are booked on a personal cal.com link, and checkout is a Stripe Payment Link. This is an analyst inference.

### Features
- **Job Scan:** LiDAR measurements, photos, video, and narration in one walkthrough.
- **Customer conversations:** record the walkthrough or import transcripts from Plaud, Granola, Otter, or Pocket. Agreed items become cost groups with quantities.
- Budgets are written directly into JobTread (cost groups, line items, quantities, prices), drawing on past budgets, catalog, and pricing.
- 2D floor plans with an in-app editor and version history. A web viewer offers 2D and 3D cutaway views and a Measure tool; the web viewer is view-only.

### Pricing and plans (vendor)
- **Biltum Custom:** $98/month per company, setup included, month-to-month, 30-day money-back guarantee.
- Additional seats: $49/month.
- **Customers need their own Claude or ChatGPT subscription.**
- A free trial is included with setup. No free tier.

### Scanning technology
- Apple **RoomPlan** LiDAR on iPhone 12 Pro or newer Pro models, or iPad Pro 2020 or newer.

### Measurement and accuracy
- Biltum's own LiDAR field guide is the most candid published accuracy breakdown in this set. These are vendor figures, not independent tests:
  - careful wall scans: about ½–1 in
  - long walls (13 ft+): 1–2+ in
  - floor area: 1–3 sq ft per room
  - doors and windows: 1–2 in
  - ducted ceilings can read 1 ft or more low; vaulted ceilings can be off by 2 ft or more
- It advises hand-measuring cabinets, countertops, and openings. It notes that RoomPlan simplifies geometry into flat walls and boxes and stores one height per wall.
- For budgets the claim is only "Very accurate", based on past jobs.

### 3D, editing, CAD/BIM
- Exports: **DXF** 2D floor plans (optional CAD-to-Walls layers and angle correction) for Chief Architect, ProKitchen, CabBuilder, and 2020 Design. Also XML, PDF, SVG, and USDZ.
- No IFC, RVT, or DWG.

### AI features
- A custom **Claude plugin** built from the company's data, plus up to five custom Claude skills. ChatGPT is also supported.
- Drafts are compared against the company's published budgets so the system improves over time.

### Estimating and takeoffs
- The core value: budget and estimate generation with quantities from the scan, written into JobTread.
- Customer stories (vendor-published): a $65k budget in 20 minutes, and a 45-minute budget from a scan.

### Photo documentation, project management, collaboration
- Photos and video are captured inside the Job Scan. Project management stays in JobTread. Extra seats are available.

### Integrations and public API
- JobTread, Claude, ChatGPT, Plaud, Granola, Otter, and Pocket. DXF compatibility with Chief Architect, ProKitchen, CabBuilder, and 2020 Design.
- **Public API:** none mentioned (Unverified).

### Human-assisted services
- A 30-minute setup call, a custom plugin and skill build, and a 30-minute team training session. No human drafting.

### Reviews and ratings
- App Store listing, rating, and third-party reviews were **not found or not searched** (Unverified; search budget exhausted).
- Only the vendor-hosted customer stories are available.

### Infrastructure clues
- Static site on Cloudflare. Stripe Payment Links. cal.com booking.
- It relies on customers' own LLM subscriptions, so its inference cost is pushed to the customer.

### Competitive advantages
- Tight scan-to-budget loop inside JobTread, using the contractor's own historical pricing.
- Honest accuracy guidance. Cheap DXF for kitchen and bath CAD tools.

### Weaknesses
- Single-integration dependency (JobTread). Customers must also pay for an LLM.
- RoomPlan-only geometry limits. No BIM.
- Tiny company, unproven reviews.

### Opportunities for Archisign
- Generalize Biltum's "scan + conversation → priced estimate" loop across many estimating and PM systems (JobTread, Buildertrend, CompanyCam, QuickBooks).
- Include the AI natively, so customers don't need their own LLM subscription.
- Beat RoomPlan's limits (sloped ceilings, soffits) with mesh or point-cloud refinement.

### Sources (all verified 2026-12-12)
- https://biltum.com/
- https://www.biltum.com/info/lidar-field-guide
- https://biltum.com/stories
- https://biltum.com/floor-plan/demo
- https://buy.stripe.com/5kQ14f20W8Cc3jz04acs80c (linked from the homepage; not opened)

---

## 5. SimplyWise Cost Estimator

### Overview and target users
- SimplyWise, Inc. ("Construction Estimate Maker"). Aimed at residential repair, remodel, and service contractors, not commercial drawing-set bidding.
- Part of a SimplyWise app bundle: Receipts & Expenses, Mileage Tracker, Receptionist, and a website builder.

### Features
- AI estimates from a job-site photo, voice or text description, uploaded blueprint or plan, or LiDAR room scan.
- Materials, labor, and fee line items in about 6 seconds (vendor claim). Each line has a unit, quantity, and unit price.
- AI upsell suggestions and automatic markup and overhead.
- AI "before/after" renderings for clients.
- Client intake forms and questionnaires, signature collection, invoicing from approved estimates, work orders, project folders, and crew setup.

### Pricing and plans
- **Vendor:** $29.99/month or $239.99/year (about $20/month), with a 7-day free trial. No permanent free tier. All features on every plan. The vendor notes it runs pricing experiments.
- **App Store in-app purchases:** "Cost Estimator Pro" at $9.99, $19.99, $29.99, $49.99, $239.99, and $299.99, and "Cost Estimator Business" at $4.99 and $59.99. Billing periods aren't stated, so the tier meanings are Unverified.
- Seat or team pricing: Unverified.

### Scanning technology
- LiDAR room scan (Pro iPhone).
- Photos are used for AI scoping, **not measuring**. The vendor says the app does not measure from a photo.

### Measurement and accuracy
- No quantified accuracy claim. Pricing comes from national construction cost databases with regional adjustment, and material prices from the Home Depot closest to the account zip code (vendor).
- **Independent validation:** none found.

### 3D, editing, CAD/BIM
- LiDAR produces measurements and a 2D floor plan.
- Independent (App Store review): the 2D floor plan **cannot be edited** after creation and **cannot be attached** to the estimate.
- No CAD or BIM export. Estimates go out as PDFs.

### Estimating and takeoffs
- Core product: AI estimating.
- Blueprint upload is accepted as input, but takeoff output isn't described (Partial).
- **No change orders** (vendor-acknowledged).

### AI features
- AI estimate generation, AI upsell suggestions, and AI image rendering.

### Platforms
- iOS, iPadOS, Mac (M1+), visionOS, and Android. The web version is limited to creating and editing estimates.

### Integrations and public API
- No integrations named; QuickBooks is not mentioned.
- Public API: none found (Unverified).

### Reviews and ratings
- App Store (US): **4.8 from about 45K ratings**. Version 0.20.0. Age rating 18+. Size 133 MB.
  - Analyst note: the count is high for an app with a 2024-era ID and may reflect a rating history shared with SimplyWise's earlier app. Unverified.
- Independent complaints:
  - no change orders or estimate merging
  - no tax jurisdiction in estimates
  - no overhead-and-profit handling for subcontracted work
  - non-editable floor plan
  - one user couldn't find PDF export
- Praise: speed (a full quote in under 30 minutes), client forms, and responsive support.

### Infrastructure clues
- simplywise.com returns `x-powered-by: Express` (Node.js).

### Competitive advantages
- Very low price. Fast AI line-item estimates. Mass-market consumer-style funnel with a large ratings base. A bundled small-business toolkit.

### Weaknesses
- Shallow measurement (LiDAR only, no photo measuring). Floor plan not editable.
- Pricing data is generic (national database plus Home Depot).
- No CAD/BIM, no change orders, a limited web app, and no integrations or API.

### Opportunities for Archisign
- Tie AI estimating to **verified scan geometry**: quantities from an editable plan, not a guessed description.
- Add change orders, tax jurisdictions, and supplier or own-price lists.
- Price competitively for solo trades: SimplyWise anchors expectations at about $20–30/month.

### Sources (all verified 2026-12-12)
- https://apps.apple.com/us/app/simplywise-cost-estimator/id6670619664
- https://www.simplywise.com/blog/simplywise-construction-cost-estimator
- https://www.simplywise.com/blog/pricing/
- Independent: https://www.capterra.com/p/10038027/SimplyWise/ (seen via search index only; lists $9.99 flat rate per month, which conflicts with the vendor page)

---

## 6. CompanyCam

### Overview and target users
- CompanyCam, Inc. A photo-documentation platform for contractors.
- Trades featured: general contractors, HVAC, landscaping, restoration, roofing, and solar. Segments by company size from small (1–10) to enterprise (50+) and franchise.

### Features
- Core:
  - GPS- and time-stamped photos and video
  - galleries and timelines
  - annotations
  - in-app communication
  - tags and labels
  - project feed
  - documents
  - integrations
- Advanced:
  - checklists and templates
  - before/after photos
  - company dashboard
  - project collaborators and guest access
  - file upload
  - payments
  - reviews
  - **LiDAR Mode**
- Sales Suite: AI-drafted proposals, clock-in/out, invoicing, and a price book.
- Marketing Suite add-on: Google posts, social content, and review requests.

### Pricing and plans (vendor; USD)
- **Core:** $63/mo. 1 user included (2-user limit).
- **Crew:** $129/mo. 3 users included.
- **Scale:** $199/mo. 3 users included. LiDAR Mode, unlimited templates and reports, agreements, auto-translation, and sub access controls.
- **Enterprise:** custom, 50+ users. SSO, multi-location hub, white-glove implementation.
- Additional users are $29 each.
- Prices are labeled "Billed Annually", and a monthly/annual toggle advertises saving 20%. Exact monthly-billing prices are Unverified.
- App Store in-app purchase: "Scale (3 Users)" for $249.99, which is probably the monthly-billed rate (inference).
- Marketing Suite add-on: $99 / $79 (tiers unlabeled).
- AI credits are shown as 10 / 100 / Unlimited, and the FAQ says AI is in Crew and above. Core's AI access is unclear.
- Free trial on every paid plan. The LiDAR Mode page mentions a 14-day trial of Scale. No free tier.
- Independent (App Store review): complaints about price and the 3-seat minimum.

### Scanning technology and measurement
- **LiDAR Mode** (Scale plan) stores depth data with a photo, and users draw lines on the photo later to measure. It works on iPhone or iPad Pro; measurements can be viewed and added on iPhone, Android, and web. Recommended capture distance is 3–15 ft.
- **Vendor accuracy claim:** readings are estimates, "accurate enough for job planning, proposals, and field documentation." The vendor says they don't replace survey gear or laser meters for structural work.
- **No floor plans, room scans, or 3D models.** CompanyCam's own blog sends users to magicplan, Canvas/Twindo, and Polycam for those.

### CAD/BIM, estimating, takeoffs
- No CAD or BIM export.
- Proposals, price book, and invoicing count as partial estimating. No quantity takeoff.

### AI features
- Hands-free AI that creates reports, checklists, captions, and updates from photos and voice. An AI beta program is advertised.
- AI-drafted proposals.
- An MCP server for Claude, ChatGPT, Gemini, Cursor, and others.

### Photo documentation, project management, collaboration
- This is the market leader's core strength: projects, tasks and checklists, reports, a live map, multi-job management, subcontractor and guest access, and customer galleries.
- Offline capture with sync (Core plan).

### Integrations
- **95 named entries** in the integrations directory, rebuilt from sitemaps, or 94 excluding Zapier: 94 hub anchors (4 use a different slug than their dedicated page), plus 1 page-only entry (Map Ranking).
- **Zapier** for thousands more, and a **Chrome extension** to add photos to any website.
- Full catalog below.

### Public API
- **Yes.**
  - New Public API: `https://api.companycam.com/public_api/v1`.
  - Auth: OAuth 2.0 authorization-code grant with granular scopes, plus Personal Access Tokens.
  - Docs: OpenAPI spec, webhooks, custom fields, rate limits, mobile deep links, and a changelog.
  - An MCP server at `https://api.companycam.com/public_api/mcp`.
  - A partner program publishes integrations to all customers.
- The legacy v2 API is documented on readme.io. The developer portal says v2 stays supported until September 2027; the legacy docs say "early 2027". The legacy page gates API access to "Pro, Premium, and Elite" plans, which are old plan names. Current plan gating is Unverified.
- Docs: https://developers.companycam.com/ (OpenAPI at /openapi/public_api_v1.yaml).

### Human-assisted services
- None for drafting. Enterprise gets white-glove implementation and a success manager.

### Reviews and ratings
- App Store (US): **4.8 from about 33K ratings**. Version 10.0.78. Size 306 MB. Needs iOS 16.4+.
- Capterra: 4.7 from about 100 reviews. TrustRadius users cite price as the main complaint. Both seen via search index only.
- Independent complaints:
  - expensive for small businesses
  - 3-seat minimum
  - aggressive sales follow-up ("23 phone calls and text messages")
  - photo counts not matching
  - background location use

### Infrastructure clues
- The marketing site runs on Craft CMS: Sprig/htmx components and Servd hosting (`via: servd-static-cache`), behind Cloudflare and CloudFront.
- The app host (app.companycam.com) runs nginx behind CloudFront. Its `x-runtime` header and Rails-style `authenticity_token` CSRF meta tag (on the developer portal) suggest Ruby on Rails.
- Assets are served from assets.c.companycam.com with Vite bundles. Legacy API docs are on ReadMe.

### Competitive advantages
- Category-defining photo documentation brand with the largest integration ecosystem in this set.
- Modern OAuth API plus MCP. Strong contractor community and content.
- Expanding into sales, proposals, payments, and marketing.

### Weaknesses
- No floor plans, 3D, or CAD/BIM. Measuring is limited to lines on single photos.
- Expensive per seat with minimums. Price complaints are common.

### Opportunities for Archisign
- Become the **spatial layer CompanyCam lacks**: integrate with CompanyCam (partner program, OAuth API) to push floor plans, measurements, and 3D links into CompanyCam projects, rather than competing head-on on photo docs.
- Alternatively, bundle photo documentation pinned to floor plan locations. Photos placed in 3D or plan context are a clear differentiator over CompanyCam's flat feed.
- Undercut on price for 1–3-person firms, where the seat minimum causes friction.

### Sources (all verified 2026-12-12)
- https://companycam.com/pricing
- https://companycam.com/integrations
- https://companycam.com/advanced-features/lidar-mode
- https://companycam.com/resources/blog/measure-site-dimensions-with-iphone-using-lidar-mode
- https://companycam.com/ai-features
- https://apps.apple.com/us/app/companycam/id960043499
- https://developers.companycam.com/ and https://developers.companycam.com/llms.txt
- https://companycam.readme.io/llms.txt and https://companycam.readme.io/docs/welcome.md
- https://companycam.com/sitemaps-1-section-integrationCompanies-1-sitemap.xml and https://companycam.com/sitemaps-1-section-integrationsPages-1-sitemap.xml
- Independent: https://www.capterra.com/p/171143/CompanyCam/reviews/ and https://trustradius.com/products/companycam/reviews (seen via search index only)
- Unreachable: https://companycam.com/ai (HTTP 404; https://companycam.com/ai-features used instead)

---

## Pricing summary

All figures are vendor-published and were read 2026-12-12 unless marked.

| Competitor | Model | Entry price | Main tiers | Free tier / trial | Notable gating or terms |
|---|---|---|---|---|---|
| magicplan (business) | Per project, committed terms | 10 projects/mo minimum; overage $40/project | PRO FLEX (monthly), PRO 12, PRO 24; per-project rates Unverified | 2 free projects | Unlimited users; all features; 50% early-termination fee; non-refundable |
| magicplan (individual, App Store) | Subscription | $12.99/mo or $129.99/yr (Sketch) | Report $39.99/mo or $399.99/yr; Estimate $89.99/mo or $899.99/yr | Same 2 free projects | IFC and API need Report or PRO |
| Twindo | Membership + per sq ft service | $0 (Starter) | Essentials $29/mo; Scale $100/mo billed annually; residential 3D $0.22–0.26/sq ft; 2D $0.14–0.18/sq ft; commercial 3D $0.40–0.44/sq ft; point cloud to BIM $0.36–0.55/sq ft | Starter: 2 projects/mo | $20 min (3D), $10 min (2D); rush +20%; each format priced separately; pricing changes 2027-01-01 |
| Roomio | Pay per plan | $11 per 2D plan (USD) | 3D $15; Express +$4; also AUD, CAD, EUR, GBP, NZD | First plan free | No subscription; amendments free |
| Biltum | Company subscription | $98/mo per company | +$49/mo per extra seat | Trial with setup; 30-day money-back | Customer must pay for their own Claude or ChatGPT |
| SimplyWise | Subscription | $29.99/mo or $239.99/yr | App Store also lists Pro and Business IAPs from $4.99 to $299.99 (meanings Unverified) | 7-day trial; no free tier | All features; vendor runs price experiments |
| CompanyCam | Per-plan subscription + seats | $63/mo (Core, "billed annually") | Crew $129; Scale $199 (3 users); Enterprise custom; +$29/user; Marketing Suite $79–99 | Free trial (14 days mentioned for Scale) | LiDAR Mode only on Scale; AI credits 10/100/Unlimited |

---

## Feature rows

Legend: Yes / No / Partial / Unverified. Notes follow the table.

| Competitor | Scanning | Live AR measure | Quick measure | Post-scan measure | Floor plan editor | 3D model | CAD export formats | BIM/IFC | Estimating | Takeoffs | Photo docs | Tasks/checklists | Reports | Collaboration | Integrations count | Public API | Human-assisted CAD | Web app | Offline |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| magicplan | Yes | Partial | Unverified | Partial | Yes | Yes | DXF, IFC, OBJ, USDZ, SVG, PDF, JPG/PNG, ESX | Yes | Yes | Partial | Yes | Yes | Yes | Yes | 36 listed (+Zapier, MCP) | Yes | No | Yes | Unverified |
| Twindo | Yes | Unverified | Unverified | Yes | No | Yes | Revit, AutoCAD, Archicad, SketchUp, Chief Architect, Vectorworks, 2020 Design, PDF | Yes | No | Partial | Partial | Unverified | Yes | Yes | 7 CAD targets; 0 other named | Unverified | Yes | Yes | Unverified |
| Roomio | Yes | No | Unverified | Unverified | Partial | Partial | None (PNG, JPG, SVG, PDF only) | No | No | No | No | No | Partial | Partial | 0 named (API + webhooks) | Yes | Partial | Yes | Yes |
| Biltum | Yes | Unverified | Unverified | Yes | Yes | Partial | DXF (+XML, PDF, SVG, USDZ) | No | Yes | Partial | Partial | Unverified | Unverified | Partial | 7 (JobTread, Claude, ChatGPT, Plaud, Granola, Otter, Pocket) | Unverified | No | Partial | Unverified |
| SimplyWise | Yes | Unverified | Unverified | Unverified | No | Unverified | None (PDF estimates) | No | Yes | Partial | Partial | Partial | Partial | Partial | 0 named | Unverified | No | Partial | Unverified |
| CompanyCam | Partial | Unverified | Yes | Yes | No | No | None | No | Partial | No | Yes | Yes | Yes | Yes | 94 (+Zapier, Chrome extension) | Yes | No | Yes | Yes |

Notes:
- **magicplan:**
  - Live AR measure is Partial: there is AR and LiDAR room capture, but no standalone AR ruler was confirmed.
  - Post-scan measure is Partial: dimensions are edited on the sketch.
  - Takeoffs are Partial: quantities come from the sketch.
  - DXF excludes dimensions.
- **Twindo:**
  - BIM is Yes via native Revit/Archicad deliverables; IFC is covered by the separate formats agent.
  - Floor plan editor is No: markup only, and edits happen in the delivered CAD.
  - Takeoffs are Partial: measurement report quantity schedules.
  - Public API: "SDK + API" is claimed with no public docs.
- **Roomio:** human drafting produces marketing plans, not CAD (Partial). The editor is text-only. "3D" means a rendered floor plan.
- **Biltum:**
  - The editor lives in the app; the web viewer is view-only with a Measure tool.
  - Its "integrations" also count the LLM providers.
- **SimplyWise:** the floor plan isn't editable, per a user review. The web app is estimates-only.
- **CompanyCam:** scanning is Partial (LiDAR depth photos only). Quick and post-scan measure use lines drawn on LiDAR photos.

---

## CompanyCam integration catalog

How this was built:
- The integrations hub (companycam.com/integrations) shows 8 "Top" and 12 "All" entries in its static HTML, and loads the rest through a "Load More" control that was not exercised.
- The full list comes from CompanyCam's public sitemaps: 94 hub anchors in the integrationCompanies sitemap (4 use a slightly different slug than their dedicated page, e.g. `#dash-cotality` vs `/integrations/dash`), plus one entry that has a page but no hub anchor (Map Ranking).
- Per-integration pages from the integrationsPages sitemap (63 pages) supplied the "What syncs" text, paraphrased from each page's summary.

Category column:
- CompanyCam's hub uses four categories: CRM / FSM, Estimating / Proposals, New and Noteworthy, and Other.
- A category is shown only where the static hub HTML displayed it. Everything else is "Not captured".

What syncs column:
- "Not captured" means there is no dedicated page and the description loads only via "Load More".
- Display names for entries without a page are inferred from their URL slugs.

All read 2026-12-12.

| Name | Category | What syncs per CompanyCam's page | URL |
|---|---|---|---|
| AccuLynx | CRM / FSM; New and Noteworthy | New AccuLynx jobs or leads create CompanyCam projects; photos, tags, videos, and documents sync back to the job | https://companycam.com/integrations/acculynx |
| Jobber | CRM / FSM | New Jobber jobs create projects; photos sync to the Jobber request, quote, or job and can be linked to invoices | https://companycam.com/integrations/jobber |
| JobNimbus | CRM / FSM | Two-way: JobNimbus jobs create projects; photos and documents sync to the contact or job | https://companycam.com/integrations/jobnimbus |
| JobTread | CRM / FSM; New and Noteworthy | Photos, videos, and documents sync into the matching JobTread job files | https://companycam.com/integrations/jobtread |
| Leap | Not captured (no category shown) | Photos attach to Leap proposals, contracts, and customer communications | https://companycam.com/integrations/leap |
| QuickBooks Online | New and Noteworthy; Other | QBO customers and invoices create projects; photos sync to estimates, invoices, and customer records | https://companycam.com/integrations/quickbooks-online |
| Roofr | Estimating / Proposals | Photos go into Roofr proposals; Roofr jobs are created from projects; roof reports and signed proposals sync back | https://companycam.com/integrations/roofr |
| ServiceTitan | CRM / FSM | Photos, videos, and files sync to the matching ServiceTitan job | https://companycam.com/integrations/servicetitan |
| Conduit For Contractors | CRM / FSM | Photos sync to the matching job | https://companycam.com/integrations/conduit-for-contractors |
| Girderly | Other | Photos sync to the matching job | https://companycam.com/integrations/girderly |
| Dispatch Scout | CRM / FSM | Photos sync to the matching job | https://companycam.com/integrations/dispatch-scout |
| Notifi | CRM / FSM | Photos sync to the matching job | https://companycam.com/integrations/notifi |
| RoofIT | Not captured (no category shown) | Photos sync to the matching job | https://companycam.com/integrations/roofit |
| Trussi | Not captured (no category shown) | Photos sync to the matching job | https://companycam.com/integrations/trussi |
| SalesAsk | Other | Photos sync to the matching job | https://companycam.com/integrations/salesask |
| Tugger | Other | Photos sync to the matching job; Tugger puts business data in a warehouse with natural-language AI queries | https://companycam.com/integrations/tugger |
| Eagleview | Other | Photos sync to the matching job (Eagleview: aerial imagery and property data) | https://companycam.com/integrations/eagleview |
| LeadPerfection | CRM / FSM | Photos sync to the matching job | https://companycam.com/integrations/leadperfection-2 |
| LeadScout | Not captured (no category shown) | Photos sync to the matching job; door-knocking sales lead to a pre-built project for the crew | https://companycam.com/integrations/leadscout |
| HighLevel | CRM / FSM | GoHighLevel workflows create projects with customer and job details pre-filled | https://companycam.com/integrations/highlevel |
| Aspire (MindCloud) | Not captured | Keeps CompanyCam records and Aspire data in sync, with customizable workflows | https://companycam.com/integrations/aspire |
| Beam | Not captured | Pulls photos and files into Beam so invoices and payments carry proof of work | https://companycam.com/integrations/beam |
| Bolster | Not captured | Photos sync into Bolster Pipeline CRM projects | https://companycam.com/integrations/bolster |
| Builder Prime | Not captured | Links CRM projects, leads, and production records to the matching project and photos | https://companycam.com/integrations/builder-prime |
| ClientTether | Not captured | Photos sync to contact profiles and proposals | https://companycam.com/integrations/clienttether |
| Contractor Foreman | Not captured | Photos sync to the matching Contractor Foreman project | https://companycam.com/integrations/contractor-foreman |
| Contractor Plus | Not captured | Photos sync to the matching job | https://companycam.com/integrations/contractor-plus |
| ContractorFlow | Not captured | Photos, videos, and files viewable on ContractorFlow records | https://companycam.com/integrations/contractorflow |
| ContractorHUB | Not captured | Photos sync to the matching job | https://companycam.com/integrations/contractorhub |
| CQ | Not captured | Photos sync to the matching job | https://companycam.com/integrations/cq |
| DASH (Cotality) | Not captured | Photos and project conversations import into Dash jobs | https://companycam.com/integrations/dash |
| Dataforma | Not captured | Photos and comments upload to the matching project or work order | https://companycam.com/integrations/dataforma |
| DripJobs | Not captured | Photos sync to DripJobs pipelines, proposals, and work orders | https://companycam.com/integrations/dripjobs |
| Dropbox | Not captured | Automatic backup of photos, videos, and files to Dropbox | https://companycam.com/integrations/dropbox |
| FieldPulse | Not captured | New FieldPulse customers create projects; photos and documents sync back | https://companycam.com/integrations/fieldpulse |
| Followup CRM | Not captured | Photos sync to the Followup CRM project | https://companycam.com/integrations/followup-crm |
| Google Calendar | Not captured | Keeps documentation and crew scheduling in sync | https://companycam.com/integrations/google-calendar |
| Google Drive | Not captured | Automatic backup of photos, videos, and files to Google Drive | https://companycam.com/integrations/google-drive |
| HeyPros | Not captured | Photos, videos, and documents sync to the matching work order | https://companycam.com/integrations/heypros |
| Housecall Pro | Not captured | Photos and documents sync to Housecall Pro estimates and jobs | https://companycam.com/integrations/housecall-pro |
| Hover | Not captured | Hover photos and measurement reports sync into the CompanyCam project | https://companycam.com/integrations/hover |
| HubSpot | Not captured | Links HubSpot contacts and deals to the matching documentation | https://companycam.com/integrations/hubspot |
| Ingage | Not captured | Photos sync to the matching job | https://companycam.com/integrations/ingage |
| Inspect.Properties | Not captured | Photos and files become structured, claims-ready inspection reports | https://companycam.com/integrations/inspect-properties |
| Map Ranking | Not captured (page only, no hub anchor) | Job photos become geotagged check-ins for Google Maps visibility | https://companycam.com/integrations/map-ranking |
| MarketSharp | Not captured | MarketSharp contacts and jobs create projects | https://companycam.com/integrations/marketsharp |
| Merchynt | Not captured | Job photos become Google Business Profile posts and Maps marketing | https://companycam.com/integrations/merchynt |
| Microsoft SharePoint | Not captured | Copies projects and content into SharePoint | https://companycam.com/integrations/microsoft-sharepoint |
| Monday.com | Not captured | Documentation and project updates sync to Monday boards in real time | https://companycam.com/integrations/monday |
| naturalForms | Not captured | Photos sync to the matching job | https://companycam.com/integrations/naturalforms |
| NiceJob | Not captured | Photos are added to review requests, referrals, and social content | https://companycam.com/integrations/nicejob |
| PaintScout | Not captured | Photos are pulled into PaintScout estimates | https://companycam.com/integrations/paintscout |
| Pipedrive | Not captured | Links Pipedrive deals and contacts to the matching job photos | https://companycam.com/integrations/pipedrive |
| ProLine | Not captured | ProLine workflows create projects; photos sync back | https://companycam.com/integrations/proline |
| RealWork | Not captured | Field photos are pulled onto the contractor's website | https://companycam.com/integrations/realwork |
| Ressio | Not captured | Photos, videos, and files are pulled into Ressio | https://companycam.com/integrations/ressio |
| Rilla | Not captured | Field photos sync into Rilla virtual ride-along sales recordings | https://companycam.com/integrations/rilla |
| Siro | Not captured | Job photos sync with Siro in-person sales recordings | https://companycam.com/integrations/siro |
| Smartsheet | Not captured | Job photos and project updates stay in sync with Smartsheet | https://companycam.com/integrations/smartsheet |
| SRS Roof Hub | Not captured | Proposals sync to the matching project photos | https://companycam.com/integrations/srs-roof-hub |
| Supercrew | Not captured | Photos sync to the matching job | https://companycam.com/integrations/supercrew |
| Topline Pro | Not captured | Job photos become AI-generated marketing collateral | https://companycam.com/integrations/topline-pro |
| Xcelerate | Not captured | Photos sync to the matching restoration job | https://companycam.com/integrations/xcelerate |
| Albiware | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#albiware |
| Arrivy | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#arrivy |
| Atlas Pro Portal | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#atlas-pro-portal |
| busybusy | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#busybusy |
| Contractors Cloud | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#contractors-cloud |
| Estimate Rocket | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#estimate-rocket |
| GAF Project | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#gaf-project |
| Get The Referral | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#get-the-referral |
| GiddyUp | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#giddyup |
| Groundwork | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#groundwork |
| improveit 360 | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#improveit-360 |
| iRestore | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#irestore |
| IssueID | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#issueid |
| Job-Dox | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#job-dox |
| JobProgress | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#jobprogress |
| Knowify | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#knowify |
| Markate | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#markate |
| One Click Contractor | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#one-click-contractor |
| OneClick Code | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#oneclick-code |
| Procore | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#procore |
| Project Map It | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#project-map-it |
| REIS | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#reis |
| RoofLink | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#rooflink |
| Salesforce | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#salesforce |
| SalesRabbit | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#salesrabbit |
| ServiceMinder | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#serviceminder |
| Successware | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#successware |
| SumoQuote | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#sumoquote |
| Teamup | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#teamup |
| Workiz | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#workiz |
| Zoho | Not captured | Not captured (no dedicated page) | https://companycam.com/integrations#zoho |
| Zapier | Not captured | The hub says thousands more integrations are available through Zapier | https://companycam.com/integrations#zapier |

Not counted above: the **Chrome extension**, which adds CompanyCam photos to almost any website with no integration needed (promoted on the hub).

Total: 63 entries with dedicated pages (20 of them shown on the hub's first screen) + 32 anchor-only entries (including Zapier) = 95 rows, or 94 integrations excluding Zapier as a meta-integration. Exact display names and categories for the anchor-only entries are Unverified.
