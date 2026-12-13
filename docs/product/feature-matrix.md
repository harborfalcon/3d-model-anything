# Product feature matrix and traceability

Status: **Draft for M0 review** · Last updated: 2026-12-12

This matrix links each requirement to its milestone, MVP status, feasibility classification, roadmap tasks
(`docs/development/task-tracker.md`) and acceptance tests (`docs/testing/validation-plan.md`).

* Requirement definitions: `docs/research/competitor-feature-matrix.md`, Appendix A (90 IDs).
* The competitor feature behind each requirement: the "Traceability seed" table in that same file.
  The chain is competitor feature → REQ → task → test.

**Classification key**

| Code | Meaning |
|---|---|
| VF | Verified and feasible |
| CL | Requires commercial licensing |
| PA | Requires partner approval |
| PD | Requires physical-device testing |
| HA | Requires professional human assistance |
| EX | Experimental |
| NF | Not currently feasible |

**MVP column:** ● = in the MVP, ◐ = partial or beta in the MVP, blank = later.

## Scanning

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| SCAN-01 | LiDAR room capture → semantic model | M1 | ● | PD | T-101, T-102, T-110 | VAL-CAP-1..4, VAL-ACC Tier A |
| SCAN-02 | Multi-room / multi-level with alignment residuals | M2 (single floor), M9 (multi-level) | ◐ | PD | T-205, T-206 | VAL-ACC Tier B, VAL-REC-3 |
| SCAN-03 | Retain raw evidence | M1 | ● | VF | T-101 (existing L0) | VAL-CAP-1 |
| SCAN-04 | Non-LiDAR assisted mode, labelled | M1 | ◐ | PD | T-104 | VAL-CAP-6 |
| SCAN-05 | Coverage and quality coaching | M1 | ● | VF | existing + T-111 | VAL-CAP-4 |
| SCAN-06 | Offline, crash-safe, deferred sync | M1 / M4 | ● | VF | T-102, T-402 | VAL-CAP-1, VAL-BE-2 |
| SCAN-07 | Invite-to-capture link | M5 | | VF | T-5xx | — |
| SCAN-08 | Import E57/LAS/PDF/DWG | M7 | | CL (DWG) / VF (E57, LAS) | T-7xx | VAL-EXP |

## Measurement (P0)

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| MEAS-01 | Live AR measurement with uncertainty | M1 | ● | PD | T-105, T-106 | VAL-ACC Tier A, VAL-MC-1..3 |
| MEAS-02 | Quick Measure (live) + depth photo, measured later | M1 | ● | PD | T-105, T-107 | VAL-ACC Tier A |
| MEAS-03 | Post-scan measure on plan, 3D and point cloud; identical on iOS and web | M2 / M4 | ◐ (iOS) | VF | T-201, T-202, T-404 | VAL-MC-3 (golden vectors) |
| MEAS-04 | Derived quantities; standards-aligned areas only after validation | M2 / M3 | ◐ (no standards claims) | PD | T-203, T-305 | VAL-ACC Tier C |
| MEAS-05 | Units and precision | M1 | ● | VF | T-108 | VAL-MC-1 |
| MEAS-06 | Provenance and uncertainty band | M1 | ● | VF | T-106 | VAL-MC-2 |
| MEAS-07 | Bluetooth laser meters | M2+ | | PA | T-2xx (blocked on Q5d) | — |
| MEAS-08 | Field override with constraint locking | M2 | ● | VF | T-204 | VAL-MC |
| MEAS-09 | Published accuracy methodology and benchmark | M1 → M10 | ◐ (internal) | PD | T-120, T-121 | VAL-ACC |

## Model and plans

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| PLAN-01 | Canonical versioned ASG | M2 | ● | VF | T-201 | VAL-REC-1 |
| PLAN-02 | Object detection and library objects (`ai_suggested`) | M2 (RoomPlan objects), M9 (custom ML) | ◐ | EX (custom ML) | T-207 | VAL-REC |
| PLAN-03 | Wall thickness, heights, sloped ceilings, non-orthogonal walls | M2 | ◐ | PD | T-203 | VAL-ACC T7, T8 |
| PLAN-04 | 2D plan editor | M3 | ● | VF | T-301..T-303 | usability tests |
| PLAN-05 | Version history, undo/redo, op-log | M2 / M3 | ● | VF | T-201, T-304 | VAL-BE-3 |
| PLAN-06 | Branded marketing plan templates | M5 | | VF | — | — |
| PLAN-07 | Elevations, RCP, sections, 3D viewer | M3 | ◐ (elevations, 3D) | VF | T-306 | — |

## CAD/BIM

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| CAD-01 | IFC4/IFC2x3 export | M3 (spike) / M4 | ◐ | VF (generation); PD-like target-app validation | T-310, T-405 | VAL-EXP (Revit, Archicad, Vectorworks) |
| CAD-02 | DXF with layers and DIMENSION entities | M3 | ● | VF | T-311 | VAL-EXP (AutoCAD/LT) |
| CAD-03 | DWG via ODA | M7 | | CL | T-7xx | VAL-EXP |
| CAD-04 | Native RVT | M7 | | CL | T-7xx | VAL-EXP |
| CAD-05 | SKP via SDK | M7 | | PA | T-7xx | VAL-EXP |
| CAD-06 | OBJ, glTF/GLB, STL, PLY, USDZ | M3 | ● | VF (USDZ: PD) | T-312 | VAL-EXP |
| CAD-07 | E57, LAS/LAZ, XYZ | M4 | | VF | T-406 | VAL-EXP |
| CAD-08 | Vector PDF/SVG at true scale | M3 | ● | VF | T-313 | VAL-EXP |
| CAD-09 | App-tuned export profiles | M3 / M7 | ◐ | VF (requires target-app validation) | T-314 | VAL-EXP |
| CAD-10 | 2020 Design-ready DWG/DXF validated in Design Flex | M3 (DXF) / M7 (DWG) | ◐ | CL (Design Flex licence, ODA for DWG) | T-315 | VAL-EXP (Design Flex v14) |
| CAD-11 | Native 2020 route (`.kit` / cloud import) | M7 | | PA | — (blocked on Q5c) | — |
| CAD-12 | Xactimate ESX / Cotality FML | Later | | PA | — | — |
| CAD-13 | Fidelity disclosure, golden-file lab, no renamed formats | M3 | ● | VF | T-316 | VAL-EXP |
| CAD-14 | Instant self-serve open formats | M3 | ● | VF | T-310..T-313 | VAL-EXP |
| CAD-15 | Human-assisted Scan-to-CAD | M7 | | HA | — (blocked on Q9) | — |

## Estimating

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| EST-01 | Quantity takeoff traced to geometry | M3 (takeoff-lite) | ● | VF | T-305 | VAL-MC |
| EST-02 | Price book, no unsourced prices | M6 | | VF | T-6xx | — |
| EST-03 | Estimate builder | M6 | | VF | T-6xx | — |
| EST-04 | Versions, change orders, e-sign, payments | M6 | | VF (Stripe) | T-6xx | VAL-INT |
| EST-05 | AI-drafted estimates (AI proposes lines; quantities from the core) | M6 | | EX | T-6xx | — |
| EST-06 | Live linkage from geometry to quantities | M6 | | VF | T-6xx | VAL-MC |
| EST-07 | Quantity reports and push to accounting/PM | M3 (CSV/XLSX) / M8 | ◐ | VF | T-305, T-8xx | — |

## Site documentation and industry packs

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| DOC-01 | Photo, video, voice with stamps and AI captions | M5 | ◐ (posed photos exist) | VF | T-5xx | — |
| DOC-02 | Photos pinned to plan and 3D | M5 | | VF | T-5xx | — |
| DOC-03 | Photo markup with measurement overlays | M1 (Quick Measure photo) / M5 | ◐ | VF | T-107 | — |
| DOC-04 | Checklists, tasks, issues, punch lists | M5 | | VF | T-5xx | — |
| DOC-05 | Branded reports | M3 (measurement report) / M5 | ◐ | VF | T-313 | — |
| DOC-06 | 360° photos | Later | | PA (Insta360) / VF (Ricoh THETA) | — | — |
| DOC-07 | Share links, client galleries, guests | M4 / M5 | | VF | T-407 | VAL-SEC |
| DOC-08 | Restoration pack (moisture etc.) | Later | | PA | — | — |
| DOC-09 | Multi-site / facility / fire-safety pack (no certified-inspection claims) | M9 | | VF | — | — |
| DOC-10 | Trade, K&B and real-estate packs | M9 | | VF / PD (accuracy-dependent) | — | — |

## Integrations

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| INT-01 | Public REST API | M4 | | VF | T-408 | VAL-INT |
| INT-02 | Webhooks (Standard Webhooks) | M4 | | VF | T-408 | VAL-INT |
| INT-03 | Remote MCP server | M8 | | VF | T-8xx | VAL-INT |
| INT-04 | Zapier, then Make and n8n | M4 / M8 | | PA (Zapier app review) | T-409 | VAL-INT |
| INT-05 | Adapter framework | M8 | | VF | T-8xx | VAL-INT |
| INT-06 | Drive, OneDrive/SharePoint, Dropbox, Box, Sheets, Slack, Teams | M8 | | VF / PA (publisher verification) | T-8xx | VAL-INT |
| INT-07 | QuickBooks Online, Xero, Stripe | M6 / M8 | | PA (Intuit/Xero programs) | T-8xx | VAL-INT |
| INT-08 | Procore, JobTread, Forma, Fieldwire | M8 | | PA (Procore marketplace certification) | T-8xx | VAL-INT |
| INT-09 | Jobber, Housecall Pro, JobNimbus, AccuLynx, ServiceTitan, ServiceM8 | M8 | | PA | T-8xx | VAL-INT |
| INT-10 | CompanyCam | M8 (earlier if Q3 = integrate) | | VF | T-8xx | VAL-INT |
| INT-11 | Xactimate, Encircle, Cotality, EagleView, Hover | Later | | PA | — | — |
| INT-12 | White-label SDK and partner order API | Later | | VF | — | — |

## Web, security and business

| REQ | Summary | Milestone | MVP | Class | Tasks | Tests |
|---|---|---|---|---|---|---|
| WEB-01 | Web dashboard | M4 | ◐ (share link) | VF | T-404 | — |
| WEB-02 | Web viewer and measurements identical to iOS | M4 | | VF | T-404 | VAL-MC-3 |
| WEB-03 | Web plan editor | M4+ | | VF | — | — |
| WEB-04 | Web estimates and reports | M6 | | VF | — | — |
| WEB-05 | Admin console | M4 / M10 | | VF | T-410 | VAL-SEC |
| WEB-06 | Portfolios and multi-site | M9 | | VF | — | — |
| WEB-07 | Human-service order management | M7 | | HA | — | — |
| SEC-01 | Tenant isolation, encryption, token vault | M4 | ● (device encryption) | VF | T-103, T-403 | VAL-SEC, VAL-BE-1 |
| SEC-02 | SSO/SCIM | M9 | | VF | — | — |
| SEC-03 | RBAC, guests, audit | M4 | | VF | T-403 | VAL-SEC |
| SEC-04 | SOC 2 Type II and partner assessments | M10+ | | CL (audit cost) | — | — |
| SEC-05 | Privacy lifecycle | M1 / M4 | ◐ | VF | T-103, T-411 | VAL-SEC |
| SEC-06 | Licence guardrails | M1 | ● | VF | T-109 | CI |
| BIZ-01..09 | Pricing, IAP, claims policy | M4 / M10 | ◐ (BIZ-09 claims policy) | VF; BIZ-07 needs counsel | T-412 | — |

## Gaps the master requirements raise that Appendix A does not yet cover

These are covered by this product's own requirements and tracked in the task tracker:

* **Measurement kinds:** clearance, offset, circle fits and plane-to-plane checks are in
  `measurement-engine.md` §4 and fall under MEAS-01/03.
* **Object Scan** (Object Capture): REQ-SCAN-09 proposed. Post-MVP, classified VF on supported devices.
* **Exterior scanning:** REQ-SCAN-10 proposed. LiDAR's roughly 5 m range makes facades EX; photogrammetry is required.
* **Admin dashboard depth** (CAD technicians, QA queues, refunds, feature flags): extends WEB-05 and WEB-07.
* **Data deletion requests** and AI-training consent: extend SEC-05.
