# API specification (REST v1 + MCP)

Status: **Draft for M0 review** · Last updated: 2026-12-12
Inputs: `system-design.md`, `database-schema.md`, `spatial-data-model.md`, `measurement-engine.md`,
`docs/research/infrastructure-costs.md` §3.12 and §4, `docs/research/_raw/integrations-horizontal.md` §2.17–2.19
and §6. Security controls referenced here are specified in `security.md`.

## 1. Principles

* **OpenAPI 3.1 is the source of truth** (`api/openapi.yaml`, to be created in M4). The Worker's request
  validation and TS types, the Swift client (swift-openapi-generator) and the Python worker client are generated
  from it. Job payloads and `asg/1` ops share JSON Schemas referenced from the OpenAPI file. A CI check fails if
  the implementation and spec diverge (contract tests against a seeded staging DB).
* **Resource-oriented, versioned URLs**: `https://api.<domain>/v1/…`. IDs are UUIDv7 and globally unique, so
  item routes are flat (`/v1/projects/{id}`); collection routes are nested under their owner
  (`/v1/orgs/{orgId}/projects`).
* **One API for first- and third-party clients.** The iOS app, web dashboard, public API, Zapier/Make/n8n and the
  MCP server all use the same endpoints; differences are scopes and rate limits.
* **Large bytes never pass through the API.** Uploads and downloads use short-lived presigned R2 URLs
  (Workers body limits, infra §3.1; R2 multipart limits, infra §3.12).
* **JSON**: camelCase, SI values with explicit `unit` fields where a quantity is returned, RFC 3339 timestamps
  in UTC, `null` rather than omitted for known-empty fields.

## 2. Cross-cutting conventions

### 2.1 Authentication

| Caller | Credential | Header |
|---|---|---|
| iOS / web user | Supabase Auth access JWT (short-lived) + refresh token kept by the client | `Authorization: Bearer <jwt>` |
| Script / server integration | Org API key `ak_live_<prefix>_<secret>` (hash stored, shown once) | `Authorization: Bearer ak_live_…` |
| Third-party app / MCP client | OAuth 2.1 access token (authorization code + PKCE) with audience = our API | `Authorization: Bearer <token>` |
| Share-link viewer | Share session token from `POST /v1/public/share-sessions` | `Authorization: Bearer <share token>` |

Tokens are never accepted in query strings. Key prefixes are distinctive so secret scanners can detect leaks
(`security.md` §8).

### 2.2 Scopes (API keys and OAuth)

`projects:read|write`, `properties:read|write`, `captures:write`, `asg:read|write`, `measurements:read|write`,
`media:read|write`, `exports:read|write`, `estimates:read|write`, `cad_orders:read|write`, `share_links:write`,
`webhooks:manage`, `integrations:read|manage`, `members:read`, `audit:read`. Effective permission =
scope ∩ the authorizing user's (or key creator's) role permissions (`security.md` §6). Insufficient scope →
`403` with `WWW-Authenticate: Bearer error="insufficient_scope", scope="…"`.

### 2.3 Idempotency

`Idempotency-Key` header (IETF draft semantics, integrations §6.6) is **required** on every `POST` that creates
a resource or costs money/compute (upload sessions, commits, exports, jobs, CAD orders, estimate send, credit
consumption) and accepted on all other `POST`/`PATCH`. Stored 24 h as (key, principal, request hash, response).

| Case | Response |
|---|---|
| Missing on a required endpoint | `400` `idempotency-key-missing` |
| Same key, different payload | `422` `idempotency-key-reused` |
| Same key, original still in flight | `409` `idempotency-request-in-progress` |
| Same key, completed | original status + body, header `Idempotent-Replayed: true` |

ASG op pushes use each op's UUIDv7 `opId` as the natural idempotency key (§5).

### 2.4 Concurrency

Mutable resources return `ETag: "<row_version>"`. `PATCH`/`PUT`/`DELETE` require `If-Match` from first-party
clients (optional for API keys in v1); mismatch → `412` `precondition-failed` with the current representation link.

### 2.5 Pagination, filtering, expansion

Cursor pagination: `?limit=50&cursor=<opaque>` (max 200) →
`{ "data": [...], "nextCursor": "…" | null }`. Default order is `id` (time-ordered UUIDv7). Filters are explicit
query parameters per collection (`?status=active&updatedSince=…`). `?include=measurements,media` for bounded
expansions documented per endpoint; no generic GraphQL-style expansion.

### 2.6 Errors: RFC 9457 problem details

```http
HTTP/1.1 409 Conflict
Content-Type: application/problem+json

{ "type": "https://docs.<domain>/errors/asg-conflict",
  "title": "ASG revision conflict", "status": 409,
  "detail": "2 operations overlap edits made since revision 41.",
  "instance": "/v1/properties/0193…/asg/ops",
  "code": "asg_conflict", "requestId": "req_01J…",
  "errors": [ { "pointer": "/ops/3", "code": "overlapping_edit" } ] }
```

Stable `code` values are part of the contract. `5xx` never includes stack traces or SQL. Validation errors use
`422` with `errors[].pointer` (JSON Pointer into the request).

### 2.7 Rate limits

Separate global and per-endpoint-class limits (Stripe pattern, integrations §2.17); keyed by org + principal;
auth endpoints keyed by IP + account. Initial proposal (tune after load tests):

| Class | Limit |
|---|---|
| Reads | 50 req/s per org, burst 100 |
| Writes | 20 req/s per org |
| Presign (upload parts, downloads) | 30 req/s per user |
| Expensive creates (exports, jobs, CAD orders, AI drafts) | 10/min per org + plan quotas |
| Auth / share-session / password attempts | 10/min per IP and per account |
| Public API keys (Free / Pro / Team) | 5 / 20 / 50 req/s |

`429` problem `rate-limited` with `Retry-After` and a reason code (`org_rate`, `endpoint_rate`, `quota`).
Implementation: Workers rate-limiting binding or Durable Object counters (*verify limits and pricing*; Durable
Objects pricing in infra §3.1).

### 2.8 Versioning and deprecation

`/v1` is stable: additive changes only (new fields, endpoints, enum values — clients must tolerate unknown enum
values). Breaking changes ship in `/v2` with **≥12 months** overlap (integrations §2.17), `Deprecation` and
`Sunset` response headers on deprecated routes, a public changelog, and email to API-key owners.
Minimum iOS app version is enforced via `X-Client-Version`; too old → `426` `client-upgrade-required`.

### 2.9 Standard headers

Request: `Authorization`, `Idempotency-Key`, `If-Match`, `X-Client-Version`, `X-Device-Id` (first-party),
`traceparent`. Response: `X-Request-Id`, `ETag`, rate-limit headers, `Deprecation`/`Sunset` when applicable.

## 3. Resource map

| Area | Method + path | Notes |
|---|---|---|
| Session | `GET /v1/me` | Profile, memberships, MFA level, feature flags |
| | `PATCH /v1/me` | Display name, locale, unit system |
| | `POST /v1/me/devices` · `DELETE /v1/me/devices/{id}` | Register / revoke device |
| | `POST /v1/me/deletion` | Account deletion request (Apple 5.1.1(v)); see `security.md` §10 |
| | `POST /v1/me/data-export` | Async export job (zip of user data) |
| Orgs | `GET/POST /v1/orgs` · `GET/PATCH /v1/orgs/{orgId}` | Settings: privacy defaults, MFA policy, retention |
| | `GET/POST /v1/orgs/{orgId}/members` · `PATCH/DELETE /v1/orgs/{orgId}/members/{userId}` | Invites, role changes (audited) |
| | `GET/POST /v1/orgs/{orgId}/api-keys` · `DELETE /v1/api-keys/{id}` | Secret returned once |
| | `GET/PUT /v1/orgs/{orgId}/consents` | Org-level AI consents (`security.md` §11) |
| | `GET /v1/orgs/{orgId}/audit-log` | Owner/admin; cursor-paginated |
| | `POST /v1/orgs/{orgId}/support-grants` · `DELETE /v1/support-grants/{id}` | Time-boxed support access |
| Portfolios | `GET/POST /v1/orgs/{orgId}/portfolios` · `GET/PATCH/DELETE /v1/portfolios/{id}` | |
| Projects | `GET/POST /v1/orgs/{orgId}/projects` · `GET/PATCH/DELETE /v1/projects/{id}` | Soft delete |
| | `GET/POST/DELETE /v1/projects/{id}/members` | client-guest invites |
| | `POST /v1/projects/{id}/restore` | From Recently Deleted |
| Properties | `GET/POST /v1/orgs/{orgId}/properties` · `GET/PATCH/DELETE /v1/properties/{id}` | |
| | `PUT/DELETE /v1/projects/{id}/properties/{propertyId}` | Link property to project |
| | `GET /v1/properties/{id}/levels` · `…/spaces` | Views over ASG elements |
| Captures | `POST /v1/properties/{id}/capture-sessions` · `GET /v1/capture-sessions/{id}` | Register L0 session |
| Uploads | see §4 | |
| ASG | see §5 | |
| Measurements | see §6 | |
| Media | `GET/POST /v1/projects/{id}/media` · `GET/PATCH/DELETE /v1/media/{id}` | Original via upload session; `GET` returns derivative URLs |
| | `GET /v1/media/{id}/original` | `302` to signed URL; audited; permission `media.download_original` |
| Annotations | `GET/POST /v1/properties/{id}/annotations` · `PATCH/DELETE /v1/annotations/{id}` | Writes are ops server-side |
| Tasks, checklists | `GET/POST /v1/projects/{id}/tasks` · `GET/POST /v1/projects/{id}/checklist-runs` · `PATCH …/{id}` · `POST /v1/checklist-runs/{id}/sign` | |
| Estimates | see §8 | |
| Exports | see §7 | |
| Jobs | `GET /v1/jobs/{id}` · `GET /v1/orgs/{orgId}/jobs?subjectId=` · `POST /v1/jobs/{id}/cancel` | |
| Share links | see §9 | |
| CAD orders | see §10 | |
| Integrations | see §11 | |
| Webhooks | see §12 | |
| Billing | `GET /v1/orgs/{orgId}/billing` · `POST /v1/orgs/{orgId}/billing/checkout` (web only) · `POST /v1/billing/app-store/transactions` (receipt/transaction verification) · `GET /v1/orgs/{orgId}/credits` | IAP rules: `business-model.md` §3 |
| Ingress | `POST /v1/hooks/{provider}` | Provider webhooks, Stripe, App Store Server Notifications (verify signature first) |

## 4. Upload sessions (multipart, resumable, content-addressed)

Flow per infra §4.4: register → presign parts → PUT parts directly to R2 → complete each file → commit session.

```http
POST /v1/properties/{propertyId}/upload-sessions
Idempotency-Key: 0193b3c2-…
{ "captureSessionId": "0193…", "purpose": "l0_bundle",
  "files": [ { "path": "rooms/room-2.json", "sha256": "9f2c…", "size": 48211, "contentType": "application/json" },
             { "path": "depth/room-2.tar.zst", "sha256": "77ab…", "size": 47185920, "contentType": "application/zstd" } ] }

201 Created
{ "id": "0193…", "expiresAt": "2026-12-19T10:00:00Z",
  "files": [
    { "path": "rooms/room-2.json", "sha256": "9f2c…", "status": "skipped_existing" },
    { "path": "depth/room-2.tar.zst", "sha256": "77ab…", "status": "uploading",
      "partSize": 16777216, "partCount": 3,
      "parts": [ { "n": 1, "url": "https://<r2-presigned>…", "expiresAt": "…" }, … ] } ] }
```

* Files under one single-PUT threshold (default 16 MiB) get a single presigned `PUT` URL instead of parts.
* `skipped_existing`: an asset with that SHA-256 already exists **in the same org** (dedupe, never cross-org).
* Part URLs expire in ≤1 h; more via `POST /v1/upload-sessions/{id}/files/{sha256}/presign {"parts":[4,5]}`.
* Resume: `GET /v1/upload-sessions/{id}` returns per-file status and, for uploading files, the completed part
  numbers from R2 `ListParts`; the client uploads only the missing parts.
* Depth tars are uploaded only when high-fidelity reconstruction is requested (infra §4.2); the client defaults
  to Wi-Fi + charging for them.

```http
POST /v1/upload-sessions/{id}/files/{sha256}/complete
{ "parts": [ { "n": 1, "etag": "\"a1…\"" }, { "n": 2, "etag": "\"b2…\"" }, { "n": 3, "etag": "\"c3…\"" } ] }
200 { "status": "completed", "assetId": "0193…", "verification": "pending" }
```

The server calls `CompleteMultipartUpload`, then enqueues `asset.verify`, which streams the object and checks
size + SHA-256 before the asset becomes `verified` (per-part SHA-256 checksum headers on R2: *verify support*;
the post-upload hash check is required regardless). Jobs consume only verified assets; a mismatch sets the asset to
`quarantined` and the file status to `failed`.

```http
POST /v1/upload-sessions/{id}/commit
Idempotency-Key: …
{ "manifestSha256": "…", "requestedProcessing": ["asg.build", "recon.fuse"] }
202 { "status": "committing", "jobs": [ { "id": "0193…", "type": "asg.build", "state": "queued" } ] }
```

Commit fails with `409 upload-incomplete` (listing missing paths) until every file is completed. `recon.fuse`
requires depth assets and may require credits (`402 insufficient-credits`).

## 5. ASG sync (op-log)

```http
POST /v1/properties/{id}/asg/ops
{ "parentRev": 41, "deviceId": "…", "leaseId": "…", "message": "Wall 3 thickness from laser",
  "ops": [ { "opId": "0193…", "entityKind": "element", "entityId": "wall-uuid", "op": "update",
             "path": "/geometry/thickness", "value": 0.14, "clientTs": "…" } ] }
```

| Outcome | Response |
|---|---|
| `parentRev == headRev`, or all ops touch entities/paths untouched since `parentRev` (server rebases) | `200 { "rev": 42, "headRev": 42, "rebased": false|true, "applied": 1, "dependentRecomputes": ["measurement-uuid"] }` |
| All `opId`s already applied | `200` with the original `rev` (idempotent replay) |
| Overlapping edits | `409` `asg-conflict`, body adds `headRev` and `conflicts: [{ opId, entityId, path, yours, theirs: { rev, value, by, at } }]`; nothing from the batch is applied |
| Lease held by another writer (single-writer mode) | `423` `property-locked` with holder and `expiresAt` |
| Op would modify a `user_confirmed`+ element as a pipeline op | `422` `verified-element-protected` |
| Invalid op schema | `422` with pointers |

Client resolves conflicts in the conflict UI, then re-pushes with `parentRev = headRev` (choosing "keep mine"
emits explicit ops). Batches are atomic.

```http
GET /v1/properties/{id}/asg/ops?sinceRev=41&limit=1000
200 { "ops": [...], "fromRev": 42, "toRev": 57, "headRev": 57, "hasMore": false }
410 asg-history-compacted  → { "snapshot": { "rev": 50, "url": "<signed>", "contentHash": "…" } }
```

Other ASG routes: `GET /v1/properties/{id}/asg/snapshot?rev=` (signed URL to canonical `asg/1` JSON),
`GET /v1/properties/{id}/asg/elements?type=wall&levelId=` (current state, paginated),
`GET /v1/properties/{id}/asg/revisions`, `POST /v1/properties/{id}/asg/lease` (acquire/renew, TTL 5 min) and
`DELETE …/lease`, `GET /v1/properties/{id}/asg/proposals`, `GET /v1/asg-proposals/{id}` (diff + QA metrics),
`POST /v1/asg-proposals/{id}/accept { "opIds": [...] | "all" }` → new revision of kind `pipeline_accept`,
`POST /v1/asg-proposals/{id}/reject`.

## 6. Measurements

Measurements are written as `entityKind: "measurement"` ops; these REST routes are a facade that writes ops
server-side (used by web, API keys, MCP).

| Route | Behaviour |
|---|---|
| `GET /v1/properties/{id}/measurements?kind=&sourceClass=&verification=&elementId=` | Full record (`measurement-engine.md` §2) |
| `POST /v1/properties/{id}/measurements` | Body: `kind`, `label`, `inputs`, `constraint`. **The server computes `result` with the measure core**; client-supplied `result` is accepted only from first-party clients with a matching `engine.version` and is re-checked (mismatch → stored with `integrity: "mismatch"` and an alert) |
| `GET/PATCH/DELETE /v1/measurements/{id}` | PATCH of inputs triggers recompute and a history entry |
| `POST /v1/measurements/{id}/recompute` | Re-evaluate against head rev; returns new value and history |
| `POST /v1/properties/{id}/measurements/recompute` | Bulk; returns a job |
| `POST /v1/measurements/{id}/verification` | `{ "reference": { "value": 1.068, "instrument": "…" }, "status": "field_verified", "adopt": false }`; `professionally_verified` requires permission `measurements.verify_professional` |
| `GET /v1/measurements/{id}/history` | |

Response values are SI with `quantity`; `?units=imperial_fractional` adds a `display` block formatted by the
engine rules (never finer than U95). An API that changes a value never accepts a free-form number without
`sourceClass: "manual_entry"`.

## 7. Exports and jobs

```http
POST /v1/properties/{id}/exports
Idempotency-Key: …
{ "format": "dxf", "rev": 57, "templateId": null, "unitSystem": "imperial_fractional",
  "options": { "levels": ["…"], "layers": "ncs" } }
202 { "id": "0193…", "jobId": "0193…", "status": "queued", "creditsQuoted": 0 }

GET /v1/exports/{id}
200 { "id": "…", "format": "dxf", "status": "succeeded", "rev": 57, "revisionHash": "sha256:…",
      "adapter": { "name": "dxf-ezdxf", "version": "0.3.0" }, "engineVersion": "measure-core 0.1.0",
      "validationStatus": "unvalidated", "validatedIn": null,
      "download": { "url": "<signed, 10 min>", "expiresAt": "…" }, "artifactExpiresAt": "2027-03-12T…" }
```

`GET /v1/exports/{id}/download` returns `302` to a fresh signed URL (audited). Expired cached artifacts return
`410 export-expired` with a `regenerate` link (same rev ⇒ same input hash ⇒ idempotent job). Formats requiring
commercial SDKs (e.g. DWG) are listed only when the adapter exists (AGENTS.md rule 4).

Jobs: `GET /v1/jobs/{id}` → `{ id, type, state, stage, progress, attempt, maxAttempts, cancelRequested,
error: { class, code, detail }, metrics: { cpuSeconds, gpuSeconds }, subject, createdAt, startedAt, finishedAt }`.
`POST /v1/jobs/{id}/cancel` → `202` sets `cancel_requested`; workers stop at the next safe point
(infra §4.5); terminal jobs return `409 job-not-cancellable`. Clients poll with backoff or subscribe to
`job.*` webhooks; live progress via a per-property Durable Object channel is optional (infra §4.1).

## 8. Estimates

`GET/POST /v1/orgs/{orgId}/price-books`, `…/price-books/{id}/items`, `GET/POST /v1/orgs/{orgId}/assemblies`;
`GET/POST /v1/projects/{id}/estimates`, `GET/PATCH /v1/estimates/{id}`, `GET/POST/PATCH/DELETE
/v1/estimates/{id}/lines[/{lineId}]`, `POST /v1/estimates/{id}/refresh-quantities` (re-pull from linked
measurements; flags lines whose source changed), `POST /v1/estimates/{id}/send` (creates a share link with
`approve` permission), `POST /v1/estimates/{id}/versions`, `GET/POST /v1/estimates/{id}/change-orders`,
`POST /v1/projects/{id}/invoices`.

Line traceability (response excerpt):

```json
{ "id": "…", "description": "Paint walls, 2 coats", "quantity": "41.250000", "unit": "m2",
  "quantitySource": "measurement", "measurementId": "…", "sourceValue": 41.25, "sourceU95": 0.62,
  "sourceModelRev": 57, "unitPrice": 1450, "lineTotal": 59813, "aiSuggested": false, "conflict": false }
```

`POST /v1/estimates/{id}/ai-draft` (AI gateway): requires the org's `ai_processing_third_party` consent
(`403 consent-required` otherwise); creates lines with `aiSuggested: true`; **quantities always come from
measurements or elements**, never from model output (D-008).

## 9. Share links and client portal

```http
POST /v1/share-links
{ "resource": { "type": "property", "id": "…" }, "permissions": ["view_plan","view_3d","view_measurements"],
  "expiresAt": "2027-01-11T00:00:00Z", "password": null, "maxUses": null, "watermark": true }
201 { "id": "…", "url": "https://app.<domain>/s#t=<token>", "expiresAt": "…" }   // token shown once
```

The token sits in the URL **fragment**, so it is not sent in HTTP requests or logged by servers. The web app posts
it to `POST /v1/public/share-sessions { token, password? }` → a 30-minute share session token limited to the link's
resource and permissions. Max lifetime 90 days; `DELETE /v1/share-links/{id}` revokes immediately; every access is
recorded (`share_link.accessed` audit event). Approvals through a share link: `POST /v1/public/approvals
{ subjectType, subjectId, decision, signerName, signerEmail, contentHash }` — rejected if `contentHash` no longer
matches the current document.

## 10. Scan-to-CAD orders

| Route | Actor | Notes |
|---|---|---|
| `POST /v1/properties/{id}/cad-orders/quote` | customer | `{ deliverables, lod, rush }` → price from area, SLA |
| `POST /v1/properties/{id}/cad-orders` | customer | Idempotency-Key; `paymentMethod: "credits" \| "app_store" \| "invoice"`; pins `rev` + `revisionHash` |
| `GET /v1/cad-orders/{id}` · `GET /v1/orgs/{orgId}/cad-orders` | customer | Status timeline, SLA due |
| `POST /v1/cad-orders/{id}/cancel` | customer | Allowed before `in_progress` |
| `POST /v1/cad-orders/{id}/messages` · `GET …/messages` | both | Clarifications; no personal contact details exchanged |
| `POST /v1/cad-orders/{id}/accept` · `/revision-requests` · `/disputes` | customer | |
| `GET /v1/technician/cad-orders?status=` · `POST /v1/technician/cad-orders/{id}/claim` | technician | Assignment creates a time-boxed data grant |
| `POST /v1/technician/cad-orders/{id}/deliverables` | technician | Upload session for deliverable files |
| `POST /v1/technician/cad-orders/{id}/submit-qa` · `/qa-approve` · `/qa-reject` | technician / QA | QA checklist required |

Transitions follow `database-schema.md` §9; an illegal transition returns `409 invalid-transition`.

## 11. Integrations

| Route | Notes |
|---|---|
| `GET /v1/integrations/providers` | Only providers with a working adapter (AGENTS.md rule 4) |
| `POST /v1/orgs/{orgId}/integrations/{provider}/connect` | Returns `{ authorizeUrl }`; server stores `state` (bound to user + org, 10 min TTL) and PKCE verifier |
| `GET /v1/integrations/callback/{provider}?code=&state=` | Browser redirect target; validates `state`, exchanges code, stores tokens via envelope encryption, redirects to the dashboard (no tokens in the redirect) |
| `GET /v1/orgs/{orgId}/integrations` · `GET/DELETE /v1/integrations/{connectionId}` | DELETE revokes at the provider, purges tokens |
| `POST /v1/integrations/{connectionId}/sync` · `GET …/sync-logs` · `POST …/jobs/{jobId}/retry` | Dead-letter retry from UI |
| `POST /v1/hooks/{provider}` | Inbound; raw-body signature verification, dedupe on delivery id, fast 2xx (integrations §6.7) |

## 12. Outbound webhooks (Standard Webhooks)

`POST /v1/orgs/{orgId}/webhook-endpoints { url, eventTypes }` → secret `whsec_…` shown once;
`POST /v1/webhook-endpoints/{id}/rotate-secret` (old secret valid 24 h; both signatures sent);
`POST …/test`; `GET …/deliveries`; `POST /v1/webhook-deliveries/{id}/replay`.

Signing per Standard Webhooks (integrations §2.18): headers `webhook-id`, `webhook-timestamp`,
`webhook-signature` (`v1,` HMAC-SHA256 over `id.timestamp.body`); retries with exponential backoff and jitter
over ~3 days; `410` from the receiver disables the endpoint. Endpoint URLs must be `https`, resolve to public IPs
(re-checked at send time to prevent SSRF/DNS rebinding), and are delivered from a fixed egress path.

Payloads are **thin**: `{ "type": "export.succeeded", "timestamp": "…", "data": { "id": "…", "orgId": "…",
"object": "export", "propertyId": "…" } }`; the receiver fetches details with its credentials.

Events: `project.created|updated|deleted`, `property.created|updated`, `capture_session.uploaded`,
`asg.revision.created`, `asg.proposal.ready`, `measurement.created|updated|verified`, `media.created`,
`export.succeeded|failed`, `job.succeeded|failed|cancelled`, `estimate.sent|viewed|approved|rejected`,
`change_order.approved`, `invoice.created|paid`, `cad_order.status_changed|delivered`,
`integration.needs_reauth`, `member.added|removed`, `share_link.created|revoked`.

## 13. MCP server

Remote MCP server at `https://mcp.<domain>` built on the public API (integrations §2.19; spec revision
2026-07-28, stateless, verified 2026-12-12 in that research file).

* **Auth:** OAuth 2.1 resource server; publishes Protected Resource Metadata (RFC 9728); validates token
  audience (RFC 8707 `resource`); PKCE required; Client ID Metadata Documents for client identification;
  `403` + `WWW-Authenticate` scope challenge on insufficient scope; tokens never in query strings.
  The authorization server is shared with the public API's OAuth flow (*open issue §15.2*).
* **Tenancy:** a token is bound to one user and one org chosen at consent time; every tool call runs through the
  same RLS-enforced API path.
* **v1 tools (read-first):**

| Tool | Scope | Returns |
|---|---|---|
| `list_projects(query?, status?, cursor?)` | `projects:read` | id, name, status, property ids |
| `get_project(projectId)` | `projects:read` | metadata, properties, latest exports |
| `get_floor_plan(propertyId, levelId?, format: "json"\|"svg_url")` | `asg:read` | levels, spaces with net area (m² + display), walls/openings summary, or a signed SVG URL (10 min) |
| `get_measurements(propertyId, kind?, spaceId?)` | `measurements:read` | value, unit, **u95, sourceClass, verification**, label |
| `get_property_summary(propertyId)` | `properties:read` | areas per space/level, ceiling heights, counts |
| `list_exports(propertyId)` | `exports:read` | format, rev, status, validationStatus |
| `request_export(propertyId, format, rev?)` | `exports:write` | export + job id (idempotent per rev/format); the only write tool in v1 |

Tool descriptions instruct clients to quote measurement values with their uncertainty and source class; tool
results never include raw photos, depth or addresses in v1. Tool annotations mark read-only tools as such.
Every MCP call writes an audit entry with `actor_type = 'oauth_client'`.

## 14. Example: end-to-end capture sync (iOS)

1. `POST /v1/properties/{id}/capture-sessions` (idempotent by session UUID).
2. `POST …/upload-sessions` → background `URLSession` part uploads → `…/complete` per file.
3. `POST /v1/properties/{id}/asg/ops` with the on-device ASG v0 ops (parentRev 0 for a new property).
4. `POST …/commit` → `asg.build` job → webhook/poll → `GET /v1/asg-proposals/{id}` → user accepts →
   `POST …/accept` → client pulls `GET …/asg/ops?sinceRev=`.

## 15. Open issues

1. **Presigned URL scope.** Infra §4.1 says worker URLs are "limited to the job's prefix", but S3-style presigned
   URLs are per object. Either workers request per-object URLs from the control plane, or we use R2 temporary
   scoped credentials (*verify* R2 support). Decide in M4.
2. **OAuth authorization server** for third-party apps and MCP is not chosen (Supabase Auth OAuth-server features
   *to verify* vs a dedicated server). Needed before the public API/MCP launch, not for first-party clients.
3. **Web checkout links in iOS** depend on storefront rules still in flux (`business-model.md` §3.3–3.4); the
   billing routes are web-only and the app hides them where required.
4. **Rate-limit numbers** are placeholders until load tests; Workers limits in infra §3.1.
