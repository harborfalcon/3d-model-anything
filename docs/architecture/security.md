# Security and privacy architecture

Status: **Draft for M0 review** · Last updated: 2026-12-12
Inputs: `system-design.md` §6, `database-schema.md`, `api-specification.md`,
`docs/research/infrastructure-costs.md` §4.3, §4.7, `docs/research/_raw/integrations-horizontal.md` §6.3–6.10,
`docs/research/open-source-audit.md` §2 and §6, `docs/research/legal-and-licensing.md` §4–7.

**Claims rule.** Nothing in this document is a certification or compliance claim. Archisign does not claim
SOC 2, ISO 27001 or "GDPR compliant" status until an audit report exists (`legal-and-licensing.md` §7.4).
Vendor capabilities marked *verify* have not been confirmed in our research.

## 1. Assets and trust boundaries

| Asset | Where | Why it matters |
|---|---|---|
| L0 evidence: RoomPlan data, LiDAR meshes, posed photos, depth + RGB frames, ARWorldMaps | Device, R2 | Interior of private homes and businesses; faces, documents, screens, layout of valuables |
| Media: site photos, video, voice notes, documents | Device, R2 | Same, plus client documents |
| ASG, measurements, plans, exports | Postgres, R2 | Customer work product; integrity matters (estimates, permits, liability) |
| Client/contact data, addresses, GPS | Postgres | Personal data; links a scan to a location |
| Estimates, price books, invoices | Postgres | Commercially confidential |
| Credentials: sessions, API keys, OAuth tokens to customers' QuickBooks/Drive/etc., webhook secrets | Keychain, `private.*`, vault | Account takeover and lateral access into customers' other systems |
| Audit log | `audit.*` | Evidence for incidents and disputes |

Trust boundaries: device ↔ edge API; edge API ↔ Postgres/R2/Queues; workers ↔ R2/Postgres; integrations
service ↔ third-party APIs; AI gateway ↔ AI providers; admin/support tools ↔ production; CAD vendors ↔ order data.

## 2. Data classification

| Class | Examples | Handling |
|---|---|---|
| **C4 Secret** | OAuth tokens, API key secrets, webhook secrets, KMS-wrapped DEKs, service keys | Envelope-encrypted or hash-only; never logged; `private` schema / vault only |
| **C3 Sensitive personal** | Scans, photos, depth, world maps, voice, documents, GPS/geo origin, client names/addresses, signatures | Private by default; signed URLs only; redaction options; retention limits; AI only with consent; offshore access only via CAD assignment |
| **C2 Confidential** | Estimates, price books, ASG/measurements without media, exports, audit log | Tenant-isolated; signed URLs; exportable by owner |
| **C1 Internal** | Aggregated metrics, job metrics without content, feature flags | Staff access |
| **C0 Public** | Marketing site, public docs, OpenAPI spec | — |

Scans are treated as personal data by default (`legal-and-licensing.md` §4.1). Logs, traces and Sentry events
may contain only C1 data plus IDs; SDK scrubbing rules strip request bodies, query strings and headers by default.

## 3. Threat model (STRIDE)

| Component | Spoofing | Tampering | Repudiation | Information disclosure | Denial of service | Elevation of privilege |
|---|---|---|---|---|---|---|
| **iOS device** | Stolen session → Keychain `ThisDeviceOnly`, server-side device revocation | Modified app sends crafted ops/values → server validates schemas, recomputes measurements, enforces authZ; client is untrusted | Ops carry actor + device + UUIDv7; audit log | Lost/stolen phone → iOS file protection, no `UIFileSharingEnabled` in product build, world maps excluded from default share | Huge uploads → quotas, per-user presign limits | Jailbroken device bypassing UI gating → irrelevant; all gates are server-side |
| **Edge API (Workers)** | Forged JWT → verify signature/issuer/audience/expiry against Supabase JWKS (*verify key-rotation behaviour*) | Request tampering → schema validation from OpenAPI; `If-Match`; idempotency hashes | Request IDs, audit events for privileged actions | IDOR → RLS under the user's JWT plus explicit authZ; problem+json without internals | Rate limits (`api-specification.md` §2.7); Cloudflare DDoS protection | Mass assignment of `org_id`/`role` → server sets tenant columns, composite FKs |
| **Postgres** | Leaked DB credentials → no direct public access for app roles, rotated secrets | Direct row edits → RLS forced, append-only audit with hash chain | Audit triggers on role/permission tables | Missing RLS on a new table → CI lint fails the build; tenant isolation tests | Expensive queries → statement timeouts per role, pagination limits | `service_role` misuse → only in control plane, never in Workers or GPU workers |
| **Object storage (R2)** | — | Object overwrite → content-addressed keys; assets verified by SHA-256 | Download audit for originals and exports | Public bucket or leaked URL → no public buckets, signed URLs ≤15 min (uploads ≤1 h), org-prefixed keys, no cross-org dedupe (prevents "does this file exist" probing) | Storage abuse → quotas, multipart sweeper | Presign for another org's key → presigner derives key from DB row, never from client path |
| **Workers (CPU/GPU)** | Fake worker claims jobs → workers authenticate with per-environment credentials; queue messages carry only job IDs | Malicious bundle (zip slip, decompression bombs, malformed PLY/USDZ) → parsers in sandboxed containers, size/ratio limits, path checks (existing import hardening, audit §4) | Job events log inputs hash + pipeline version | Cross-tenant leakage via shared disk/cache → one job per container, ephemeral disk wiped, no shared caches (infra §4.3) | Poison jobs → max 3 attempts, DLQ, per-org concurrency caps | Code execution from file parsers → non-root, no egress except R2/API/provider allowlist, read-only root FS |
| **Integrations service** | Forged inbound webhooks → raw-body signature verification, ±5 min timestamp window, dedupe | OAuth `state` CSRF → state bound to user+org, PKCE | `sync_log` (redacted) | Token theft → envelope encryption (§4.3), decryption only in token service, never logged | Provider rate limits → per-provider token buckets, backoff with jitter (integrations §6.5, §6.8) | Over-broad scopes → least-privilege scopes (e.g. Drive `drive.file`, Dropbox App Folder; integrations §6.10) |
| **Admin / support** | Phished staff → phishing-resistant MFA (passkeys/security keys) mandatory | Admin edits customer data → admin tools are read-mostly; writes via audited runbooks | Every staff action audited with reason | Standing access to tenant data → none; time-boxed grants approved by the customer, break-glass audited and reviewed | — | Separate admin app and policy (system-design §3.2); IP allow-list option |
| **AI gateway** | — | Prompt injection via document/photo text → model output is never executed as an action, never a measurement value (D-008); tool use limited to read APIs | Prompt metadata logged (model, tokens, purpose, consent ref) | Sending C3 data without consent → consent check per call; zero-retention providers; redaction | Cost blow-up → per-org token budgets, metering | Model output writing data → outputs are proposals labelled `ai_suggested` requiring user acceptance |
| **CAD vendor / technicians** | Shared accounts → named accounts, MFA enforced | Altered deliverables → QA review, deliverables hashed | Assignment + access audit | Bulk download of customer homes → access only to assigned orders, time-boxed, watermarking, no originals beyond what the order needs | — | Technician accessing other orders → RLS checks active `cad_order_assignments` |

## 4. Encryption

### 4.1 In transit

* TLS 1.2+ everywhere (TLS 1.3 preferred); HSTS on web origins. App Transport Security enabled with **no
  exceptions** in the iOS app.
* Postgres connections require TLS; worker → R2 over HTTPS only.

### 4.2 At rest

| Layer | Mechanism |
|---|---|
| iOS files | Data Protection: `.complete` for finished projects not pending upload; `.completeUntilFirstUserAuthentication` for capture-in-progress and the upload outbox, because background `URLSession` uploads must read files while the device is locked (system-design §3.1, to be validated on device). Currently no class is set (audit §6 item 5) — fix in M1 |
| iOS secrets | Keychain, `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly` (background refresh needs it), not synced to iCloud |
| SwiftData store | Same file protection as the project folder |
| R2 | Provider encryption at rest (*verify* Cloudflare documentation) + our controls (no public buckets, signed URLs) |
| Postgres | Supabase disk encryption (*verify*); C4 data additionally application-encrypted (§4.3) |
| Backups / second-provider copies | Encrypted before leaving the primary provider (e.g. `age` or KMS-wrapped keys) |

### 4.3 Envelope encryption for OAuth tokens and webhook secrets

Per integrations §6.3: per-connection 256-bit DEK, AES-256-GCM with `org_id` + `connection_id` as AAD; DEK wrapped
by a KMS key; store `wrapped_dek`, `kms_key_id`, `key_version`. Decryption only in the token service; in-memory DEK
cache < 5 min; KMS key rotation with lazy re-wrap; re-encrypt on every refresh-token rotation. Optional per-tenant
KEK for Enterprise. **KMS provider not yet chosen or costed** (cloud KMS such as AWS KMS or GCP Cloud KMS; founder
approval needed — open issue §15.1).

## 5. Authentication

* **Supabase Auth** (system-design §6): email (magic link/OTP; password optional with breach-check), Sign in with
  Apple, Google. Because Google login is offered, **Sign in with Apple is offered on iOS** (App Review 4.8,
  `legal-and-licensing.md` §5).
* **MFA:** TOTP at launch; passkeys/WebAuthn when supported by our auth stack (*verify* Supabase support).
  **Enforced (AAL2) for** platform admins, support, CAD technicians and QA, and for org owners/admins when the org
  enables "require MFA". Platform staff use phishing-resistant factors (passkeys or hardware keys). RLS/API checks
  read the session's assurance level (Supabase `aal` claim — *verify*).
* **Sessions:** short-lived access JWTs (≤1 h), rotating refresh tokens, device list with remote revoke,
  revoke-all on password reset or role downgrade, re-authentication for sensitive actions (delete org, export all
  data, create API key, change MFA).
* **Enterprise SSO (SAML/OIDC)** is an Enterprise-plan item (`business-model.md` §5); *verify* Supabase plan
  requirements before selling it.
* **API keys:** org-scoped, scoped, expiring (default 1 year), hash-only storage, distinctive prefix, last-used
  tracking, owner/admin only.
* **Account deletion** revokes Sign in with Apple tokens (App Review 5.1.1(v)).

## 6. Authorization (RBAC)

Org roles: `owner`, `admin`, `manager`, `member`, `viewer`, `client_guest` (project-scoped). Platform roles
(not org members): `cad_technician` (+ `cad_qa`), `support`, `platform_admin`. Permissions are seeded into
`app.role_permissions`; the API and RLS read the same table.

| Permission | Owner | Admin | Manager | Member | Viewer | Client-guest | CAD tech | Support | Platform-admin |
|---|---|---|---|---|---|---|---|---|---|
| Billing, plan, delete org | ✔ | — | — | — | — | — | — | — | — |
| Org settings, MFA policy, retention, AI consent | ✔ | ✔ | — | — | — | — | — | — | — |
| Manage members/roles (≤ own role) | ✔ | ✔ | invite member/viewer/guest | — | — | — | — | — | — |
| API keys, webhooks, integrations | ✔ | ✔ | — | — | — | — | — | — | — |
| View audit log | ✔ | ✔ | — | — | — | — | — | grant | grant |
| Create/archive projects & properties | ✔ | ✔ | ✔ | ✔ | — | — | — | — | — |
| Delete projects (soft) | ✔ | ✔ | ✔ | own | — | — | — | — | — |
| Capture/upload scans, media | ✔ | ✔ | ✔ | ✔ | — | upload photos if allowed | — | — | — |
| Edit ASG, measurements, annotations | ✔ | ✔ | ✔ | ✔ | — | comment only | assigned order (deliverables only) | — | — |
| Mark `professionally_verified` | flag | flag | flag | flag | — | — | QA (CAD deliverables) | — | — |
| View plans, 3D, measurements | ✔ | ✔ | ✔ | ✔ | ✔ | shared projects | assigned order | grant | break-glass |
| Download originals / raw L0 | ✔ | ✔ | ✔ | ✔ | — | if link allows | assigned order | — | break-glass |
| Create exports | ✔ | ✔ | ✔ | ✔ | — | download shared | — | — | — |
| Share links | ✔ | ✔ | ✔ | ✔ | — | — | — | — | — |
| Price books, estimates | ✔ | ✔ | ✔ | edit drafts | view | view sent | — | — | — |
| Approve estimate / change order | — | — | — | — | — | ✔ (own project) | — | — | — |
| CAD orders: create/pay | ✔ | ✔ | ✔ | ✔ (if allowed) | — | — | — | — | — |
| Data export / deletion requests | ✔ | ✔ (projects) | — | own account | own account | own account | — | — | execute runbook |

"flag" = role plus a per-user `verifier` attribute (qualified person). "grant" = an active
`support_access_grants` row approved by the org; "break-glass" = emergency access requiring two staff, a reason,
automatic customer notification and post-hoc review. Platform admins have **no standing read access** to tenant
content.

## 7. Tenant isolation and its tests

Controls: `org_id` on every tenant row, composite FKs, forced RLS, membership-based policies, org-prefixed R2
keys, presigner that derives keys from authorized DB rows, worker role pinned to `app.org_id`, one job per
container (database-schema §14; infra §4.3).

Tests (CI, blocking):

1. **RLS lint:** every `public` table has RLS enabled + forced and ≥1 policy; no grants to `anon` except
   explicitly listed public routes; `private`/`audit` have no `authenticated` grants.
2. **Database isolation suite** (pgTAP or SQL tests, *verify* on Supabase): seed orgs A and B; for every table
   with `org_id`, as each role of A assert zero rows of B visible and that insert/update with B's `org_id` fails.
   The table list is generated from the catalog so new tables are covered automatically.
3. **API IDOR suite:** for every OpenAPI operation with a path ID, call with A's credentials and B's IDs; expect
   `404` (not `403`, to avoid existence leaks). Generated from the OpenAPI spec.
4. **Storage:** presign requests for B's assets from A fail; signed URLs expire; buckets refuse anonymous reads.
5. **Worker:** a job for A cannot read B rows (RLS under `worker` role) or B objects.
6. **Share links / guests / technicians:** scope tests for each permission and expiry.

## 8. Secrets, CI and supply chain

* Secrets live in platform secret stores (Workers secrets, container platform secrets) sourced from one vault
  (infra §4.7 "secrets in a vault"; product not chosen). No secrets in the repo, `.env` files git-ignored,
  `tools/audit-public.py` must pass (AGENTS.md rule 6). Rotation: KMS yearly, service keys quarterly and on staff
  departure, webhook/API keys by customers at will.
* **CI gates:** gitleaks (pre-commit hook + CI on every PR, full-history scan once); GitHub secret scanning and push
  protection where the repo plan provides it (*verify*); Dependabot or Renovate for npm, pip, SwiftPM and GitHub
  Actions; OSV-Scanner on lockfiles; license check against the allow-list in `legal-and-licensing.md` (block
  GPL/AGPL in the iOS app, flag copyleft on servers); SAST (CodeQL or Semgrep, *verify* availability); container
  image scanning (e.g. Trivy) and SBOM (CycloneDX) for workers; IaC scanning; pinned GitHub Actions by SHA.
* The upstream Pages workflow that publishes demo assets must be disabled or retargeted (audit §2, pending
  founder decision).

## 9. Mobile security

* **Jailbreak detection is not relied upon** for security: the server enforces all authZ, recomputes
  measurements and validates ops. Optional App Attest/DeviceCheck to reduce scripted abuse (*evaluate* in M4).
* **ATS on, no exceptions. Certificate pinning: not in v1.** Our origins sit behind Cloudflare-managed
  certificates that rotate outside our control; pinning risks locking out every installed app, and the threat it
  addresses (a trusted-but-malicious CA or user-installed root) is low for our data compared with that outage
  risk. Revisit for Enterprise tenants (pin to a set of CA SPKIs with backups) if a customer requires it.
* Product build: `UIFileSharingEnabled` off; "share whole house" excludes world maps by default (audit §6 item 5);
  import keeps path-escape and symlink checks; atomic writes for evidence (audit §6 item 2).
* No tracking SDKs, so no ATT prompt (`legal-and-licensing.md` §5); privacy manifest maintained; Sentry scrubbing.
* Sensitive screens (client data) are hidden from the app-switcher snapshot (optional per org).
* Logout and remote device revoke wipe Keychain tokens and, optionally, cached C3 data not pending upload.

## 10. Privacy features

| Feature | Design |
|---|---|
| Account deletion (in-app) | `POST /v1/me/deletion`: re-auth, 7-day grace (cancelable), then purge profile, memberships, personal content not owned by an org, SIWA revoke; show timing and confirm completion (App Review 5.1.1(v)). Org-owned work stays with the org (B2B controller) — explained in UI |
| Org / project / property deletion | `data_deletion_requests` workflow: DB rows, R2 objects (hot/IA/archive), integration tokens revoked at providers, webhook bodies, search indexes; completion evidence recorded |
| Deleted data in backups | Not edited in place; expires with backup retention (proposed ≤35 days; documented window); restores re-apply pending deletions from a deletion ledger before going live |
| Data export | Async job: JSON (projects, ASG `asg/1`, measurements, annotations, estimates) + media originals + exports, as a zip via signed URL (24 h) |
| Retention controls | Org and property policies (`retention_policies`): depth frames default purge 30 days or after successful reconstruction; raw bundles hot→IA→archive per infra §4.6; per-project overrides |
| Location | EXIF GPS stripped on device by default; geo reference and photo GPS only with project-level opt-in (`legal-and-licensing.md` §4.7) |
| On-device redaction ("privacy pass") | Before upload, Apple Vision detects faces and text/document regions (face-rectangle, text-recognition and document-segmentation requests) and blurs them in photos; user reviews and adds/removes regions; redaction metadata stored. **No face recognition, no templates kept.** Applies to scan photos, site photos and the RGB frames in depth bundles (open issue §15.3). Textures are baked from redacted photos. Mesh geometry itself is not redacted — disclosed in UI |
| Default privacy | Projects private; share links expire (≤90 days), watermark by default |
| Occupant notice | In-app notice template for customers scanning occupied homes (`legal-and-licensing.md` §8) |

## 11. AI data policy

1. **No training on customer data** — scans, photos, documents, voice, estimates — without explicit, separate,
   revocable opt-in consent (`consents.kind = 'ai_training'`), authorized by the org (controller) and never bundled
   with terms or required for paid features (`legal-and-licensing.md` §6.1).
2. All AI calls go through the **AI gateway** (system-design §4). It checks `ai_processing_third_party` consent
   (org setting **and** explicit in-app permission before personal data goes to a third-party AI, App Review
   5.1.2(i)), routes only to providers with zero/reduced-retention terms in place (`legal-and-licensing.md` §6.2;
   apply before sending imagery), applies redaction, meters tokens per org, and stores prompt metadata only (not
   content) by default.
3. On-device inference first (Vision, Foundation Models) where available (infra §4.2).
4. AI output is never a measurement value and never auto-applied (D-008); everything is `ai_suggested` until
   accepted.
5. A model/data register lists model, provider, retention terms and purpose; each provider is a listed
   sub-processor.

## 12. Audit logging

Append-only `audit.audit_log` with per-org hash chain (database-schema §13). Logged: sign-in anomalies, MFA
changes, membership/role changes, API key and webhook lifecycle, integration connect/disconnect, share link
create/revoke/access, original/raw downloads, exports, deletion and data-export requests, consent changes, CAD
assignment and data access, all support/platform-admin actions (with reason), billing changes, and security
setting changes. Retention 13 months online, then archived. Owners/admins can view and export their org's log.

## 13. Rate limiting and abuse

API limits in `api-specification.md` §2.7; credential-stuffing protection on auth (per-IP and per-account,
CAPTCHA provided by the auth stack if needed — *verify*); share-session password attempts limited and locked;
upload quotas per plan; GPU/AI budgets per org with alerts; webhook endpoints SSRF-guarded.

## 14. Backups and disaster recovery (proposal)

From infra §4.7 (founder approval item 12 in infra §9):

| Asset | Target RPO | Target RTO | Mechanism |
|---|---|---|---|
| Postgres (≥10k users, PITR) | ≤ 2 min | ≤ 1 h | Supabase PITR add-on + nightly encrypted logical dump to a second provider |
| Postgres (before PITR) | 24 h | ≤ 1 h | Supabase daily backups (*verify* plan inclusion) + nightly dump |
| Derived outputs, thumbnails | 24 h | 4–8 h | Nightly incremental copy to second provider |
| Raw bundles | 24 h | hot: minutes; archived: 12–48 h (*estimate*) | R2 + archive tar as second copy |
| Infrastructure | — | ≤ 4 h | IaC in git; secrets in vault |

Quarterly restore drill (one tenant into staging, with staging access controls); KMS key material and vault
recovery procedures tested yearly. Staging never receives production data except during a controlled restore drill
that is wiped afterwards.

## 15. Incident response (outline)

1. **Detect:** alerts (auth anomalies, RLS-denied spikes, signed-URL volume per org, DLQ growth, egress anomalies,
   secret-scanner hits), customer reports via a published security contact.
2. **Triage** (SEV1 data exposure or outage · SEV2 limited exposure/degradation · SEV3 minor): incident commander,
   comms lead, scribe; incident channel and timeline.
3. **Contain:** revoke tokens/keys, disable share links, rotate secrets, block IPs, freeze deploys, preserve logs.
4. **Eradicate and recover:** fix, verify with isolation tests, restore from backup if needed.
5. **Notify:** as processor, notify affected customers (controllers) without undue delay; where we are controller,
   GDPR supervisory-authority notification within 72 h when required; US state breach laws per counsel; Apple/vendor
   notifications as contracts require. Counsel approves wording.
6. **Learn:** blameless postmortem within 5 business days; action items tracked.

Runbooks to write before launch: leaked service key, cross-tenant exposure, public object exposure, compromised
staff account, compromised integration token store, malicious upload/parser exploit, AI provider incident.

## 16. Compliance roadmap

| Phase | Scope |
|---|---|
| Before public launch | Privacy policy, ToS, DPA + sub-processor list + SCCs, DPIA, records of processing, account deletion, data export, retention schedule, AI/data-use policy, App Store privacy labels and manifest (`legal-and-licensing.md` §8). Wording: "supports GDPR/CCPA compliance", never "compliant" |
| First enterprise deals | Security overview document (no certification claims), vulnerability disclosure policy, pen test by a third party (founder approval for spend), SSO, audit-log export |
| SOC 2 | Readiness (policies, access reviews, change management evidence) → Type 1 → Type 2. **Claim only after a report is issued**; before that, at most "designed with SOC 2 controls in mind", with counsel approval |
| Later | ISO 27001, EU data residency (system-design §9 #3), CPPA risk assessments and cybersecurity audit as thresholds apply (`legal-and-licensing.md` §4.3) |

## 17. Pre-launch security checklist

- [ ] RLS lint + isolation suites + API IDOR suite green; `service_role` absent from Workers and GPU workers
- [ ] No public buckets; signed URL TTLs enforced; presigner derives keys from DB rows
- [ ] Envelope encryption live for OAuth tokens and webhook secrets; KMS rotation tested
- [ ] MFA enforced for all platform staff and technicians; admin app separate; break-glass tested
- [ ] Sign in with Apple, account deletion and SIWA revoke working end to end
- [ ] iOS: file protection classes set and device-tested with background upload; `UIFileSharingEnabled` off;
      ATS without exceptions; Keychain accessibility set; privacy manifest; Sentry scrubbing verified
- [ ] EXIF GPS stripping default; redaction pass covers scan photos and depth RGB frames
- [ ] AI gateway consent checks and zero-retention agreements in place before any imagery is sent
- [ ] gitleaks, dependency, license, SAST and container scans blocking in CI; upstream Pages workflow handled
- [ ] Upload parsers fuzzed (zip, PLY, USDZ, JSON) and sandboxed; decompression limits
- [ ] Webhook signing (outbound) and verification (inbound) tested, SSRF guard tested
- [ ] Rate limits configured; auth brute-force limits tested
- [ ] Audit log append-only (no UPDATE/DELETE grants) and hash chain verified
- [ ] Backups + restore drill done; RPO/RTO measured, not assumed
- [ ] Deletion workflow verified against R2 hot/IA/archive and integrations
- [ ] Incident runbooks written; security contact published
- [ ] Third-party penetration test (founder approval) and findings triaged
- [ ] Public wording reviewed: no SOC 2/ISO/"compliant"/accuracy claims without evidence

## 18. Open issues

1. **KMS and vault products** are not chosen or costed; infra research does not cover them. Founder approval needed.
2. **iOS file protection vs background upload**: `.complete` files cannot be read while locked; the proposed split
   must be validated on device (system-design §3.1 already flags this).
3. **Depth bundles contain RGB JPEG frames** (audit §3, `DepthRecorder`). The redaction pass must process them, or
   depth upload is disabled when redaction is on; GPU texture/fusion inputs must use redacted frames.
4. **Prefix-scoped worker storage access** (infra §4.1) needs per-object URLs or R2 temporary credentials
   (*verify*); see `api-specification.md` §15.1.
5. **Face blurring and biometric law** (BIPA/CUBI/Washington) needs counsel confirmation (`legal-and-licensing.md` §4.5).
6. **Offshore CAD vendors** are sub-processors needing contracts, SCCs and transfer impact assessments before any
   order data flows to them (`legal-and-licensing.md` §4.2).
