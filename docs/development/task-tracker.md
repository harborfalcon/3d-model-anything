# Task tracker

Last updated: 2026-12-12 · Status values: `todo` · `doing` · `blocked (reason)` · `done` · `dropped`
Requirement links: `docs/product/feature-matrix.md`. Tests: `docs/testing/validation-plan.md`.

## M0: Research and feasibility

| ID | Task | Status |
|---|---|---|
| T-001 | Repository, upstream and licence audit | done (`docs/research/open-source-audit.md`) |
| T-002 | Competitor research: direct + additional, pricing, feature matrix | done |
| T-003 | Scanning, hardware, accuracy and reconstruction research | done |
| T-004 | CAD format feasibility, Twindo and 2020 Design research | done |
| T-005 | Integrations research and matrix | done |
| T-006 | Infrastructure costs, business model, legal/licensing | done |
| T-007 | PRD, MVP scope, workflows, architecture, design system, validation plan, roadmap | done (drafts) |
| T-008 | **Founder review of M0 docs + answers to `m0-founder-questions.md`** | blocked (founder) |
| T-009 | Re-verify research items marked Unverified (budget ran out). Includes CubiCasa per-scan prices, some App Store ratings, magicplan help centre accuracy notes, Matterport phone accuracy, Cyncly support pages, Archicad/Vectorworks SDK details, Roofle | todo |

## M1: Native scanning and measurement (planned; starts after T-008)

| ID | Task | REQ |
|---|---|---|
| T-101 | Split `CaptureController` into session, photo, depth, map and persistence services. Behaviour must not change and the device tests must pass | SCAN-01/03 |
| T-102 | Atomic writes (`saveRoom`, `savePhotos`, `writePLY`, `DepthRecorder.save`); drain depth writes at room finish; crash-recovery tests | SCAN-06 |
| T-103 | File protection classes; review Files-app exposure and the world maps included in shares; exclude caches from backup | SEC-01/05 |
| T-104 | Capability detection service and tiered feature gating with explanations | SCAN-04 |
| T-105 | Quick Measure mode: raycast, temporal stabilisation, snapping, all basic kinds, save to project or Inbox | MEAS-01/02 |
| T-106 | Measurement record, local store (SwiftData + JSON) and provenance/uncertainty fields | MEAS-06 |
| T-107 | Photo with measurement overlay; depth photo for later measurement | MEAS-02, DOC-03 |
| T-108 | Units and formatting library (fractions limited by U95, locales) | MEAS-05 |
| T-109 | CI: XCTest target, iOS build job, licence allow-list check, secret scanning | SEC-06 |
| T-110 | Live auto-dimensions during Smart Scan (walls, openings) | MEAS-01 |
| T-111 | Expose coverage and quality metrics as scan metadata | SCAN-05 |
| T-112 | Measurement-core spike: Rust (UniFFI/WASM/PyO3) vs Swift + TypeScript; decide D-005 | MEAS-03 |
| T-113 | Golden test-vector suite v1 | MEAS-03 |
| T-114 | Migrate `-selftest` into XCTest | — |
| T-115 | Rebrand cleanup: upstream URLs, release metadata and viewer title. Keep the MIT notice | — |
| T-120 | Validation lab setup (devices, reference instruments, targets) | MEAS-09 (blocked on Q4) |
| T-121 | Accuracy baseline study VAL-2027-01, Tier A sites | MEAS-09 |

## M2–M10 (coarse; detailed at each milestone start)

* **M2:**
  * T-201 ASG v0 + RoomPlan importer + op-log
  * T-202 Measure in 3D with snapping
  * T-203 Plane fitting: heights, thickness, sloped ceilings
  * T-204 Field override + constraint locking
  * T-205 ICP registration + residuals
  * T-206 Multi-session plan
  * T-207 Object proposals workflow
* **M3:**
  * T-301–T-304 Plan editor
  * T-305 Takeoff-lite
  * T-306 Elevations
  * T-310 IFC spike
  * T-311 DXF writer
  * T-312 Mesh exports
  * T-313 PDF/SVG reports
  * T-314 Export profiles
  * T-315 2020 Design DXF/DWG validation
  * T-316 Export validation lab
* **M4:**
  * T-401 Infra setup (needs approval)
  * T-402 Resumable upload + sync
  * T-403 Auth, orgs, RBAC, RLS
  * T-404 Web dashboard + WASM viewer
  * T-405 IFC worker
  * T-406 Point-cloud exports
  * T-407 Share links
  * T-408 Public API + webhooks
  * T-409 Zapier
  * T-410 Admin v1
  * T-411 Account deletion / export
  * T-412 Billing + IAP
* **M5–M10:** see `roadmap.md`.

## Known limitations and technical debt (from the audit and the architecture agents)

| ID | Item | Source |
|---|---|---|
| TD-01 | RoomPlan + mesh/depth coexistence relies on mutating RoomPlan's AR configuration, which is undocumented. Regression-test it on every iOS beta | `open-source-audit.md` |
| TD-02 | No automatic multi-session registration (manual doorway alignment only); a "Mac pipeline (ICP)" is mentioned in comments but absent | audit |
| TD-03 | Long-session drift failure (README "October 6") is unexplained | audit |
| TD-04 | Swift 5 mode, many `@unchecked Sendable` types; plan a Swift 6 migration | audit |
| TD-05 | Sign-off approvals lack a content hash and can be reset; add tamper evidence | audit |
| TD-06 | `ArchisignStore` uses `fatalError` on store-open failure | audit |
| TD-07 | CloudKit `.automatic` configured without entitlements (inactive). Superseded by D-010 | audit |
| TD-08 | `pages.yml` publishes the upstream demo on pushes to `main` | audit (Q12) |
| TD-09 | `audit-public.py` asset allow-list must be maintained as data files change | audit |
| OI-01 | Offline-conflict policy differs between infra doc ("last writer wins") and data model. Resolved by type in `database-schema.md` (conflicts for ASG/measurements/annotations; LWW only for simple metadata) | schema agent |
| OI-02 | Presigned URLs are per object, not per prefix; worker access design must use scoped credentials | schema agent |
| OI-03 | Depth bundles contain RGB frames; face/document redaction must cover them, or depth upload is blocked when redaction is on | security agent |
| OI-04 | KMS/secrets vault/OAuth authorization server not yet chosen or costed | security agent |
| OI-05 | Unverified: background `URLSession` reads under the planned file protection class. Device test needed | security agent |
| OI-06 | RoomPlan's API surface has not changed since iOS 17 (per docs crawl); custom geometry work carries more of the roadmap than hoped | scanning research |
| OI-07 | No peer-reviewed RoomPlan accuracy study and no independent data for devices newer than the iPhone 14 Pro; our own baseline is mandatory | accuracy research |
