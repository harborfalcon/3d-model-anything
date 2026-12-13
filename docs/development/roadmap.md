# Roadmap

Status: **Proposal for founder review** · Last updated: 2026-12-12

Effort is given in **engineer-weeks (ew)**, as a range, because team size is not yet known (founder question
Q2). The ranges are planning estimates, not commitments. Re-estimate at the end of each milestone.

## 1. Proposed sequence

The master plan lists M0–M10 in order. Research suggests running three **tracks** in parallel once a second
engineer is available, and pulling a few low-cost items forward:

```
Track A  iOS        M1 ───► M2 ───► M3 ─────────────► M5 (field docs) ───► M6 (estimates UI) ─► M9
Track B  Backend/web          ┌──► M4 (cloud, web, API) ─► M6 (price books) ─► M7 (CAD adapters) ─► M8 ─► M9
Track C  Validation   ═══════ physical accuracy lab runs from M1 onward; export lab from M3 ═══════► M10
```

Changes from the original order (all reversible):

1. **Takeoff-lite moves into M3.** Quantities such as wall area, floor area and trim length are pure derived
   measurements. They make the MVP useful to contractors at almost no extra cost. Pricing stays in M6.
2. **Own public API + webhooks + Zapier move into M4.** This replaces waiting for M8. One generic connector
   covers the long tail of CRMs (magicplan uses the same strategy), so native integrations in M8 can be
   chosen from real demand.
3. **The physical validation lab starts in M1, not M10.** Measurement is P0. Accuracy claims, UI uncertainty
   models and acceptance thresholds all depend on it.
4. **M7 CAD work starts with research and licensing conversations during M3–M4.** This covers ODA, the
   SketchUp SDK application and a Cyncly contact. Those have lead times that M7 should not wait on.

## 2. Milestones

| Milestone | Scope (summary) | Effort | Depends on | Exit criteria |
|---|---|---|---|---|
| **M0** Research | This document set | done → review | — | Founder review of docs + answers to `m0-founder-questions.md` |
| **M1** Native scanning & measurement | Capture-engine hardening (atomic writes, file protection, service split, XCTest + CI); capability tiers; Quick Measure; live auto-dimensions; measurement record and store; measurement-core spike (Rust vs Swift) + golden vectors; local projects; Object Scan spike (optional) | 10–16 ew | M0 review | Quick Measure and Smart Scan on ≥3 LiDAR devices; golden vectors green; first physical accuracy baseline recorded |
| **M2** Spatial reconstruction | ASG v0 on device; RoomPlan→ASG importer; mesh plane fitting for heights/thickness; post-scan Measure in 3D with snapping; uncertainty model v1 (calibrated from M1 lab data); manual corrections + history; ICP registration + residual reporting for multi-session (worker runs locally) | 12–18 ew | M1 | Post-scan measurements match live within stated U95; multi-room plan from aligned sessions |
| **M3** Floor plans & open exports | 2D plan editor (walls, openings, rooms, dimensions, undo/redo, layers, grid); elevations; takeoff-lite; PDF/SVG/CSV/XLSX/DXF/glTF/USDZ/OBJ exports; IFC4 spike; export validation lab | 12–18 ew | M2 | Each export validated in its target app (versions recorded) or labelled beta; **MVP TestFlight** |
| **M4** Cloud infrastructure | Supabase/Workers/R2 setup (approval needed); auth + orgs + roles; resumable upload + sync; job system; CPU worker (IFC export, ASG refinement); web dashboard v1 (projects, plan + 3D viewer, remote measurement via WASM core, share links); public API v1, webhooks, Zapier app | 16–24 ew | M3 (iOS), approvals | Tenant-isolation tests green; resumable upload chaos tests; web measurements equal iOS on golden vectors |
| **M5** Site documentation | Photo timeline, before/after, annotations, video, voice notes + transcription (on-device first), documents, checklists, inspections, tasks/punch lists, comments/mentions, plan-pinned and spatially posed photos, branded photo reports, client sharing | 12–18 ew | M4 | Offline capture → sync conflict-free in tests; originals immutable |
| **M6** Construction estimation | Price books (custom + CSV import), assemblies, waste factors, labor/equipment/sub costs, tax/markup/overhead/profit, estimate templates, proposals, change orders, e-approval, invoices (Stripe), AI-assisted *drafts* with references | 14–20 ew | M3, M4 | Every estimate line traces to measurements; no unsourced prices |
| **M7** Professional CAD/BIM | DWG via ODA (if approved); IFC hardening for Revit/Archicad; SketchUp SDK (if approved); 2020 Design path (DWG validated in Design Flex, or Cyncly partnership); Scan-to-CAD service workflow (orders, technician queue, QA, SLAs) if approved | 16–30 ew | M4, licences | Each adapter validated round-trip in the licensed target app |
| **M8** Third-party integrations | Adapter framework hardening; P0 natives (Procore, JobTread, Jobber, QuickBooks Online, Google Drive, OneDrive/SharePoint, CompanyCam if pursued); remote MCP server | 12–20 ew | M4 | Each integration passes contract tests against a sandbox; health monitoring live |
| **M9** Enterprise & industry workflows | Portfolios, industry templates, advanced permissions, SSO (SAML/OIDC), enterprise reports, multi-floor GA (if validated), admin dashboard v2 | 12–20 ew | M4–M8 | Template coverage for prioritised segments |
| **M10** Production readiness | Full device validation matrix, security review/pentest, performance, export re-validation, App Store submission, runbooks, DR drill | 8–12 ew | all | Release checklist complete; no unvalidated claims in store copy |

Total to the MVP TestFlight (M1–M3) is about **34–52 engineer-weeks**. To a cloud-backed paid launch (M4 + parts of M10) it is
about **60–85 ew**. These are rough, but they show why the MVP boundary matters.

## 3. Lead-time items to start early

| Item | Lead time | Start |
|---|---|---|
| Physical test devices (≥3 LiDAR iPhones/iPads, 1 non-LiDAR) + Leica/Bosch reference meter + tape/total station access | weeks | M1 |
| Desktop licences for validation: AutoCAD LT, Revit, SketchUp, Archicad, Vectorworks, 2020 Design Flex (Windows), Chief Architect | weeks; budget approval needed | M3 |
| ODA membership decision | days–weeks | M3 |
| SketchUp SDK access request | months (reported waits) | M3 |
| Cyncly / 2020 integrations contact | unknown | M3 (founder decision) |
| Laser-meter partner talks (Leica, Bosch) | months | M2 (founder decision) |
| Apple Developer Program org account, D-U-N-S, App Store Connect | weeks | M1 |
| Legal: privacy policy, ToS, DPA, IAP structure review | weeks | M3 |

## 4. Branching and release practice

* Work in feature branches off `main`; small reviewed PRs against `harborfalcon/3d-model-anything`. Never open
  PRs against upstream `wesbos/3d-model-anything`.
* `main` must stay releasable. The upstream GitHub Pages deploy workflow must be disabled or retargeted
  (founder approval) before anything else merges to `main`.
* TestFlight builds come from tagged commits. Simulator results and physical-device results are always reported
  separately.
