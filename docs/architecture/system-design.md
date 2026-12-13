# System design

Status: **Draft for M0 review** · Last updated: 2026-12-12
Inputs: `docs/research/open-source-audit.md`, `docs/research/infrastructure-costs.md`,
`docs/research/scanning-technologies.md`, `docs/research/cad-format-feasibility.md`,
`spatial-data-model.md`, `measurement-engine.md`, `reconstruction-pipeline.md`.

## 1. Goals and constraints

* **Offline-first capture.** Scanning, Quick Measure, post-scan measurement, photos and plan editing must
  work with no network. Sync is eventual and resumable.
* **Trustworthy numbers.** Every platform computes measurements with the same core (D-005) on the same
  canonical model (ASG, D-004).
* **Separate heavy and light compute.** Reconstruction (GPU, minutes) never shares a process or scaling
  policy with the API (milliseconds).
* **Multi-tenant from day one.** Organization isolation is enforced in the database (RLS) and in storage
  keys, not only in application code.
* **Cost-efficient.** Zero-egress object storage for large 3D assets; scale-to-zero GPU until load justifies
  dedicated hardware (`infrastructure-costs.md`).
* **No paid service is enabled without founder approval** (see `m0-founder-questions.md`).

This supersedes the 2026-12-03 assumption of "SwiftData + CloudKit with no backend": the web dashboard,
organizations, client portals, integrations and server-side exports all require our own backend. SwiftData
remains the on-device store (decision D-010).

## 2. Component overview

```
                 ┌───────────────────────── Clients ─────────────────────────┐
                 │ iOS/iPadOS app (SwiftUI)    Web dashboard (Next.js/React)  │
                 │  capture engine (L0)         2D plan editor, 3D viewer     │
                 │  measure core (XCFramework)  measure core (WASM)           │
                 │  SwiftData + files (offline) client portal / share links   │
                 └───────────┬──────────────────────────────┬────────────────┘
                             │ HTTPS (JWT)                  │
                 ┌───────────▼──────────────────────────────▼────────────────┐
                 │ Edge API — Cloudflare Workers (TypeScript)                 │
                 │  auth check, REST API, presigned upload/download URLs,     │
                 │  op-log sync endpoint, webhooks in/out, rate limiting      │
                 └──┬───────────────┬──────────────────┬─────────────────────┘
                    │               │                  │ enqueue
         ┌──────────▼───┐   ┌───────▼────────┐  ┌──────▼────────────────────┐
         │ Postgres      │   │ Object storage │  │ Queues (Cloudflare Queues)│
         │ (Supabase):   │   │ (R2): L0 bundles│  └──────┬───────────┬───────┘
         │ tenants, ASG  │   │ L1 meshes, media│         │           │
         │ op-log, jobs, │   │ exports, reports│  ┌──────▼─────┐ ┌───▼────────────────┐
         │ estimates,    │   └────────────────┘  │ CPU workers │ │ GPU workers         │
         │ audit, RLS    │                        │ (Python):   │ │ (Python, CUDA):     │
         └───────────────┘                        │ ASG build,  │ │ TSDF fusion,        │
                                                  │ exports,    │ │ registration, tex   │
                                                  │ PDFs, plans │ │ baking, splats (opt)│
                                                  └─────────────┘ └────────────────────┘
         Integrations service (adapters, OAuth vault, sync logs)  ·  Admin dashboard  ·  Observability
```

## 3. Clients

### 3.1 iOS / iPadOS app

* **Capture engine**: existing HouseCapture engine, refactored into services (session, photo, depth, map,
  persistence) per `open-source-audit.md` §6. Bundle format `house-capture/5` kept as L0.
* **Feature modules** (Swift packages): Capture, QuickMeasure, MeasureCore (bindings), PlanEditor, Viewer3D
  (RealityKit/SceneKit), SiteDocs (photos/video/voice/checklists), Estimates, Sync, Integrations UI.
* **Local storage**: SwiftData for indexable records (projects, properties, measurements, media metadata,
  tasks); files for L0/L1 and ASG snapshots/op-logs. File protection `.completeUntilFirstUserAuthentication`
  for capture-in-progress data, `.complete` for finished projects where background sync allows (to be validated).
* **Capability detection** at launch (LiDAR, scene reconstruction, RoomPlan support, depth semantics),
  driving feature gating with explicit "requires LiDAR" messaging (`hardware-compatibility.md`).
* **Sync agent**: background `URLSession` uploads of bundle files to presigned multipart URLs; resumable;
  op-log push/pull for ASG and annotations; conflict UI.

### 3.2 Web dashboard

Next.js (React, TypeScript) with Three.js for 3D and an SVG/Canvas 2D plan editor; measurement core via
WASM. Hosting: Cloudflare (Workers/Pages) to keep one edge platform. Covers organizations, projects,
properties, portfolios, plan viewing/editing, 3D viewing, remote measurement, scan review, photos, reports,
estimates, CAD orders, export history, client portals, billing, integrations. Admin dashboard is a separate
app with separate auth policy (MFA mandatory, IP allow-list optional).

## 4. Backend services

| Service | Runtime | Responsibilities |
|---|---|---|
| Edge API | Cloudflare Workers (TS) | AuthN (Supabase JWT verification), AuthZ (org/role), REST resources, presigned R2 URLs, sync endpoints, webhook ingress (signature verification), rate limits |
| Database | Supabase Postgres + PostGIS | System of record; RLS by `org_id`; see `database-schema.md` |
| Object storage | R2 (Standard → Infrequent Access) + cold archive | Keys `org/{orgId}/prop/{propertyId}/…`; lifecycle rules; no public buckets; time-limited signed URLs |
| Queue + job orchestrator | Cloudflare Queues + `jobs` table | Job state machine (queued → running → checkpointed → succeeded/failed/cancelled), idempotency keys, retries with backoff, cancellation flag polled by workers |
| CPU workers | Python 3.12 + FastAPI control endpoints, containers (Fly.io or Cloud Run Jobs) | ASG build from RoomPlan + mesh, plan/elevation generation, DXF/IFC/glTF/USDZ/SVG/PDF/CSV/XLSX export, takeoffs, report rendering |
| GPU workers | Python + CUDA (Open3D, custom), serverless GPU first | TSDF fusion, multi-session registration, texture baking, optional photogrammetry/splats |
| Integrations | Workers + Queues | Adapter framework (`docs/research/integration-matrix.md`): OAuth token vault (envelope encryption), retries, idempotency, external ID map, sync logs, health |
| AI gateway | Worker | Single choke point for LLM/vision calls: tenant consent checks, zero-retention providers, redaction, prompt/response logging policy, cost metering |

**Why TypeScript at the edge and Python in workers:** the API is I/O-bound and benefits from Workers'
cost model; geometry/CAD libraries (Open3D, IfcOpenShell, ezdxf) are Python-first. Contracts between them
are OpenAPI (API) and JSON Schema (job payloads, ASG). Reversible: the API can move to FastAPI containers
if Workers limits bite.

## 5. Key flows

### 5.1 Capture → cloud model

1. Device finishes a room → L0 written atomically → local ASG candidate built on device (RoomPlan → ASG
   importer) so the user immediately has a plan and auto-dimensions offline.
2. When online: device requests an upload session; API returns presigned multipart URLs per file; device
   uploads in the background (resumable, per-part checksums). Manifest commit call finalizes the session.
3. API enqueues `asg.build` (CPU). Worker produces a refined ASG *proposal revision* (plane-fit walls,
   ceiling heights, wall graph) and an L1 decimated mesh/glb for web viewing.
4. Optional `recon.fuse` (GPU) for higher-quality mesh/textures; `register.sessions` when multiple sessions
   must be aligned.
5. Proposal revisions are shown to the user as a diff; accepted ops are merged into the property op-log.

### 5.2 Measurement anywhere

Device, web and server all evaluate measurements via the shared core against the same ASG revision and
L1 geometry. Server-side reports re-evaluate measurements and flag any whose stored value differs
(integrity check).

### 5.3 Export

`export.request(format, revision, template)` → CPU job → artifact in R2 → signed URL (expires) →
export history row with input revision hash, adapter version and validation status
(`unvalidated` / `validated_in:<app version>`).

### 5.4 Offline sync

* Media and L0: content-addressed (SHA-256) uploads; duplicates skipped.
* ASG/annotations: op-log push with `parentRev`; server rebases non-conflicting ops; conflicts returned
  for user resolution. Single-writer lease per property optional per org (D-007).
* Deletions are tombstones (supports audit and "Recently Deleted").

## 6. Security model (summary; full detail in `security.md`)

Supabase Auth (email + Sign in with Apple + Google; MFA TOTP/passkeys); org-scoped roles (owner, admin,
manager, member, viewer, client-guest, CAD technician, support); Postgres RLS on every tenant table;
storage keys namespaced per org with signed URLs only; envelope-encrypted OAuth tokens; audit log for all
privileged and admin actions; AI gateway enforces consent (no training on customer data by default).

## 7. Observability

OpenTelemetry traces across API → queue → worker; job dashboards (queue depth, latency, failure rate, GPU
minutes per job); Sentry for iOS crashes and backend errors; per-tenant cost metering (storage, GPU minutes,
AI tokens) feeding billing and the admin dashboard.

## 8. Environments

`local` (Supabase CLI + Miniflare + local workers) → `staging` (separate projects/buckets, synthetic data
only) → `production`. Infrastructure as code. No production data in staging.

## 9. Open decisions

| # | Decision | Recommendation | Who |
|---|---|---|---|
| 1 | Approve Cloudflare Workers Paid + Supabase Pro for M4 | Yes, at M4 start | Founder |
| 2 | GPU provider | Benchmark RunPod vs Modal on real bundles in M2 | Eng, then founder for spend |
| 3 | Data residency (EU customers) | Defer; design keys/regions to allow an EU bucket + EU DB later | Founder |
| 4 | Whether photos/scans may be sent to third-party AI providers | Off by default; per-org opt-in; zero-retention providers only | Founder |
| 5 | Shared measurement core language | Rust spike in M1 (D-005) | Eng |
