# MVP scope (proposal)

Status: **Proposal for founder review** · Last updated: 2026-12-12
Requirement IDs refer to `docs/research/competitor-feature-matrix.md` (appendix) and `docs/product/feature-matrix.md`.

## 1. MVP thesis

> **Scan a room, get trustworthy numbers and an editable plan, then hand it to the tool you already use.
> All of it happens on the phone, in minutes, offline.**

Research shows a clear gap (`docs/research/competitor-analysis.md`):

* Capture apps give quick plans but vague or unvalidated accuracy and weak CAD output. magicplan's DXF has no
  dimensions, and no phone-LiDAR competitor publishes independently validated accuracy.
* CAD-grade deliverables (Twindo and others) take days and cost per square foot, because humans are involved.
* Workflow platforms (CompanyCam, Procore) have no spatial model.

The MVP wins on **measurement trust** (provenance, uncertainty, verification) and **instant, editable,
open-format output**. Estimating, site documentation and integrations build on that same model later.

## 2. Target users for the MVP (founder decision pending: see Q1)

Recommended beachhead: **residential remodelers / design-build contractors and kitchen, bath and interior
designers in the US**, on LiDAR iPhone Pro / iPad Pro devices.

* Their scope is small: rooms on a single floor, which fits RoomPlan's documented envelope (rooms up to about 9×9 m,
  multi-room up to about 186 m², single floor; `docs/research/scanning-technologies.md`).
* They need exactly what the MVP provides: measurements, plan, quantities, and DXF/IFC/PDF.
* Competitor price anchors in this segment run from about $10 to $90 per user per month
  (`docs/research/competitor-pricing.md`).

Restoration/insurance is deferred because Xactimate integration requires a Verisk partnership with a multi-year
commitment and SOC 2 (`docs/research/integration-matrix.md`).

## 3. In scope

### 3.1 Platform and devices
* iPhone and iPad, universal SwiftUI app. Minimum OS is decision Q6: stay on iOS 17 or move to iOS 18.
* Runtime capability tiers (`docs/research/hardware-compatibility.md`):
  * **Pro Scan**: LiDAR devices. Full scanning and measurement.
  * **Assisted**: non-LiDAR devices. Quick Measure uses AR plane raycasts with clearly lower-confidence labels.
    Manual plan drawing and review/import of scans.
  * Unavailable features are always explained; they are never hidden or silently degraded.

### 3.2 Capture (M1)
* Smart Scan for one or more rooms on a single floor, using the existing capture engine. Pause/resume, coverage
  HUD and a scan quality summary are included.
* Capture-engine hardening: atomic writes, file protection, depth-write drain, typed alignment, and splitting
  `CaptureController` into services.
* Live auto-dimensions during the scan: wall lengths and opening widths/heights from RoomPlan updates, shown as AR labels.

### 3.3 Measurement (M1–M2), P0
* **Quick Measure**, which needs no scan. It covers point-to-point, horizontal, vertical, polyline/perimeter,
  area, angle and height, with snapping to planes, edges and axes, temporal stabilisation, saving to a project or
  Inbox, and a photo with overlay.
* **Measure in 3D after the scan**, offline on the device. It supports every kind in
  `docs/architecture/measurement-engine.md` §4 except mesh volume, which is beta. Snapping, naming, notes,
  verification status, history and recompute-on-edit are included.
* Measurement record with full provenance, source class and U95. U95 is labelled "uncalibrated estimate" until
  validation data exists.
* All the units in the master requirements. Precision is never finer than the uncertainty.
* **Reference verification**: the user enters a tape or laser reading against any measurement, and the delta is
  stored. Bluetooth laser meters are excluded (§4).
* Shared measurement core with golden test vectors (D-005 spike).

### 3.4 Model and plan (M2–M3)
* ASG v0 built on the device from RoomPlan plus mesh-derived floor/ceiling heights.
* 2D plan editor:
  * walls: move, set length, thickness (manual or default)
  * doors, windows and openings
  * room names and functions
  * associative dimension strings
  * ceiling height
  * area and perimeter
  * grid and snapping
  * layers on/off
  * undo/redo and revision history
* Elevation per wall (2D, generated). Sections are beta.
* Multi-room plan from one session, or from sessions aligned with the existing relocalization and doorway tools.

### 3.5 Quantities (M3): "Takeoff lite"
* Derived from the ASG and traceable to the source elements and measurements:
  * net and gross wall area
  * paintable area
  * floor and ceiling area
  * baseboard and crown length
  * door and window counts and sizes
  * room volume
* Exported as CSV/XLSX.
* No pricing, labor or proposals in the MVP.

### 3.6 Export (M3)
Every MVP export must pass its validation in `docs/testing/validation-plan.md` before it is labelled supported.

| Output | Where generated | Notes |
|---|---|---|
| PDF plan and measurement report (branded) | Device | Plan, elevations, measurement table with source class and U95, quantities |
| SVG / PNG plan | Device | |
| CSV / XLSX | Device | Measurements, quantities, rooms |
| DXF (AutoCAD 2013/2018 ASCII) with layers and DIMENSION entities | Device (Swift writer) or worker | Validate in AutoCAD/LT, and in 2020 Design via DWG/DXF (needs licence, Q4) |
| glTF/GLB, USDZ, OBJ, PLY | Device (ModelIO/RealityKit) | USDZ validated in AR Quick Look on device |
| IFC4 (walls, openings, spaces, slabs) | First cloud worker (IfcOpenShell), or a Swift writer if the M3 spike succeeds | Validate in Revit, Archicad, Vectorworks, BIMcollab/IFC viewers |

### 3.7 Minimal cloud ("MVP release 2", start of M4)
* Account (Sign in with Apple, email) and organization of one.
* Encrypted cloud backup and sync of projects.
* Web share link that is expiring and read-only, with plan, 3D viewer and measurement list.
* Cloud export worker (IFC).

## 4. Explicitly out of the MVP (and why)

| Item | Why deferred | Target |
|---|---|---|
| Native DWG | ODA Sustaining licence of $7,500 in year 1 (`cad-format-feasibility.md`); DXF covers AutoCAD | M7 (Q3) |
| Native RVT / SKP / PLN / VWX / PLAN | Commercial licence, partner approval, or not feasible; IFC/DXF/OBJ routes first | M7 |
| Native 2020 Design `.kit` | Proprietary with no public SDK; needs a Cyncly partnership (`2020-design-integration.md`) | M7 (Q4) |
| Human-assisted Scan-to-CAD service | Ops model and price need validation; legal review | M7 (Q5) |
| Bluetooth laser meters | No open SDKs; partner approval (`hardware-compatibility.md`) | M2+ if partnerships land (Q7) |
| Estimates, price books, proposals, invoices | Needs the quantity engine and pricing data sources first | M6 |
| Site documentation suite (timelines, tasks, checklists, reports) | Builds on photos and the cloud | M5 |
| Third-party integrations | Need the backend; own API/Zapier first | M4–M8 |
| Multi-floor, whole-property, exterior | Outside RoomPlan's documented envelope; needs registration work and physical testing | M2 beta / M9 |
| Object Scan (Object Capture) | Nice-to-have; not core to the beachhead | Post-MVP |
| Web plan editing and remote measurement | Needs the WASM core and web editor | M4 |
| Admin dashboard, billing | Needed at paid launch, not for beta | M4/M10 |

## 5. MVP exit criteria

1. Physical validation run complete on at least three LiDAR device models across the reference room set. Results
   are published internally with median, P95 and max error. Marketing language is drafted from those results.
2. Golden-vector suite green across every platform that has the core.
3. Each export format in §3.6 has a recorded validation in its target app (version noted) or is labelled "beta".
4. No P0/P1 defects in capture data integrity: crash recovery tests and atomic-write tests pass.
5. Accessibility: VoiceOver reads every measurement value with its unit and source; Dynamic Type supported.
6. Privacy: App Privacy details, PrivacyInfo, account deletion (once accounts exist), and no network calls
   without consent.
7. TestFlight beta with 10–20 target users completing real jobs. Measurement disputes are tracked.

## 6. Risks to the MVP

| Risk | Mitigation |
|---|---|
| RoomPlan + mesh/depth on one session relies on undocumented configuration mutation | Regression test on every iOS beta; fallback = two-pass capture |
| Accuracy is worse than users expect (published LiDAR studies show centimetre-level errors; see `measurement-accuracy.md`) | Uncertainty shown in the UI, reference verification, honest copy, validated claims only |
| DXF/IFC fidelity in target apps (IFC walls in Revit) | Validation lab; set expectations ("reference model" vs "native walls") |
| Scope creep toward the full platform | This document is the contract; changes go through the decision log |
| Team size and timeline unknown | Q2; roadmap expressed in engineer-weeks |
