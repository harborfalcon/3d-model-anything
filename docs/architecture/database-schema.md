# Database schema

Status: **Draft for M0 review** · Last updated: 2026-12-12
Inputs: `system-design.md`, `spatial-data-model.md`, `measurement-engine.md`, `reconstruction-pipeline.md`,
`docs/research/infrastructure-costs.md` §4.3–4.7, `docs/research/_raw/integrations-horizontal.md` §6,
`docs/research/business-model.md` §3 and §5, `docs/research/legal-and-licensing.md` §4–6.
Related: `api-specification.md`, `security.md`.

Target: **Postgres 16 on Supabase** with PostGIS. DDL below is a sketch: types, keys, constraints and indexes
that matter. Exact column lists are finalized in migrations.

## 1. Conventions

* **IDs:** `uuid`, UUIDv7, generated on the client where offline creation is possible (D-006, infra §4.4).
  Server default `app.uuid_v7()` (SQL function; Postgres 16 has no native v7. `pg_uuidv7` extension: *verify
  availability on Supabase*).
* **Tenant key:** every tenant table has `org_id uuid not null`. (The integrations research uses `tenant_id`;
  we standardize on `org_id`.) Child tables use **composite foreign keys** `(org_id, parent_id) → parent(org_id, id)`
  so a row can never reference a parent in another org, even through a bug in application code.
* **Standard columns** (abbreviated `…std` below): `created_at timestamptz not null default now()`,
  `created_by uuid`, `updated_at timestamptz`, `row_version bigint not null default 1` (optimistic concurrency,
  exposed as `ETag`), `deleted_at timestamptz`, `deleted_by uuid` (tombstone).
* **Units:** SI doubles (`double precision`) for geometry and measurements (D-003). Money is `bigint` minor
  units + `currency char(3)`. Quantities on estimate lines are `numeric(18,6)`.
* **Enums:** Postgres `enum` types only for closed, stable sets (roles, job state). Open sets (element `type`,
  export `format`) are `text` + `check` or a lookup table, so adding a value is not a blocking migration.
* **Schemas:** `public` (tenant data, exposed to RLS-checked access), `app` (helper functions, not exposed),
  `private` (token vault, webhook secrets, idempotency store; never exposed through the Data API),
  `audit` (append-only logs).
* **Soft delete:** user-facing deletes set `deleted_at` (supports "Recently Deleted" and sync tombstones). A
  purge job hard-deletes after the retention window (default 30 days) or immediately on a verified deletion
  request (§12). ASG deletions are ops, not row deletes (§5).

## 2. Identity, organizations, roles

```sql
create type app.org_role as enum ('owner','admin','manager','member','viewer','client_guest');
create type app.platform_role as enum ('support','platform_admin','cad_technician','cad_qa');

create table public.profiles (            -- 1:1 with auth.users (Supabase Auth owns credentials)
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text, avatar_asset_id uuid, locale text default 'en',
  unit_system text not null default 'metric' check (unit_system in ('metric','imperial_fractional','imperial_decimal')),
  last_active_org_id uuid, …std
);

create table public.organizations (
  id uuid primary key, name text not null, slug citext unique,
  kind text not null default 'team' check (kind in ('personal','team','enterprise','vendor')),
  region text not null default 'us',          -- future data residency (system-design §9 #3)
  settings jsonb not null default '{}',       -- privacy defaults, MFA policy, retention, lease mode
  …std
);

create table public.memberships (
  org_id uuid not null references organizations(id), user_id uuid not null references auth.users(id),
  role app.org_role not null, status text not null check (status in ('invited','active','suspended')),
  invited_by uuid, invited_email citext, …std,
  primary key (org_id, user_id)
);
create index on memberships (user_id) where status = 'active';

create table public.project_members (      -- per-project scoping for client_guest and restricted members
  org_id uuid not null, project_id uuid not null, user_id uuid not null,
  role app.org_role not null check (role in ('member','viewer','client_guest')),
  expires_at timestamptz, …std,
  primary key (project_id, user_id), foreign key (org_id, project_id) references projects(org_id, id)
);

create table app.platform_staff (           -- support, platform admins, CAD vendor staff; NOT org members
  user_id uuid primary key references auth.users(id), role app.platform_role not null,
  vendor_org_id uuid references organizations(id),   -- drafting vendor for cad_technician / cad_qa
  mfa_required boolean not null default true, active boolean not null default true, …std
);

create table app.support_access_grants (     -- time-boxed, customer-approved support access
  id uuid primary key, org_id uuid not null, staff_user_id uuid not null,
  scope text not null check (scope in ('metadata','read_all')),
  reason text not null, approved_by uuid,     -- org owner/admin, or null for break-glass
  break_glass boolean not null default false,
  starts_at timestamptz not null, expires_at timestamptz not null check (expires_at <= starts_at + interval '72 hours'),
  revoked_at timestamptz
);

create table public.devices (
  id uuid primary key, user_id uuid not null, model text, os text, app_version text,
  capabilities jsonb,                          -- lidar, roomplan, depth semantics (hardware-compatibility.md)
  push_token_ref text, last_seen_at timestamptz, revoked_at timestamptz, …std
);
```

## 3. Portfolios, projects, properties

```sql
create table public.portfolios (id uuid primary key, org_id uuid not null, name text not null, …std,
  unique (org_id, id));

create table public.properties (
  id uuid primary key, org_id uuid not null, portfolio_id uuid,
  name text not null, address jsonb,                       -- C3 personal data (security.md §2)
  geo_origin geography(Point, 4326),                       -- only with location consent (spatial-data-model §3)
  geo_true_north_rad double precision,
  head_rev bigint not null default 0,                      -- ASG head revision (§5)
  lease_mode text not null default 'single_writer' check (lease_mode in ('single_writer','merge')),
  retention_policy jsonb,                                  -- overrides org default (§12)
  …std, unique (org_id, id),
  foreign key (org_id, portfolio_id) references portfolios(org_id, id)
);
create index on properties (org_id) where deleted_at is null;
create index on properties using gist (geo_origin);

create table public.projects (
  id uuid primary key, org_id uuid not null, name text not null,
  status text not null default 'active' check (status in ('lead','active','on_hold','completed','archived')),
  client jsonb,                                            -- client name/contact (C3)
  workflow_template_id uuid, …std, unique (org_id, id)
);
create table public.project_properties (org_id uuid not null, project_id uuid not null, property_id uuid not null,
  primary key (project_id, property_id),
  foreign key (org_id, project_id) references projects(org_id, id),
  foreign key (org_id, property_id) references properties(org_id, id));
```

**Buildings, levels and spaces are ASG elements** (`type = 'building' | 'level' | 'space'`), not separate tables,
because they are edited through the same op-log as walls (level elevation edits move everything on the level).
Read-only views `buildings_v`, `levels_v`, `spaces_v` project indexed columns (name, elevation, area) for the API.

## 4. Capture sessions, assets, upload sessions

```sql
create table public.capture_sessions (       -- one L0 session (house-capture/5 bundle); immutable once finished
  id uuid primary key,                         -- session UUID from the bundle
  org_id uuid not null, property_id uuid not null, device_id uuid, captured_by uuid,
  bundle_format text not null default 'house-capture/5',
  app_version text, device_model text, os_version text,
  started_at timestamptz, finished_at timestamptz,
  manifest_asset_id uuid,                     -- manifest.json asset
  stats jsonb,                                -- rooms, photo/depth frame counts, drift events
  has_depth boolean not null default false,
  depth_purge_after timestamptz,              -- default: reconstruction success or +30 d (infra §4.6)
  status text not null check (status in ('registered','uploading','uploaded','ingested','failed')),
  …std, foreign key (org_id, property_id) references properties(org_id, id)
);

create type app.storage_tier as enum ('hot','infrequent','archive','deleted');
create table public.assets (                  -- content-addressed blob in R2
  id uuid primary key, org_id uuid not null,
  sha256 bytea not null, size_bytes bigint not null, content_type text,
  r2_bucket text not null, r2_key text not null,  -- org/{orgId}/prop/{propertyId}/{bundle|derived|photos|exports}/{sha256}
  class text not null check (class in ('l0_bundle','l0_depth','l1_mesh','media_original','media_derivative',
                                       'asg_snapshot','export','checkpoint','document')),
  property_id uuid,
  state text not null check (state in ('pending','uploaded','verified','quarantined','archived','purged')),
  tier app.storage_tier not null default 'hot', tier_changed_at timestamptz,
  archive_ref text,                           -- archive tar + offset when tier = archive
  retain_until timestamptz, legal_hold boolean not null default false,
  …std,
  unique (org_id, sha256)                     -- dedupe within an org only; never across orgs (security.md §5)
);
create index on assets (org_id, property_id);
create index on assets (tier, tier_changed_at) where state = 'verified';   -- lifecycle sweeper

create table public.upload_sessions (
  id uuid primary key, org_id uuid not null, property_id uuid not null, capture_session_id uuid,
  created_by uuid not null, device_id uuid,
  status text not null check (status in ('open','committing','committed','expired','aborted')),
  manifest jsonb not null,                    -- [{path, sha256, size, contentType}]
  expires_at timestamptz not null, committed_at timestamptz, …std
);
create table public.upload_files (
  upload_session_id uuid not null references upload_sessions(id), org_id uuid not null,
  asset_id uuid not null, path text not null,
  r2_upload_id text, part_size int not null default 16777216,   -- 16 MiB (infra §4.4)
  part_count int, status text not null check (status in ('skipped_existing','uploading','completed','verified','failed')),
  primary key (upload_session_id, path)
);
```

Part ETags live on the device and in R2 (`ListParts`); the server does not mirror per-part rows.
A nightly sweeper aborts R2 multipart uploads and `upload_sessions` older than 7 days (infra §4.4).

## 5. ASG: element rows, op-log, revisions, snapshots, proposals

The op-log is the source of truth (D-006). Current-state tables are **materialized in the same transaction**
that appends ops, so queries never replay logs.

```sql
create table public.asg_revisions (
  org_id uuid not null, property_id uuid not null, rev bigint not null,
  parent_rev bigint not null, author_id uuid, device_id uuid,
  kind text not null check (kind in ('user','pipeline_accept','import','merge','restore')),
  message text, op_count int not null, content_hash bytea,     -- hash of canonical asg/1 state after rev
  created_at timestamptz not null default now(),
  primary key (property_id, rev)
);

create table public.asg_ops (                 -- append-only
  op_id uuid primary key,                     -- client UUIDv7: natural idempotency key for push
  org_id uuid not null, property_id uuid not null, rev bigint not null,
  seq int not null,                           -- order within revision
  entity_kind text not null check (entity_kind in ('element','edge','measurement','annotation')),
  entity_id uuid not null,
  op text not null check (op in ('create','update','delete','move','regenerate')),
  path text, payload jsonb not null, schema_version text not null default 'asg/1',
  actor text not null, client_ts timestamptz, server_ts timestamptz not null default now(),
  foreign key (property_id, rev) references asg_revisions(property_id, rev)
);
create index on asg_ops (property_id, rev, seq);
create index on asg_ops (property_id, entity_id, rev);

create table public.asg_elements (            -- current state, one row per element (incl. building/level/space)
  id uuid primary key, org_id uuid not null, property_id uuid not null,
  type text not null,                         -- wall, opening, slab, ceiling, stair, column, beam, object,
                                              -- mep_item, space, zone, level, building, wall_junction, run
  level_id uuid, space_ids uuid[] not null default '{}',
  name text, geometry jsonb not null, attributes jsonb not null default '{}',
  classification jsonb, provenance jsonb not null, quality jsonb not null,
  method text generated always as (provenance->>'method') stored,
  verification text generated always as (quality->>'verification') stored,
  pipeline_version text,
  footprint geometry(Geometry, 0),            -- 2D plan footprint in site XZ (SRID 0 = local engineering frame)
  bbox_min double precision[3], bbox_max double precision[3],
  elevation double precision,                 -- levels: level elevation; others: base elevation
  area_m2 double precision,                   -- spaces/slabs: cached net area from measure core (display only)
  rev bigint not null, deleted_rev bigint,    -- tombstone: element deleted at deleted_rev
  foreign key (org_id, property_id) references properties(org_id, id)
);
create index on asg_elements (property_id, type) where deleted_rev is null;
create index on asg_elements (property_id, level_id) where deleted_rev is null;
create index on asg_elements using gist (footprint);
create index on asg_elements using gin (attributes jsonb_path_ops);

create table public.asg_edges (               -- typed relationships (spatial-data-model §4.4)
  id uuid primary key, org_id uuid not null, property_id uuid not null,
  kind text not null check (kind in ('hosts','bounds','connects','contains','adjacent','supersedes','derived_from')),
  from_id uuid not null, to_id uuid not null, attrs jsonb, rev bigint not null, deleted_rev bigint
);
create index on asg_edges (property_id, from_id); create index on asg_edges (property_id, to_id);

create table public.asg_snapshots (           -- full canonical asg/1 JSON in R2, every N revisions
  property_id uuid not null, rev bigint not null, org_id uuid not null,
  asset_id uuid not null, content_hash bytea not null, created_at timestamptz default now(),
  primary key (property_id, rev)
);

create table public.asg_proposals (           -- pipeline output vs a base rev; never mutates history
  id uuid primary key, org_id uuid not null, property_id uuid not null, job_id uuid,
  base_rev bigint not null, pipeline_version text not null,
  ops_asset_id uuid not null,                 -- proposed ops (jsonl) in R2
  diff_summary jsonb, qa_metrics jsonb,       -- residuals, coverage, plane RMS (reconstruction-pipeline §5)
  conflicts jsonb,                            -- ops touching user_confirmed+ elements
  status text not null check (status in ('ready','partially_accepted','accepted','rejected','stale')),
  resolved_rev bigint, …std
);

create table public.property_leases (         -- single-writer lease (D-007)
  property_id uuid primary key, org_id uuid not null,
  holder_user_id uuid not null, holder_device_id uuid, holder_session text,
  acquired_at timestamptz not null, expires_at timestamptz not null
);
```

**Push algorithm** (`api-specification.md` §5): `select … from properties where id=$1 for update` → if
`parentRev = head_rev` append; else load ops since `parentRev`, rebase element-disjoint ops, return conflicts for
overlapping `(entity_id, path)` → insert revision + ops → apply to `asg_elements/asg_edges/measurements/annotations`
→ bump `head_rev` → enqueue snapshot every 50 revisions and `measurement.recompute` for dependents. Duplicate
`op_id` → treat batch as already applied (idempotent replay).

## 6. Measurements

Full record per `measurement-engine.md` §2. Measurements are L3 entities written through the op-log
(`entity_kind='measurement'`) so offline edits sync the same way; this table is their current state.

```sql
create table public.measurements (
  id uuid primary key, org_id uuid not null, property_id uuid not null, project_id uuid,
  kind text not null, label text, notes text,
  inputs jsonb not null,                      -- primitives incl. source, snap, sigma
  constraint_kind text,
  value double precision,                     -- SI
  quantity text not null check (quantity in ('length','area','volume','angle','ratio')),
  u95 double precision, u95_null_reason text,
  components jsonb, warnings text[] not null default '{}',
  source_class text not null check (source_class in ('sensor_derived','geometry_derived','ai_inferred',
                    'manual_entry','external_device','professionally_verified')),
  engine_version text not null, engine_platform text not null, model_rev bigint not null,
  device jsonb,
  verification_status text not null default 'unverified' check (verification_status in
                    ('unverified','user_confirmed','field_verified','professionally_verified')),
  verification jsonb,                         -- reference value, instrument, by, at, delta
  element_ids uuid[] not null default '{}',   -- dependencies extracted from inputs (for recompute fan-out)
  display jsonb,
  integrity text not null default 'ok' check (integrity in ('ok','stale','mismatch')),
  rev bigint not null, deleted_rev bigint, …std,
  foreign key (org_id, property_id) references properties(org_id, id)
);
create index on measurements (property_id) where deleted_rev is null;
create index on measurements using gin (element_ids);

create table public.measurement_history (     -- append-only; mirrors record.history[]
  measurement_id uuid not null, org_id uuid not null, rev bigint not null,
  changed_by text not null, changed_at timestamptz not null default now(),
  change text not null, previous_value double precision, previous_u95 double precision,
  previous_source_class text, previous_verification jsonb,
  primary key (measurement_id, rev)
);
```

`integrity = 'mismatch'` is set when the server re-evaluation (system-design §5.2) differs from the stored value
beyond the golden-vector tolerance (1e-9 m); `'stale'` when a referenced element changed and recompute is pending.
Display precision rules are applied at render time, never stored in `value`.

## 7. Media, annotations, field workflows

```sql
create table public.media (
  id uuid primary key, org_id uuid not null, project_id uuid, property_id uuid,
  kind text not null check (kind in ('photo','video','voice','document','scan_photo')),
  original_asset_id uuid not null,            -- immutable; edits create derivatives
  captured_at timestamptz, captured_by uuid, device_id uuid,
  pose jsonb, space_id uuid, element_id uuid, plan_pos double precision[2],
  exif_gps_stripped boolean not null default true,
  gps geography(Point, 4326),                 -- only if project location opt-in
  redaction jsonb,                            -- {mode:'on_device', version, faces:n, text_regions:n} if redacted pre-upload
  caption text, tags text[], ai_tags jsonb,   -- ai_tags labelled with model + consent ref
  transcript_media_id uuid, …std
);
create index on media (org_id, project_id, captured_at desc) where deleted_at is null;
create table public.media_derivatives (
  media_id uuid not null references media(id), org_id uuid not null,
  kind text not null check (kind in ('thumbnail','preview','web','redacted','transcript','markup_render')),
  asset_id uuid not null, generator_version text, created_at timestamptz default now(),
  primary key (media_id, kind)
);

create table public.annotations (             -- issues/punch items, notes, markups (op-log entity_kind 'annotation')
  id uuid primary key, org_id uuid not null, project_id uuid, property_id uuid,
  kind text not null check (kind in ('issue','note','markup')),
  anchor jsonb,                               -- {position|elementId|mediaId|planView}
  title text, body text, severity text, status text, assignee_id uuid, due_at timestamptz,
  vector jsonb,                               -- markup strokes
  rev bigint, deleted_rev bigint, …std
);
create table public.tasks (id uuid primary key, org_id uuid not null, project_id uuid not null,
  annotation_id uuid, title text not null, status text not null, assignee_id uuid, due_at timestamptz, …std);
create table public.checklist_templates (id uuid primary key, org_id uuid not null, name text, version int,
  items jsonb not null, …std);                -- also used for inspection templates
create table public.checklist_runs (id uuid primary key, org_id uuid not null, project_id uuid not null,
  template_id uuid not null, template_version int not null,
  kind text not null check (kind in ('checklist','inspection')),
  status text not null check (status in ('in_progress','completed','signed')),
  responses jsonb not null default '{}',      -- itemId → {value, mediaIds, annotationIds, by, at}
  signed_by uuid, signed_at timestamptz, content_hash bytea, …std);
```

## 8. Estimates, change orders, approvals, invoices

```sql
create table public.price_books (id uuid primary key, org_id uuid not null, name text, currency char(3) not null,
  region text, effective_from date, …std);
create table public.price_book_items (id uuid primary key, org_id uuid not null, price_book_id uuid not null,
  code text, name text not null, unit text not null,            -- m, m2, m3, ea, h (SI canonical; display converts)
  material_cost bigint, labor_cost bigint, labor_hours numeric(10,3), markup_bp int, tax_code text, …std);
create table public.assemblies (id uuid primary key, org_id uuid not null, name text not null,
  driver_quantity text not null,              -- e.g. 'wall_area_net', 'floor_area_net', 'perimeter'
  items jsonb not null,                       -- [{priceBookItemId, factor, wastePct}]
  …std);

create table public.estimates (
  id uuid primary key, org_id uuid not null, project_id uuid not null, property_id uuid,
  number text, version int not null default 1, supersedes_id uuid,
  status text not null check (status in ('draft','sent','viewed','approved','rejected','superseded','void')),
  currency char(3) not null, price_book_id uuid, model_rev bigint,   -- ASG rev the quantities came from
  subtotal bigint, tax bigint, total bigint, terms text,
  ai_drafted boolean not null default false, ai_consent_id uuid, …std
);
create table public.estimate_lines (
  id uuid primary key, org_id uuid not null, estimate_id uuid not null, position int not null,
  description text not null,
  quantity numeric(18,6) not null, unit text not null,
  quantity_source text not null check (quantity_source in ('measurement','element','assembly','manual')),
  measurement_id uuid, element_ids uuid[], assembly_id uuid,
  source_value double precision, source_u95 double precision, source_model_rev bigint,  -- traceability snapshot
  waste_pct numeric(6,3), unit_price bigint not null, line_total bigint not null,
  ai_suggested boolean not null default false,
  conflict boolean not null default false,    -- set when source measurement changed after the line was priced
  …std
);
create index on estimate_lines (estimate_id, position);
create index on estimate_lines (measurement_id) where measurement_id is not null;

create table public.change_orders (id uuid primary key, org_id uuid not null, estimate_id uuid not null,
  number text, reason text, delta_total bigint, lines jsonb, status text, …std);

create table public.approvals (               -- client sign-off; fixes audit debt #6 (no content hash)
  id uuid primary key, org_id uuid not null,
  subject_type text not null check (subject_type in ('estimate','change_order','checklist_run','plan_revision','cad_delivery')),
  subject_id uuid not null, subject_content_hash bytea not null,   -- hash of the rendered document approved
  decision text not null check (decision in ('approved','rejected')),
  signer_name text, signer_email citext, signer_user_id uuid, share_link_id uuid,
  signature_asset_id uuid, ip inet, user_agent text, decided_at timestamptz not null default now()
);                                            -- insert-only (no update/delete grants)

create table public.invoices (id uuid primary key, org_id uuid not null, project_id uuid not null,
  estimate_id uuid, number text, status text check (status in ('draft','issued','paid','void','overdue')),
  currency char(3), total bigint, due_at date, paid_at timestamptz, …std);   -- external refs via external_id_map
```

## 9. Exports and Scan-to-CAD orders

```sql
create table public.exports (
  id uuid primary key, org_id uuid not null, property_id uuid not null, project_id uuid,
  format text not null,                       -- dxf, dwg, ifc4, gltf, glb, usdz, svg, pdf, csv, xlsx, e57, las …
  template_id uuid, options jsonb, unit_system text,
  model_rev bigint not null, revision_hash bytea not null,   -- asg_revisions.content_hash of model_rev
  adapter_name text not null, adapter_version text not null, engine_version text,
  job_id uuid, status text not null check (status in ('queued','running','succeeded','failed','cancelled','expired')),
  validation_status text not null default 'unvalidated' check (validation_status in ('unvalidated','validated','failed_validation')),
  validated_in text,                          -- e.g. 'AutoCAD 2027' (system-design §5.3)
  artifact_asset_id uuid, artifact_expires_at timestamptz,   -- cached exports 90 d, regenerable (infra §4.6)
  requested_by uuid, credits_charged int, …std
);
create index on exports (org_id, property_id, created_at desc);

create table public.cad_orders (
  id uuid primary key, org_id uuid not null, property_id uuid not null, project_id uuid,
  deliverables text[] not null,               -- dwg_2d, rvt, skp, ifc …
  lod text, area_m2 double precision, rush boolean default false,
  model_rev bigint not null, revision_hash bytea not null,
  status text not null check (status in ('draft','quoted','confirmed','queued','assigned','in_progress',
          'qa_review','revision_requested','delivered','accepted','disputed','cancelled','closed')),
  price bigint, currency char(3), payment_ref jsonb,         -- IAP transaction / invoice / credits ledger id
  vendor_org_id uuid, technician_id uuid, qa_reviewer_id uuid,
  sla_due_at timestamptz, sla_breached_at timestamptz,      -- set by the SLA job (see below)
  revision_count int not null default 0, qa_checklist jsonb, deliverable_export_ids uuid[],
  customer_notes text, …std
);
```

SLA breach cannot be a generated column (it depends on `now()`): a scheduled job sets `sla_breached_at` for open
orders past `sla_due_at` and alerts operations; the view `cad_orders_v` exposes `sla_breached`. Status transitions are enforced by `app.cad_order_transition()`
(allowed-edge table) and every transition writes `audit.audit_log`. Technicians access data only via
`cad_order_assignments(order_id, staff_user_id, granted_at, expires_at, revoked_at)`; RLS on L0/L1/ASG reads for
staff checks an active assignment (`security.md` §6).

## 10. Jobs

```sql
create type app.job_state as enum ('queued','running','checkpointed','succeeded','failed','cancelled','dead_lettered');
create table public.jobs (
  id uuid primary key, org_id uuid not null,
  type text not null,                         -- asg.build, recon.fuse, register.sessions, export.render,
                                              -- media.derive, asset.verify, measure.recompute, data.export,
                                              -- data.purge, integration.sync, cad.package …
  subject_type text, subject_id uuid, property_id uuid,
  idempotency_key text not null, input_hash bytea not null, params jsonb not null,
  state app.job_state not null default 'queued', stage text, progress real,
  attempt int not null default 0, max_attempts int not null default 3,
  next_run_at timestamptz, heartbeat_at timestamptz, lease_until timestamptz, worker_id text,
  checkpoint_key text, cancel_requested boolean not null default false,
  priority smallint not null default 100, pipeline_version text,
  error_class text check (error_class in ('retryable','terminal','cancelled')), error_detail text,
  metrics jsonb,                              -- cpu_s, gpu_s, gpu_type, bytes_in/out, qa metrics
  requested_by uuid, created_at timestamptz default now(), started_at timestamptz, finished_at timestamptz,
  unique (org_id, type, idempotency_key)
);
create index on jobs (state, priority, next_run_at) where state in ('queued','checkpointed');
create index on jobs (org_id, subject_type, subject_id);
create index on jobs (heartbeat_at) where state = 'running';      -- stale-heartbeat reaper
```

Postgres is the job source of truth; Cloudflare Queues carry only job IDs (infra §4.5). Under ~1k users a
`FOR UPDATE SKIP LOCKED` claim on this table is the queue. `job_events` (append-only, monthly partitions) records
transitions for dashboards.

## 11. Integrations, webhooks, API keys

Per `integrations-horizontal.md` §6.2, renamed `tenant_id → org_id`:

```sql
public.integration_connections (id, org_id, provider, external_account_id, status, scopes text[], created_by,
  last_success_at, last_error_at, error_count, …std, unique (org_id, provider, external_account_id))
private.integration_tokens (connection_id pk, org_id, ciphertext bytea, nonce bytea, wrapped_dek bytea,
  kms_key_id text, key_version int, access_expires_at, refresh_expires_at, rotated_at)
public.external_id_map (org_id, provider, connection_id, local_type, local_id, external_type, external_id,
  external_version, last_synced_hash, updated_at,
  unique (connection_id, local_type, local_id), unique (connection_id, external_type, external_id))
public.sync_jobs (id, org_id, connection_id, operation, payload_ref, idempotency_key, status, attempt,
  next_run_at, last_error_class, last_error_detail, locked_by, locked_until, unique (connection_id, idempotency_key))
audit.sync_log (… , at timestamptz)               -- partitioned by month, redacted summaries only
private.webhook_inbox (id, provider, connection_id, delivery_id, received_at, signature_ok, raw_body_enc bytea,
  purge_after, processed_at, error, unique (provider, delivery_id))
public.webhook_endpoints (id, org_id, url, event_types text[], status, failure_count, disabled_at, …std)
private.webhook_secrets (endpoint_id, secret_enc bytea, wrapped_dek, kms_key_id, created_at, retired_at)  -- ≥1 active for rotation
audit.webhook_deliveries (id, org_id, endpoint_id, event_id, event_type, attempt, http_status,
  latency_ms, next_attempt_at, at)                -- partitioned by month
public.api_keys (id, org_id, name, prefix text unique, secret_hash bytea, scopes text[], created_by,
  last_used_at, expires_at, revoked_at)           -- store hash only; show secret once
```

`private.*` tables have no grants to `authenticated` or `anon`; only the `token_service` role reads them.

## 12. Billing, consents, deletion, flags, share links

```sql
public.plans (id text pk, name, interval, seat_min int, included_credits int, limits jsonb, active bool)
public.subscriptions (id, org_id, plan_id, source text check (source in ('app_store','stripe','invoice')),
  external_ref text, status text, seats int, current_period_start, current_period_end, cancel_at, …std,
  unique (source, external_ref))
public.credit_ledger (                           -- append-only; balance = sum(delta) of unexpired rows
  id uuid pk, org_id uuid not null, user_id uuid,
  delta int not null, reason text not null check (reason in ('iap_purchase','web_purchase','plan_grant',
    'consumption','refund','adjustment','expiry')),
  source_ref text, job_id uuid, export_id uuid, cad_order_id uuid,
  expires_at timestamptz,                         -- MUST be null for IAP-purchased credits (App Review 3.1.1)
  idempotency_key text not null, created_at timestamptz default now(),
  unique (org_id, idempotency_key),
  check (reason <> 'iap_purchase' or expires_at is null))
public.usage_meters (org_id, meter text, period date, quantity numeric, primary key (org_id, meter, period))
                                                 -- storage_gb_day, gpu_seconds, cpu_seconds, ai_tokens_in/out, exports

public.consents (id, user_id, org_id, kind text check (kind in ('ai_processing_third_party','ai_training',
  'location_capture','marketing_email','product_analytics')),
  scope text check (scope in ('user','org','project')), scope_id uuid, granted boolean not null,
  policy_version text not null, source text, ip inet, created_at)       -- append-only; latest row wins
create view public.current_consents as select distinct on (user_id, org_id, kind, scope_id) * from consents
  order by user_id, org_id, kind, scope_id, created_at desc;

public.data_deletion_requests (id, org_id, requested_by, subject_type text check (subject_type in
  ('account','organization','project','property','media','capture_session')), subject_id,
  status text check (status in ('received','verifying','scheduled','in_progress','completed','rejected')),
  grace_until timestamptz, steps jsonb,           -- db_rows, r2_objects, archive, integrations_revoked, siwa_revoked
  backup_purge_by date, completed_at, evidence jsonb)

public.retention_policies (org_id, property_id null, data_class text, keep_days int, action text)  -- §4.6 tiers

public.feature_flags (key text pk, description, default_value jsonb, rules jsonb, owner text, expires_on date)
public.feature_flag_overrides (key, org_id, user_id, value jsonb, primary key (key, org_id, user_id))

public.share_links (id uuid pk, org_id, token_hash bytea unique, resource_type text, resource_id uuid,
  permissions text[] not null,                    -- view_plan, view_3d, view_photos, view_measurements,
                                                  -- download_exports, comment, approve
  expires_at timestamptz not null, password_hash text, max_uses int, use_count int default 0,
  watermark boolean default true, revoked_at timestamptz, last_accessed_at, …std,
  check (expires_at <= created_at + interval '90 days'))
```

## 13. Audit log (append-only)

```sql
create table audit.audit_log (
  id uuid not null, at timestamptz not null default now(), org_id uuid,
  actor_type text not null check (actor_type in ('user','api_key','oauth_client','system','support','platform_admin','technician','share_link')),
  actor_id text, action text not null,        -- e.g. member.role_changed, export.downloaded, support.grant_used
  target_type text, target_id text, request_id text, ip inet, user_agent text,
  metadata jsonb,                             -- redacted; never tokens, never content
  prev_hash bytea, hash bytea,                -- per-org hash chain for tamper evidence
  primary key (at, id)
) partition by range (at);
revoke update, delete, truncate on audit.audit_log from public, authenticated, service_role;
```

Inserts go through `audit.append(...)` (security definer). Monthly partitions created ahead by a scheduled job
(`pg_partman` if available on Supabase — *verify*; otherwise a cron function). Retention: 13 months in Postgres,
then partitions are exported to an R2 audit bucket and detached. Same partitioning for `audit.sync_log`,
`audit.webhook_deliveries` and `job_events`.

## 14. Row-level security

Every table in `public` has RLS **enabled and forced**. A CI query fails the build if any table lacks it or has no
policy (`security.md` §7).

```sql
create function app.org_role(p_org uuid) returns app.org_role
  language sql stable security definer set search_path = '' as $$
  select m.role from public.memberships m
  where m.org_id = p_org and m.user_id = (select auth.uid()) and m.status = 'active' $$;

create function app.has_perm(p_org uuid, p_perm text) returns boolean
  language sql stable security definer set search_path = '' as $$
  select exists (select 1 from app.role_permissions rp
                 where rp.role = app.org_role(p_org) and rp.perm = p_perm) $$;

create function app.can_see_project(p_org uuid, p_project uuid) returns boolean ...
  -- true for owner/admin/manager/member/viewer of org; for client_guest only via project_members (unexpired)

-- Pattern A: org-scoped table (portfolios, price_books, webhook_endpoints …)
create policy sel on public.price_books for select to authenticated
  using (app.has_perm(org_id, 'estimates.read') and deleted_at is null);
create policy ins on public.price_books for insert to authenticated
  with check (app.has_perm(org_id, 'estimates.write'));
create policy upd on public.price_books for update to authenticated
  using (app.has_perm(org_id, 'estimates.write')) with check (app.has_perm(org_id, 'estimates.write'));
-- no delete policy: deletes are soft (update deleted_at) or done by the purge job role

-- Pattern B: project/property-scoped (media, measurements, asg_*, estimates …)
create policy sel on public.media for select to authenticated
  using (app.can_see_project(org_id, project_id) and deleted_at is null);

-- Pattern C: worker role (CPU/GPU jobs): org pinned per transaction, never bypassrls
create policy worker_rw on public.asg_elements for all to worker
  using (org_id = current_setting('app.org_id')::uuid)
  with check (org_id = current_setting('app.org_id')::uuid);

-- Pattern D: platform staff — only with an active grant or CAD assignment
create policy staff_sel on public.asg_elements for select to authenticated
  using (app.staff_can_read(org_id, property_id));   -- checks support_access_grants / cad_order_assignments
```

* Use `(select auth.uid())` inside policies so it is evaluated once per statement (Supabase RLS performance
  guidance — *verify current docs*). Index every `org_id`, `project_id`, `property_id` used in policies.
* Role permissions live in `app.role_permissions(role, perm)` seeded from the matrix in `security.md` §6.
* `service_role` (BYPASSRLS) is used only by migrations, the deletion executor and billing webhooks in the
  control plane; never in the edge API or workers (infra §4.3).
* Edge API connects with the user's JWT so RLS applies (Supabase Data API, or a pooled direct connection that
  sets `request.jwt.claims` per transaction — choose in M4, *verify* Hyperdrive/pooler behaviour).

## 15. Migrations

* Supabase CLI migrations (`supabase/migrations/*.sql`), forward-only, reviewed like code; generated TS types
  for the API and Pydantic models for workers.
* **Expand → migrate → contract**: add nullable column/table, dual-write, backfill in a `jobs` batch, switch
  reads, drop in a later release. No destructive change in the same release as the code that stops using it.
* Index builds `concurrently`; constraint additions `not valid` then `validate constraint`.
* Every migration PR runs: RLS lint (§14), pgTAP isolation tests (*verify pgTAP on Supabase*), a seeded two-org
  fixture, and `supabase db diff` against staging.
* ASG and op payloads carry `schema_version`; old ops are **upcast on read** by versioned functions in the
  measure/geometry core, never rewritten in place.

## 16. On-device SwiftData mirror (iOS)

SwiftData indexes records for UI and offline work; geometry stays in files (`spatial-data-model.md` §6).

| SwiftData entity | Mirrors | Notes |
|---|---|---|
| `OrgRef`, `MemberRef` | organizations, memberships | Cached for role-aware UI; server is authoritative |
| `Project` (existing), `PropertyRef` | projects, properties | Existing `Project.siteID` → property folder |
| `CaptureSessionRef` | capture_sessions | Points to the L0 folder; upload state |
| `UploadTask` | upload_sessions/upload_files | `uploadId`, part size, completed part ETags (infra §4.4) |
| `SyncCursor` | properties.head_rev | Last pulled rev per property; lease info |
| `OutboxOp` | asg_ops / REST mutations | UUIDv7 op/idempotency key, retry count |
| `MeasurementRecord` | measurements | Full record JSON + indexed kind/label/verification |
| `MediaItem` | media, media_derivatives | Local file URLs; redaction state |
| `Issue`, `TaskItem`, `ChecklistRun` | annotations, tasks, checklist_runs | |
| `EstimateDraft` | estimates, estimate_lines | Conflict flag on server divergence |
| `Approval` (existing) | approvals | Add content hash before sync |
| `Sketch`, `BoardItem` (existing) | — (local only for now) | Decide sync in M3 |

## 17. Open issues

1. **Org claim in JWT vs membership lookup.** Infra §4.3 suggests RLS from JWT claims (`org_id`, `role`). Users
   can belong to several orgs, so this doc uses a membership lookup function instead. Revisit only if profiling
   shows RLS cost; a custom access-token hook could add an `orgs` claim (*verify* Supabase hook behaviour).
2. **Conflict semantics differ:** infra §4.4 says "last-writer-wins per field" for offline mutations, while
   `spatial-data-model.md` §5 requires conflict UI for overlapping ASG edits. Proposed: op-log + conflicts for
   ASG/measurements/annotations; LWW (with `row_version`) only for simple metadata (project name, tags);
   estimates use the conflict flag.
3. **Partitioning `asg_ops`** is deferred; revisit at ~100M rows (hash by `property_id`).
4. **Depth bundles contain RGB frames** (`DepthRecorder` stores 640×480 JPEGs with depth, `open-source-audit.md` §3).
   On-device redaction (`security.md` §10) must cover them too, or depth upload must be blocked when redaction is on.
5. Spatial queries use SRID 0 site-frame footprints; geo queries across properties use only `geo_origin`.
