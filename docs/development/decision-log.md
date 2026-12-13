# Decision log

Format: ID · date · status (Proposed / Accepted / Superseded / Needs founder) · decision · rationale · reversibility.
"Proposed" decisions are reversible technical choices made during M0; they become "Accepted" after the
M0 review. "Needs founder" items are collected in `docs/development/m0-founder-questions.md`.

| ID | Date | Status | Decision | Rationale | Reversibility |
|---|---|---|---|---|---|
| D-001 | 2026-12-04 | Accepted (founder) | Build on the `3d-model-anything` fork (HouseCapture capture engine + Three.js viewer), rebranded Archisign | Founder decision. The capture engine already records RoomPlan, LiDAR mesh, posed photos and depth with crash-safe bundles | — |
| D-002 | 2026-12-12 | Proposed | Keep `house-capture/5` session bundles as the immutable **evidence layer (L0)**; do not rewrite the capture engine in M1 | It is the most mature part of the repo (diagnostics, relocalization, coverage, self-tests). Replace components only with evidence | High |
| D-003 | 2026-12-12 | Proposed | Canonical units SI (m, m², m³, rad), double precision; site frame +Y up right-handed | Matches ARKit/three.js; avoids conversion drift; adapters convert at the edge | High (internal) |
| D-004 | 2026-12-12 | Proposed | Internal canonical model = **Archisign Spatial Graph (ASG)**, not IFC; IFC 4 is the primary *semantic export* | IFC is heavy for on-device editing and mixes representation concerns; ASG maps cleanly to IFC | Medium |
| D-005 | 2026-12-12 | Proposed (spike in M1) | One shared measurement/geometry core (Rust candidate) for iOS, web (WASM) and server; golden test vectors required regardless | Prevents divergent numbers across platforms — a P0 trust issue | Medium; fallback = Swift + TS with golden vectors |
| D-006 | 2026-12-12 | Proposed | Model edits are an append-only operation log with snapshots | One mechanism for undo/redo, history, audit, offline sync | Medium |
| D-007 | 2026-12-12 | Proposed | No CRDT in v1; single-writer lease per property + element-level merge | Field teams rarely co-edit one plan simultaneously; CRDT complexity not justified yet | High |
| D-008 | 2026-12-12 | Proposed | AI never outputs measurement values; ML outputs are classifications/proposals labelled `ai_suggested` | Founder requirement; liability; trust | Low (product principle) |
| D-010 | 2026-12-12 | Proposed | Own backend (Workers edge API + Supabase Postgres + R2 + Python CPU/GPU workers); SwiftData stays as the on-device store. Supersedes the 2026-12-03 "CloudKit, no backend" plan | Web dashboard, organizations, client portals, integrations and server exports in the master prompt require it | Medium |
| D-011 | 2026-12-12 | Proposed | Zero-egress object storage (R2) for scans/exports; serverless GPU until ≥10k users | Egress and idle GPU dominate cost otherwise (`infrastructure-costs.md`) | High |
| D-012 | 2026-12-12 | Proposed | ASG buildings/levels/spaces stored as element rows (JSONB geometry + indexed columns); all edits through one op-log, including measurements and annotations | One sync and audit path | Medium |
| D-013 | 2026-12-12 | Proposed | Offline conflict policy by data type: explicit conflicts for ASG, measurements and annotations; last-writer-wins only for simple metadata | Resolves OI-01 between infra and data-model drafts | High |
| D-014 | 2026-12-12 | Proposed | No standing staff access to customer data: time-boxed customer-approved grants or audited break-glass; CAD technicians see assigned orders only | Scans are sensitive personal data | Medium |
| D-015 | 2026-12-12 | Proposed | Re-sequence: takeoff-lite into M3; own API/webhooks/Zapier into M4; physical validation lab from M1; CAD licensing lead-time work from M3 | `roadmap.md` §1 | High |
| D-016 | 2026-12-12 | Proposed | Accessible accent colour #B8431C replaces #C2471F for text (4.91:1 vs 4.49:1 on paper) | WCAG AA | High |
| D-009 | 2026-12-12 | Proposed | M0 work happens on branch `m0/research`; nothing is pushed or merged without founder review | Engineering rules (isolated branches, no direct pushes) | — |
