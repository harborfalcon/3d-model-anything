# M0: consolidated founder questions

Last updated: 2026-12-12

These are only the questions whose answers materially change strategy, architecture, licensing, costs or
product direction. Each question has a recommendation, so a short "agree" is a valid answer. Reversible
technical choices have already been made and are recorded in `decision-log.md`.

## Strategy

**Q1. Beachhead segment for the MVP.**
Recommendation: US residential **remodelers / design-build contractors and kitchen, bath and interior
designers**, on LiDAR iPhone Pro and iPad Pro. Their jobs fit RoomPlan's documented envelope (single floor, rooms
up to about 9×9 m). They need measurements, plans, quantities and DXF/IFC/PDF. Competitors leave them a gap: fast
self-serve output with trustworthy numbers.
Alternatives:
- (b) architects first, with a CAD/BIM focus. This needs DWG/RVT licensing earlier.
- (c) restoration/insurance. Xactimate requires a Verisk partnership: a 2-year commitment, SOC 2, E&O
  insurance and a setup fee.

See `docs/product/mvp-scope.md`, `docs/product/industry-workflows.md` and `docs/research/competitor-analysis.md`.

**Q2. Team, timeline and budget.**
How many engineers and designers are working on this, and what monthly burn should plans assume? The
business model uses a $65k/month placeholder. The MVP (M1–M3) is estimated at about 34–52 engineer-weeks
(`roadmap.md`).

**Q3. Compete with CompanyCam, or integrate with it?**
CompanyCam has about 95 integrations, an open API and an MCP server, but no floor plans or 3D. magicplan
already pushes into it.
Recommendation: **integrate first** by pushing plans, measurements and posed photos into CompanyCam, and
compete on spatially-pinned documentation later (M5).

## Spend and licensing (nothing is purchased without your approval)

**Q4. Validation lab budget.**
Physical accuracy and export compatibility cannot be claimed without these:
- 3 LiDAR devices and 1 non-LiDAR device
- a calibrated laser meter and steel tape, plus access to a total station (rented or through a surveyor)
- desktop licences for export validation: AutoCAD LT, Revit, SketchUp, Archicad, Vectorworks and Chief
  Architect, plus **2020 Design Flex** (Windows only, about US$2,495/yr) and a Windows PC

Recommendation: approve the devices and instruments now (M1). Approve the desktop licences at M3, starting
with AutoCAD LT, Revit and 2020 Design Flex.

**Q5. CAD licensing path and partner outreach.** Approve or decline each:
- (a) ODA Non-commercial membership for prototyping (~$375). ODA Sustaining at M7 ($7,500 in year 1, then
  $4,500/yr) for true DWG.
- (b) Apply for SketchUp SDK access early. The waits are reportedly long.
- (c) Contact Cyncly about 2020 Design integration. A native `.kit` file has no public SDK; magicplan has a
  built-in import inside Design Flex.
- (d) Start partnership talks with Leica and Bosch for Bluetooth laser meters. Neither publishes an open SDK.
- (e) Defer Verisk/Xactimate and ServiceTitan's paid programs.

None of these involve contacting anyone until you say so.

**Q6. Minimum iOS version.**
Recommendation: move to **iOS 18**. RealityKit's SwiftUI 3D view and newer APIs need it. Devices that run
iOS 17 but not 18 are a shrinking share; verify the share against your target customers.

**Q7. Open-source licence policy.**
Recommendation:
- No GPL, AGPL or LGPL code in the iOS app.
- LGPL is allowed on servers (IfcOpenShell for IFC, possibly Open CASCADE).
- No AGPL anywhere (OpenMVS, OpenSplat, ODM).
- No non-commercial code (original 3D Gaussian Splatting, DUSt3R/MASt3R).

**Q8. Accuracy thresholds and publication.**
Approve the proposed acceptance thresholds in `docs/testing/validation-plan.md` §1. Also decide whether to
publish an independent accuracy study. No phone-LiDAR competitor does, which makes it a strong
differentiator.

## Product and policy

**Q9. Human-assisted Scan-to-CAD service.**
Should we offer it, and if so when? Twindo charges about $0.14–0.40/sq ft with turnaround measured in days.
Estimated drafting labour cost is about $270–630 per 1,800 sq ft. It needs an operations model, QA staff and
legal review, including sending customer scans to offshore drafters.
Recommendation: **not in the MVP**. Design for it in M7 after automated output is validated.

**Q10. AI data policy.**
Recommendation: no customer scan or photo is ever used for training without explicit opt-in. Sending
photos or scans to third-party AI providers is **off by default**, enabled per organization, with
zero-retention providers only. On-device models come first.

**Q11. Pricing direction.**
This decides direction only; final prices are not set yet. The draft in `docs/research/business-model.md`:
- **Free Measure:** $0
- **Pro:** $29/mo
- **Team:** $49 per seat per month, minimum 3 seats
- **Enterprise:** custom
- **Credits:** IAP credits for exports and future services, which can never expire

Choose a pricing model (seat, project or credit) and say whether to use US external purchase links.
Individual plans must be sold through IAP inside the app. Plans sold under contract to companies can be
billed on the web.

## Housekeeping

**Q12. Upstream GitHub Pages workflow.**
`.github/workflows/pages.yml` publishes Wes Bos's licensed office demo from our fork on every push to
`main`. Recommendation: **disable it** before anything else merges.

**Q13. Company identity for release.**
We need the legal entity name, bundle ID prefix (currently `com.example`), domain, and support/privacy URLs.
The App Store, privacy policy and Apple Developer org enrolment all need them.

**Q14. Data residency.**
Do you need EU customers or EU data residency at launch? Recommendation: US-only at launch, with the design
leaving room for an EU region later.
