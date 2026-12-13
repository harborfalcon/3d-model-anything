# Integration matrix (master)

- **Status:** M0 research synthesis, for founder review
- **Date:** 2026-12-12
- **Inputs:** [_raw/integrations-vertical.md](./_raw/integrations-vertical.md), [_raw/integrations-horizontal.md](./_raw/integrations-horizontal.md), the CompanyCam catalog in [_raw/direct-competitors.md](./_raw/direct-competitors.md#companycam-integration-catalog), the magicplan catalog in [_raw/integrations-vertical.md §4](./_raw/integrations-vertical.md#4-magicplan-integration-catalog-full), integration mentions in [_raw/additional-competitors.md](./_raw/additional-competitors.md), [2020-design-integration.md](./2020-design-integration.md), [cad-format-feasibility.md](./cad-format-feasibility.md) and (laser meters only) [hardware-compatibility.md](./hardware-compatibility.md). No new web research.
- **Companions:** [competitor-analysis.md](./competitor-analysis.md), [competitor-feature-matrix.md](./competitor-feature-matrix.md) (requirement IDs), [competitor-pricing.md](./competitor-pricing.md); milestones follow [docs/development/roadmap.md](../development/roadmap.md).

## Conventions

- Every researched fact comes from a raw file where it carries a source URL and "verified 2026-12-12". Evidence tags from the raw files are kept: **[3rd-party]** (aggregator only, low confidence), **[search excerpt]** (from a search-engine excerpt of the official page), **secondary** (third-party figure because the vendor page would not render). "Docs gated" means docs sit behind a partner login, in-app setting or sales process.
- **NR** = not researched in the raw files. **CC** = CompanyCam; **MP** = magicplan.
- **Demand, complexity and priority are analyst judgement**, not measured data. Priority: P0 build first, P1 next, P2 on demand or after business development, P3 do not build natively (use Zapier/Make if at all).
- **Classification** uses exactly one of the seven project categories. For catalog-only rows that were never researched, "Not currently feasible" means **no researched native path exists yet**; it is not a finding that integration is impossible. The default route for those is our Zapier app, where the platform has one (Unverified per platform).
- Customer-side plan gating (the customer must be on a higher plan of the other product) is noted in the approval column because it affects who can use the integration.

---

## 1. Master table

### 1.1 Archisign platform and automation

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Archisign public REST API | Platform | Ours (OpenAPI 3.1) | OAuth 2.0 + PKCE; PATs | n/a | Ours | R/W all core objects | Ours (Stripe-style 429 + reason header) | n/a | Med-High | High (prerequisite for Zapier, Make, n8n, MCP) | CC (API + webhooks); MP (API docs); HOVER (all plans) | **P0** | Verified and feasible |
| Archisign outbound webhooks | Platform | Standard Webhooks spec | HMAC-SHA256 v1 / ed25519 v2a | n/a | Ours | Events: scan, report, export, estimate | Ours | n/a | Med | High | CC, Roomio, MP (one event) | **P0** | Verified and feasible |
| Archisign remote MCP server | AI / agents | MCP Streamable HTTP, spec 2026-07-28 | OAuth 2.1 resource server; RFC 9728 PRM; RFC 8707 audience; Client ID Metadata Documents | Directory listings vary by client (NR) | `subscriptions/listen`; MCP Events signed with Standard Webhooks | R: projects, measurements, reports; W: create project, request export | Ours | n/a | Med (after API) | Med-High, rising | MP (MCP + 7 skills); CC (MCP); Cupix (MCP); Bluebeam Max (MCP); Hover (MCP) | **P1** (read-only preview could move to M4) | Verified and feasible |
| Zapier | Automation | Zapier Platform (CLI/UI) | We expose OAuth 2.0 / API key | Public listing: app GA, built by API owner, every trigger/action tested in live Zaps; partner tiers by active users | Uses our REST hooks | Triggers: scan/report/estimate ready. Actions: create project, upload photo, create client | Ours | Free to publish (no fee found) | Med | High (long tail) | CC; MP (via Zapier recipes) | **P0** | Requires partner approval |
| Make | Automation | Custom Apps (JSON/IML) | Our OAuth / API key | QA code review; test scenarios; re-approval for changes; publishing irreversible | Instant triggers via our webhooks | Same as Zapier | Ours | Not verified | Med | Med (EU, agencies) | Not listed | P2 | Requires partner approval |
| n8n | Automation | Community node (npm) | Our OAuth / API key | Verified-node review up to 4 weeks; provenance publishing from 2026-05-01 | Our webhooks | Same as Zapier | Ours | Free; **embedding/hosting n8n for customers needs a commercial licence** | Low-Med | Low-Med | Not listed | P2 | Verified and feasible |
| viaSocket | Automation (iPaaS) | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | MP | P3 | Not currently feasible |

### 1.2 File storage, collaboration and work management

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Google Drive | Storage | REST v3 | OAuth 2.0, `drive.file` (non-sensitive) + Picker | `drive.file`: lighter verification. `drive`/`drive.readonly` are Restricted → annual CASA assessment (avoid) | Push (`changes.watch`, `files.watch`) | W: project folder, PDFs, photos, DXF/IFC/OBJ exports | 1M quota units/min/project; 325k/min/user; 750 GB/day upload/user | Free (Standard Tier); optional Scaled Tier billed from 2027-04-01 | Low-Med | High | MP, CC | **P0** | Verified and feasible |
| OneDrive / SharePoint (Microsoft Graph) | Storage | REST (Graph v1.0) | Entra ID OAuth 2.0; delegated `Files.ReadWrite`; app-only `Sites.ReadWrite.All` | Publisher verification (free; needs Microsoft AI Cloud Partner Program account); tenant admin consent | Change notifications (root on OneDrive for work/school; SharePoint lists; <30-day subscriptions; up to 6 h latency) | W: upload sessions (320 KiB multiples, <60 MiB per request) | 130,000 req/10 s per app | Free | Med | High (commercial GCs, architects) | MP (OneDrive), CC (SharePoint) | **P0** | Verified and feasible |
| Dropbox | Storage | HTTP API v2 | OAuth 2 + PKCE; short-lived + refresh tokens | Production approval within 2 weeks of 50 linked users or linking freezes; branding review | Yes (details not verified) | W: App Folder or chosen folder | Not published | Free (not verified) | Low-Med | Med | MP, CC | P1 | Requires partner approval |
| Box | Storage | REST | OAuth 2.0; JWT/CCG need enterprise admin | Admin may need to enable app; App Center rules not verified | Webhooks v2, dual-key HMAC-SHA256 | W: upload, folders | 1,000 req/min/user; 240 uploads/min/user; **consumes the customer's** monthly API allowance (50k–100k) | Free to us | Med | Low-Med | MP | P2 | Verified and feasible |
| Google Sheets | Collaboration | REST v4 | OAuth; use `drive.file` (non-sensitive) for app-created sheets | `spreadsheets` scope is Sensitive (Google verification) unless `drive.file` | None native (use Drive push) | W: takeoff/estimate schedule to new sheet | 300 req/min/project; 60/min/user | Free | Low | Med | MP | P2 | Verified and feasible |
| Slack | Notifications | Web API + Events API | OAuth v2; `chat:write` | Marketplace optional; needs 10+ active installs from Jul 2026; non-Marketplace apps throttled on history reads | Events API | W: post notifications only | ~1 msg/s/channel; history 1/min for non-Marketplace apps | Free | Low | Med | MP | P1 | Verified and feasible |
| Microsoft Teams | Notifications | Graph + Bot Framework + Workflows webhooks | Entra ID; delegated `ChannelMessage.Send` | Teams Store validation via Partner Center; publisher verification first; manifest ≥1.25 from Jul 2026 | Graph change notifications (3-day subscriptions) | W: post notifications (MVP: customer-pasted Workflows webhook URL) | Graph 130k/10 s | Free | Med (Low for webhook MVP) | Med | Not listed by MP or CC | P2 | Verified and feasible |
| Trello | Work mgmt | REST | Key + token, or OAuth 2.0 scopes | Power-Up review not verified | Yes; HMAC-SHA1 `X-Trello-Webhook`; 3 retries | W: card with link/PDF | 300 req/10 s/key; 100 req/10 s/token | Free (not verified) | Low | Low | MP | P3 | Verified and feasible |
| Asana | Work mgmt | REST | OAuth 2.0 / PAT (detail not verified) | Directory rules not verified | Yes; HMAC-SHA256; **at-most-once** delivery | W: task with attachment | 150/min (free), 1,500/min (paid) | Free (not verified) | Low | Low | MP | P3 | Verified and feasible |
| monday.com | Work mgmt | GraphQL | OAuth / app tokens | 4-phase marketplace review incl. Burp scan; built-in monetization required; apps built mainly with no-code or AI-generated code ineligible | Yes (not verified) | W: item + file | 5M complexity/min per app token; 200–25,000 daily calls by customer plan | Free to build (revenue share not verified) | Med | Low-Med | CC | P3 | Requires partner approval |
| Smartsheet | Work mgmt | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Gmail | Collaboration | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | MP | P3 | Not currently feasible |
| Google Calendar | Scheduling | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Teamup | Scheduling | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |

### 1.3 Accounting, payments and financing

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| QuickBooks Online (Intuit) | Accounting | REST Accounting API | OAuth 2.0 (accounting scope; not verified on rendered page) | App assessment questionnaire before production keys; security review to list; **annual** security assessment | Yes; migrating to CloudEvents | W: customers, estimates, invoices, attachments; R: lists, status | 500 req/min/realm; 10 req/s per realm+app | App Partner Program: Builder $0 (500k CorePlus reads/mo); Silver ~$300/mo, Gold ~$1,700, Platinum ~$4,500 (secondary); writes free; Projects API needs Silver+ | Med-High | High | CC, MP | **P0** | Requires partner approval |
| Xero | Accounting | REST Accounting API | OAuth 2.0; granular scopes mandatory for apps created from 2026-03-02 | Starter/Core none; Plus certification; Advanced/Enterprise + security assessment | Yes (events not verified) | W: contacts, quotes, invoices | 60/min, 5 concurrent, 5,000/day per org (1,000 on Starter); 10,000/min per app | A$: Starter free (5 connections), Core $35 (50), Plus $245 (1,000), Advanced $1,445; egress A$2.40/GB. Reported ban on AI/ML training with API data (legal review) | Med | Med (US), High (AU/NZ/UK) | Not listed by CC or MP | P1 | Verified and feasible |
| Stripe (Connect, Invoicing, Payment Links) | Payments | REST | Secret keys; Connect (Accounts v2; OAuth only on v1) | Standard platform onboarding (no marketplace review found) | Yes (signed) | W: connected accounts, invoices, payment links; R: payment status | 100 req/s live; 25 req/s per endpoint | Connect $0 platform fee ("Stripe handles pricing") or $2/active account/mo + 0.25% + 25¢ per payout; Invoicing 0.4–0.5% per paid invoice | Med | High ("get paid" on estimates) | Not listed by CC or MP; ArcSite has payments | P1 (M6) | Verified and feasible |
| Wisetack | Consumer financing | NR | NR | NR | NR | NR | NR | NR | NR | Low-Med (est.) | ArcSite | P3 | Not currently feasible |
| Sunlight Financial | Consumer financing | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | ArcSite, SumoQuote | P3 | Not currently feasible |
| Beam | Invoicing/payments | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |

### 1.4 Photo documentation hub

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| CompanyCam | Photo documentation (competitor and hub) | REST `public_api/v1` (OpenAPI); legacy v2 sunset early 2027 or Sept 2027 (sources conflict) | OAuth 2.0 auth-code with granular scopes; PATs | "Registering an Application" path; partner program to publish to all customers; current plan gating Unverified | Yes | W: create project, add photo, upload document (floor-plan PDF, 3D link); R: projects, photos, videos | Documented (values not retrieved) | Not retrieved | Low | High | MP | **P0** (strategic) | Verified and feasible |

### 1.5 Construction and residential project management

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Procore | Construction mgmt | REST + sandbox | OAuth 2.0 auth-code (10-min code) + client credentials (service accounts) | Marketplace: Partner Framework Agreement, review questionnaire, ≥1 beta customer, validation; **Managed Marketplace recertification FY26**; no program fee currently (reserved right to add) [search excerpt] | Yes (some deprecations) | W: Photos tool, documents (2-step upload), observations; R: companies, projects | Hourly + 10-s spike limits in headers (3,600/hr cited as example) | REST API free; agentic APIs consumption-priced | Med | High (commercial GCs) | CC (requires CC Pro/Premium); Matterport, OpenSpace, Cupix | **P0** | Requires partner approval |
| JobTread | Residential construction mgmt | Yes ("Pave", single GraphQL-like endpoint) [3rd-party for details] | Grant key in request body; expires after 3 months idle [3rd-party] | None for custom; listing via JobTread; API developer certification offered | Yes (UI-created, API-managed) [3rd-party] | Jobs, customers, documents/estimates, files | Per-grant-key (numbers unpublished) | Included (plan requirement unconfirmed) | Low-Med | High | CC, Hover, RENDR, Biltum | **P0** | Verified and feasible |
| Autodesk Forma (ex-ACC) via APS | Construction mgmt / BIM | REST (+ GraphQL Data Model) | 3-legged OAuth; account admin adds app as Custom Integration | No marketplace approval for custom integrations | Yes (`dm.version.added`, Cost, Forma Issues/Reviews) | W: upload files to Data Management/Docs; Photos API read-only | Per-minute, per-endpoint; 429 + Retry-After | Free tier for unrated APIs; 4 rated APIs; Data Model "data out" charged from 2026-10-06; **free tier described as "non-commercial" on one Autodesk page (conflict)** | Med-High | Med (architects, BIM GCs) | Matterport, OpenSpace, Cupix (none of CC, MP, Hover) | P1 | Requires commercial licensing (until APS commercial terms are confirmed) |
| Fieldwire (Hilti) | Jobsite / plans | REST (Super API + regional US/EU/CA) | API key → short-lived JWT | API enabled by sales; Enterprise or paid add-on; up to 10 keys/account; customers need custom contracts ≥ $5K | Yes (beta) | W: projects, attachments, **sheet/plan uploads**, tasks, photos | 3,000 req/5 min + per-endpoint tiers | Not in any plan by default | Med | Med | None verified | P1 | Requires commercial licensing |
| Buildertrend | Residential construction mgmt | No public API (partner-gated REST per [3rd-party]) | Docs gated | Partner agreement; no self-serve path | Unknown | Unknown | Unknown | Unknown | High (BD-dependent) | High | None of CC, MP, Hover | P2 (pursue BD) | Requires partner approval |
| Houzz Pro | Design/remodel CRM | No Pro back-office API [3rd-party] | n/a | n/a | No | Zapier one-way **into** Houzz Pro only (select packages) | n/a | n/a | High | Med-High (designers) | None verified | P2 (Zapier-in only) | Not currently feasible |
| PlanRadar | Construction / defects | REST "Open API" | API token (user with "API Access") | Customer must be on Pro/Enterprise; docs in-app (gated) | Yes (ticket, user, layer) | Tickets, layers (plans) | 30 req/min/account | Requires customer Pro/Enterprise | Med | Low (US), Med (EU) | None verified | P2 | Requires commercial licensing |
| Contractor Foreman | Construction mgmt | No public REST [3rd-party]; Zapier app | Private account key (Zapier) | n/a | No | CC pushes photos only | n/a | n/a | High | Low-Med | CC | P3 | Not currently feasible |
| CoConstruct | Construction mgmt | Not mentioned | n/a | n/a | n/a | n/a | n/a | n/a | n/a | Declining (new projects end 2027-03-31) | MP (help center) | P3 (do not build) | Not currently feasible |
| PlanGrid | Construction drawings | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | MP (help center) | P3 | Not currently feasible |
| Revizto | BIM coordination | NR | NR | NR | NR | NR | NR | NR | NR | Low-Med (est.) | OpenSpace, Cupix | P3 | Not currently feasible |
| Oracle Primavera P6 / Cloud | Scheduling | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | OpenSpace, Cupix | P3 | Not currently feasible |
| Microsoft Project | Scheduling | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | OpenSpace, Cupix | P3 | Not currently feasible |
| Buildxact | Residential estimating/PM | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | RENDR | P2 | Not currently feasible |
| Bolster | Project management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Knowify | Project management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Ressio | Project management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| ContractorHUB | Project management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Contractor Plus | Project management / FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| ContractorFlow | Project management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Contractors Cloud | Project management / CRM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Girderly | Project management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| H2X | Design/engineering handoff | NR | NR | NR | NR | NR | NR | NR | NR | Low-Med (est.) | MP | P2 | Not currently feasible |
| Floorplanner | Design handoff | NR | NR | NR | NR | NR | NR | NR | NR | Low-Med (est.) | MP | P2 | Not currently feasible |

### 1.6 Field service management and CRM

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Jobber | FSM | GraphQL | OAuth 2.0 auth-code; refresh-token rotation required for review | Draft apps work for ≤5 accounts; public use needs App Review (functional, UX, listing, live demo, `APP_DISCONNECT` webhook) | Yes | R: clients, properties, requests, quotes, jobs; W: notes (file attachment via API unconfirmed) | 2,500 req/5 min + 10,000-point query-cost bucket (500 pts/s) | No fee stated | Med | High (home-service SMB) | CC; MP (via Zapier) | **P0** | Requires partner approval |
| Housecall Pro | FSM | REST (Stoplight docs) | API key (customer on MAX/XL) or OAuth 2.0 (Verified Integration Partner) | Partner contract; apply by email; HCP does not support custom integrations | Yes (job, estimate, customer) | W: customers, jobs, **attachments to jobs**; R: estimates | Not published | Customer API needs MAX/XL; partner terms by contract | Med | High | CC, MP | P1 | Requires partner approval |
| JobNimbus | Roofing CRM | REST (Postman docs) | API key as Bearer [3rd-party] | Not documented | Yes, per event [3rd-party] | Contacts, jobs, files [3rd-party] | Not published | Plan-gated (reportedly top tier) [3rd-party] | Med | High (roofing) | CC, MP, Hover, SumoQuote | P1 | Requires commercial licensing |
| AccuLynx | Roofing CRM | REST | API key per company location (admin) | Partnership Application for software vendors | Yes (docs listed) | All endpoints via Advanced API | 30 req/s per IP; 10 req/s per key | Not stated | Med | High (roofing) | CC, Hover, SumoQuote (Zapier) | P1 | Requires partner approval |
| ServiceTitan | FSM (enterprise trades) | REST | OAuth 2.0 client creds + app key; tenant approval | App Marketplace Program: Request Access; integration environment only | Yes (per docs) | Jobs, customers, estimates, attachments | 60 calls/s per app per tenant; reports 1/min | **Paid:** annual dues by tier + per-tenant connection fee or revenue share | High | Med-High (larger trades) | CC, Hover | P2 | Requires commercial licensing |
| ServiceM8 | FSM (AU/NZ/UK) | REST | OAuth 2.0 (required for Add-on Store) | Add-on Store review; ServiceM8 may build competing features | Yes (per docs) | Job diary attachments | 180 req/min; 20,000/day per app+account | Fees not stated | Med | Low (US), Med (AU/UK) | MP | P2 | Requires partner approval |
| Leap (SalesPro; Leap CRM, formerly JobProgress) | In-home sales / CRM | No public docs found | Token under Settings → Developers [3rd-party] | Unknown | Unknown | Unknown | Unknown | Unknown | Med-High | Med (home-improvement sales) | CC (Leap, SalesPro, JobProgress), Hover, SumoQuote | P2 | Not currently feasible |
| Salesforce | Horizontal CRM | REST/SOAP/Bulk | OAuth 2.0 (Connected App) | AppExchange only if listing; security review fee for paid apps ($999 to $2,550 + $150/yr per docs versions) | Yes (Platform Events, CDC) | Full CRUD; Files | Enterprise: 100,000 + 1,000/licence per day | Customer needs Enterprise+ (Professional add-on) | Med | Low-Med | CC, MP, Hover | P2 (Zapier first) | Verified and feasible |
| HubSpot | Horizontal CRM | REST | OAuth (mandatory for marketplace) | Listing needs ≥3 active installs; review ≤60 days | Yes | Full CRUD; files, deals, notes | 100 req/10 s per account (certification guidance) | Free to build | Low-Med | Med | CC, MP (Zapier) | P2 (Zapier first) | Verified and feasible |
| Pipedrive | Horizontal CRM | REST | OAuth 2.0 / API token | Marketplace approval ≤21 business days; sandbox + partner agreement | Yes | Full CRUD; files | Token-based daily budget + 2-s burst | Free to build | Low-Med | Low-Med | CC, MP | P3 (Zapier) | Verified and feasible |
| Zoho CRM | Horizontal CRM | REST | OAuth 2.0 | Zoho Marketplace (NR) | Yes | Full CRUD | Credits per 24 h by edition; concurrency 5–25 | Free to build | Low-Med | Low | CC, MP, Hover | P3 (Zapier) | Verified and feasible |
| Zendesk Sell | CRM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | MP | P3 | Not currently feasible |
| Service Fusion | FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | MP | P3 | Not currently feasible |
| ServiceTrade | FSM (commercial service) | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | MP | P3 | Not currently feasible |
| Workiz | FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| FieldPulse | FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Aspire (via MindCloud) | FSM (landscaping) | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Markate | FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| CQ | FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| HeyPros | FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Successware | FSM (HVAC/plumbing) | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| REIS | FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Conduit For Contractors | CRM / FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Dispatch Scout | CRM / FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Notifi | CRM / FSM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| HighLevel | CRM / marketing | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Builder Prime | Remodeler sales CRM | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC, Hover | P2 | Not currently feasible |
| MarketSharp | Remodeler sales CRM | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC, Hover | P2 | Not currently feasible |
| improveit 360 | Remodeler sales CRM | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC, Hover, ArcSite | P2 | Not currently feasible |
| Followup CRM | Remodeler sales CRM | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC, Hover | P2 | Not currently feasible |
| ProLine | Remodeler sales CRM | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC, Hover | P2 | Not currently feasible |
| ClientTether | CRM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| DripJobs | CRM / proposals | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| GiddyUp | CRM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Groundwork | CRM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| SalesRabbit | Door-to-door sales CRM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| ServiceMinder | CRM | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| LeadPerfection | Lead management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| LeadScout | Lead management | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Arrivy | Scheduling | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| busybusy | Time tracking | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Supercrew | Time tracking / scheduling | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |

### 1.7 Insurance, restoration and inspection

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Xactimate / XactAnalysis (Verisk) | Insurance estimating | No public API; **ESX file** import; partner integration | Docs gated (PRS partner access) | **PRS Partner Program:** 2-year agreement, minimum annual commitment, SOC 2 Type II, cyber and E&O insurance, security assessment, setup fee; no redlines at Registered tier | Docs gated | W: ESX (sketch, rooms, photos) into a claim; XactAnalysis assignment flows | Docs gated | **Paid:** per-transaction rate card + setup fee + 5% year-2 uplift | High | High (restoration, insurance) | MP (ESX), Hover, EagleView, RoomScan, Polycam, DocuSketch, iGUIDE, Matterport (ESX/sketch) | P1 (founder decision) | Requires commercial licensing |
| Cotality Claims Workspace (ex-Symbility/CoreLogic) | Insurance claims | "API integrations with top vendors" claimed; no public docs | Docs gated | Not public (partner) | Docs gated | MP exports an FML file uploaded to a claim | Docs gated | Unknown | High | Med (carrier-driven) | MP (FML), Hover, Matterport, RoomScan, DocuSketch | P2 | Requires partner approval |
| Cotality DASH (ex-Next Gear) | Restoration job mgmt | No API mentioned | n/a | n/a | n/a | n/a | n/a | n/a | High | Med | CC | P2 | Not currently feasible |
| Encircle | Restoration documentation | REST, public OpenAPI 3 (v1.7.0) | Bearer token | Not documented | Yes (`/v1|v2/webhooks`) | **W: property claims, structures, rooms, media upload, notes**; R: moisture/equipment | Not stated | Not stated | Low-Med | Med (restoration) | PSA (not CC, MP) | P1 | Verified and feasible |
| Albiware (Albi) | Restoration CRM | No public API found | n/a | n/a | n/a | (CC has an integration) | n/a | n/a | High | Med | CC | P2 | Not currently feasible |
| PSA (Canam Systems) | Restoration ERP | "Open API access" claimed; no public docs | Docs gated | Contact vendor | Unknown | Integrates Xactimate, Symbility, Encircle, Matterport, DocuSketch | Unknown | Unknown | High | Low-Med | None of CC, MP, Hover | P3 | Requires partner approval |
| Xcelerate | Restoration job mgmt | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC | P2 | Not currently feasible |
| iRestore | Restoration job mgmt | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC | P2 | Not currently feasible |
| Job-Dox | Restoration job mgmt | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC | P2 | Not currently feasible |
| Dataforma | Commercial roofing/restoration ops | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC | P2 | Not currently feasible |
| Inspect.Properties | Inspection reports | NR | NR | NR | NR | NR | NR | NR | NR | Low-Med (est.) | CC | P3 | Not currently feasible |
| IssueID | Inspection / issues | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |

### 1.8 Roofing, exterior measurement and supplier ecosystem

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| EagleView | Aerial measurement | REST (Imagery, Property Data, Measurement Orders, TrueDesign) | OAuth 2.0 client credentials | Free developer account with sandbox; go-live request | Yes (signed, Measurement Orders) | Order roof/wall reports; retrieve PDF/XML/JSON/DXF | Per-app (numbers not shown) | Free dev account; reports paid per order | Med | Med-High (roofing, exterior) | CC, SumoQuote | P1 | Verified and feasible |
| Hover | 3D exterior capture (competitor and partner) | REST | OAuth 2.0 | Marketplace submission for public integrations | Yes | Create jobs/capture requests; measurements; images | Documented (values not retrieved) | Not covered | Med | Med | CC; Hover has 42 integrations | P2 (co-opetition) | Requires partner approval |
| Roofr | Roofing measurement/proposals | No public API found | n/a | Partner-only (CC has one) | n/a | (CC: two-way jobs/projects, photos to proposals) | n/a | n/a | High | Med | CC | P2 (BD) | Requires partner approval |
| SumoQuote | Roofing proposals | No public API docs; Zapier | n/a | n/a | n/a | Partner integrations exist | n/a | n/a | Med (via Zapier) | Med | CC, Hover | P2 | Not currently feasible |
| Roofle | Roofing instant quotes | Not researched (domain redirects; budget exhausted) | — | — | — | — | — | — | — | Low (est.) | Unknown | P3 | Not currently feasible |
| GAF Project | Roofing manufacturer | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC | P2 | Not currently feasible |
| SRS Roof Hub | Roofing supplier | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC | P2 | Not currently feasible |
| QXO (beta) | Building-products supplier | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC, SumoQuote | P2 | Not currently feasible |
| RoofLink (Roof.Link) | Roofing CRM | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | CC | P2 | Not currently feasible |
| RoofScope | Roof measurement | NR | NR | NR | NR | NR | NR | NR | NR | Med (est.) | SumoQuote | P2 | Not currently feasible |
| Roof Chief | Roofing software | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC (help center) | P3 | Not currently feasible |
| RoofIT | Roofing software | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Trussi | Roofing software | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| One Click Contractor | Estimating / proposals | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| OneClick Code | Code compliance | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Estimate Rocket | Estimating | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| PaintScout | Painting estimates | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Atlas Pro Portal (AtlasPro+) | Estimating / proposals | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |

### 1.9 Sales, marketing and review tools

All rows below come from the CompanyCam catalog only and were not researched. Demand is a low estimate for Archisign's use cases.

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SalesAsk | Sales | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Tugger | Business data / AI queries | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Ingage | Sales presentations | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Rilla | Sales recordings | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Siro | Sales recordings | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Merchynt (Paige) | Google Business marketing | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Map Ranking | Google Maps marketing | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| NiceJob | Reviews / referrals | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Get The Referral | Referrals | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| RealWork | Website content | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Topline Pro | AI marketing | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| naturalForms | Mobile forms | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |
| Project Map It | Job-site marketing map | NR | NR | NR | NR | NR | NR | NR | NR | Low (est.) | CC | P3 | Not currently feasible |

### 1.10 Measurement and capture hardware

Laser-meter rows use [hardware-compatibility.md](./hardware-compatibility.md) (no major brand publishes an open SDK or BLE spec; magicplan's PrecisionLink works through manufacturer partnerships). The master scope makes laser meters part of P0 measurement (REQ-MEAS-07), so Leica and Bosch are P0 here even though `integrations-vertical.md` rated the group P1.

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Leica DISTO | Laser meter (BLE) | No public SDK found; private SDK suggested (Unverified) | n/a | Manufacturer partnership | n/a | R: distance readings into measurements | n/a | Unknown | Med | High (measurement trust) | MP, ArcSite | **P0** | Requires partner approval |
| Bosch GLM/PLR "C" | Laser meter (BLE) | No official SDK found | n/a | Manufacturer partnership | n/a | R: distance readings | n/a | Unknown | Med | High | MP, ArcSite | **P0** | Requires partner approval |
| STABILA | Laser meter (BLE) | No SDK found | n/a | Manufacturer partnership | n/a | R: distance readings | n/a | Unknown | Med | Med | MP | P1 | Requires partner approval |
| Stanley / DeWalt | Laser meter (BLE) | NR in detail | n/a | Manufacturer partnership (magicplan names them as partners) | n/a | R: distance readings | n/a | Unknown | Med | Med | MP | P1 | Requires partner approval |
| MILESEEY | Laser meter (BLE) | No SDK found (Unverified) | n/a | Manufacturer partnership | n/a | R: distance readings | n/a | Unknown | Med | Low-Med | MP ("magicplan Edition") | P1 | Requires partner approval |
| Moasure | Measuring device | NR | n/a | NR | n/a | R: measurements | n/a | Unknown | Med | Low-Med | ArcSite | P2 | Not currently feasible |
| Tramex | Moisture meters | NR | n/a | NR | n/a | R: moisture readings | n/a | Unknown | Med | Med (restoration) | MP | P2 | Requires physical-device testing |
| Insta360 | 360 camera | NR | n/a | NR | n/a | R: 360 images linked to plan | n/a | Unknown | Med | Med | MP, Matterport | P2 | Requires physical-device testing |
| Ricoh THETA | 360 camera | NR | n/a | NR | n/a | R: 360 images linked to plan | n/a | Unknown | Med | Med | MP, Matterport | P2 | Requires physical-device testing |

### 1.11 Design and CAD/BIM handoff routes

Format-level detail is in [competitor-feature-matrix.md §2.2](./competitor-feature-matrix.md#22-floor-plan-editor-and-cadbim-formats-including-native-app-support) and [cad-format-feasibility.md](./cad-format-feasibility.md).

| Platform | Category | Public API | Auth | Partner approval/assessment | Webhooks | Read/Write for our use | Rate limits | API pricing | Complexity | Demand | Competitors integrating | Priority | Classification |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Cyncly 2020 Design Flex (cloud import, `.kit`) | K&B design | Developer portal exists (Azure APIM); catalog not public | Account required | Cyncly agreement needed for a "From Archisign" import or `.kit` SDK; no public partner terms | NR | W: room geometry (walls, openings, heights) via our cloud API | NR | NR | High | High (K&B designers) | MP (built-in "From magicplan cloud"); Twindo (`.kit`, human) | P1 (founder decision; DWG route meanwhile) | Requires partner approval |
| Chief Architect (Premier, As-Built pipeline) | Residential design | No third-party pipeline or `.plan` spec documented | n/a | No public partner program found | n/a | Deliver DXF (CAD-to-Walls) + 3D symbols instead | n/a | n/a | Med | High (residential designers) | Biltum, RENDR (DXF/export); Twindo (`.plan`, human) | P1 (via DXF) | Not currently feasible |
| Graphisoft Archicad (Add-On, partner listing) | BIM | Archicad API DevKit (free, C++ in-app) | Developer registration + MDID to release | Paid "Technology partner" listing (Twindo is one) | n/a | IFC import now; optional Add-On later | n/a | Partner listing paid (amount NR) | High | Med (architects) | Twindo | P2 | Experimental |
| Trimble SketchUp SDK | 3D design | SketchUp C SDK (reads/writes SKP) | Access by request | Approval pending reports (Aug 2026); server/SaaS terms unknown | n/a | W: SKP via Windows/macOS worker | n/a | Fee not published | High | Med-High (architects, designers) | Twindo (SKP, human) | P2 (apply early) | Requires partner approval |
| Autodesk APS Design Automation for Revit | BIM authoring | REST (APS) | OAuth 2.0 | Rated API; Flex tokens (min 100, 12-month expiry) | Work-item callbacks (NR) | W: native RVT built by our Revit add-in | 100 calls/min per app | Revit token rate not public as text; obtain quote | High | Med-High (Revit firms) | None (Twindo and Matterport deliver RVT by human service) | P2 (M7) | Requires commercial licensing |
| Matterport (Model API, Showcase SDK) | Digital twin (competitor and partner) | GraphQL Model API, Showcase SDK | OAuth for private models only for Enterprise and Strategic Partners | Matterport SDK Agreement | Yes (Model API) | R: models/assets (partner access) | NR | No published price | Med | Low-Med | PSA; Hover (per vertical §5) | P3 | Requires partner approval |

**Counts:** 152 rows. 86 rows come only from competitor catalogs (mostly CompanyCam and magicplan) and are NR in every research column; the rest carry research from the raw files. Several ArcSite, OpenSpace and SumoQuote partner names (for example mySalesman, SolutionView, Smart Level, Asta Powerproject) are omitted because no raw file gives more than a name.

---

## 2. Recommended integration roadmap

Milestones from [roadmap.md](../development/roadmap.md): M4 cloud and platform, M6 estimating, M7 professional CAD/BIM, M8 third-party integrations, M9 enterprise and industry workflows.

| Milestone | Integrations | Why now | Requirements |
|---|---|---|---|
| **M2 (start of talks only)** | Laser-meter partner conversations (Leica, Bosch) | Months of lead time; P0 measurement | REQ-MEAS-07 |
| **M3–M4 (start of talks only)** | Cyncly contact; SketchUp SDK application; ODA and APS decisions | Lead times; M7 should not wait | REQ-CAD-03, -04, -05, -11 |
| **M4: own platform** | Public REST API v1 (OpenAPI 3.1, OAuth 2.0 + PKCE, PATs, idempotency, RFC 9457 errors, sandbox); Standard Webhooks; adapter framework skeleton (§3); **Zapier app** (private first, public once GA). Optional: read-only MCP preview (founder decision) | One generic connector covers the long tail (magicplan's and CompanyCam's pattern); Zapier, Make, n8n and MCP all sit on the API | REQ-INT-01, -02, -04, -05 |
| **M6: payments** | Stripe Connect (payment links, invoices on estimates) | Estimate approval → deposit is the "get paid" loop; contractor-to-client payments may use non-IAP methods (guideline 3.1.3(e), per horizontal raw) | REQ-EST-04, REQ-INT-07 |
| **M8: P0 natives** | QuickBooks Online (write-heavy, webhook-driven to stay in Builder tier); Google Drive (`drive.file` only); OneDrive/SharePoint (publisher verification); **CompanyCam** (push plans, measurements, 3D links); JobTread; Procore (marketplace certification); Jobber (App Review); remote MCP server GA | Highest demand and strongest competitor coverage; storage and accounting are table stakes | REQ-INT-03, -06, -07, -08, -09, -10 |
| **M8+ / M9: P1** | Xero; Dropbox; Slack; Housecall Pro; JobNimbus; AccuLynx; Fieldwire; Autodesk Forma (APS); EagleView; Encircle; laser meters (as agreements land); 2020 Design cloud import (if Cyncly agrees) | Second wave by segment demand | REQ-INT-06 to -11, REQ-MEAS-07, REQ-CAD-11 |
| **P2 on demand / BD** | Make; n8n node; Teams (Workflows webhook URL first); Box; Google Sheets; Buildertrend (BD); ServiceTitan (paid program); ServiceM8; Hover; Roofr; Cotality; restoration job-management tools; remodeler sales CRMs; roofing supplier ecosystem; 360 cameras and Tramex | Gated, paid or narrower demand | REQ-INT-04, -06, -08, -09, -11 |
| **Founder-gated at any time** | Xactimate/XactAnalysis via Verisk PRS | Highest cost and compliance burden (SOC 2 Type II) | REQ-CAD-12, REQ-INT-11, REQ-SEC-04 |
| **P3: do not build natively** | Trello, Asana, monday.com, Pipedrive, Zoho, CoConstruct, Contractor Foreman, Houzz Pro (Zapier-in only), marketing and lead tools | Served by Zapier/Make or not viable | REQ-INT-04 |

Marketing rule (from `AGENTS.md`): no integration appears in product UI or marketing until it works end-to-end and passes contract tests against a sandbox. State customer-side prerequisites (Fieldwire API contract, Housecall Pro MAX/XL, PlanRadar Pro/Enterprise, Salesforce Enterprise+, JobNimbus top tier).

---

## 3. Adapter framework (condensed from [_raw/integrations-horizontal.md §6](./_raw/integrations-horizontal.md#6-integration-adapter-framework-technology-agnostic-postgres--typescriptpython-compatible))

**Provider interface.** One stateless adapter per platform implements a common interface: a stable `key`, a declared capability set (`files.write`, `folders.create`, `invoice.create`, `notify.post`…), auth config (OAuth/API key, scopes, PKCE), a rate-limit policy that parses response headers, an error classifier (`retryable`, `rate_limited`, `auth_expired`, `permanent`, `conflict`), token refresh, domain operations (`ensureFolder`, `uploadFile` with chunked/resumable upload, `upsertCustomer`, `createEstimate`/`createInvoice`, `postNotification`), inbound `verifyWebhook`/`parseWebhook`, and `healthCheck`. The core never calls vendor SDKs directly. A `ctx` carries tenant, connection, idempotency key and trace ID.

**Data model (Postgres, row-level security on `tenant_id`).**
- `integration_connections` (status: active, needs_reauth, disabled, error; scopes; last success/error), unique per tenant + provider + external account.
- `integration_tokens` kept separate so only the token service can read them.
- `external_id_map` linking local objects to external IDs and versions (etag/SyncToken) with a content hash.
- `sync_jobs` as an outbox queue with a unique idempotency key per connection; `sync_log` append-only and partitioned monthly, with redacted request summaries.
- `webhook_inbox` (dedupe on provider delivery ID, encrypted raw body with TTL); `webhook_endpoints` and `webhook_deliveries` for our outbound Standard Webhooks.

**Tokens.** Envelope encryption: a per-connection AES-256-GCM data key wrapped by a KMS key, decrypted only inside the token service, never logged. Refresh proactively (<5 min to expiry) or once on a 401, single-flight per connection via an advisory lock, and persist the new refresh token before using the new access token. `invalid_grant` → `needs_reauth`, pause jobs, notify the tenant admin.

**Retries and rate limits.** Exponential backoff with full jitter (base 1 s, cap 15 min, 8–10 attempts, then dead-letter with a manual retry). Retry network errors, 5xx, 429 and lock timeouts; never retry 400/422 or scope errors; always honour `Retry-After`. Client-side token buckets per provider scope (QBO realm 500/min and 10/s; Xero org 60/min and 5,000/day; Slack ~1/s per channel; Graph 130k/10 s per app), updated from headers, with per-tenant concurrency caps for fairness. Track metered usage (QBO CorePlus reads, Xero egress) and alert at 70% and 90%.

**Idempotency.** Outbound key = hash(tenant, provider, operation, local ID, local version). Pass natively where supported (Stripe `Idempotency-Key`); otherwise check-then-create through `external_id_map` plus an Archisign ID marker in a memo field. Inbound dedupe on delivery ID. Our own API accepts `Idempotency-Key` (IETF draft semantics 400/409/422) and stores responses for 24 h.

**Webhook verification.** Verify signatures on raw bytes with constant-time comparison (Standard Webhooks, Box dual-key HMAC, Asana, Trello HMAC-SHA1, Graph validation token and `clientState`, Stripe); reject timestamps outside ±5 min; persist and ack fast; reconcile with periodic delta polls because Asana is at-most-once and Graph can lag up to 6 h.

**Health and isolation.** Per-connection health (last success, error rate, token horizon) with scheduled cheap identity checks; per-provider SLOs (success rate, p95, 429 rate, dead letters); a subscription keeper that renews expiring webhook subscriptions (Graph <30 days, Teams 3 days). Tenant UI shows status in plain language with Reconnect and Retry. Separate sandbox and production OAuth apps, least-privilege scopes (`drive.file`, Dropbox App Folder, Graph `Files.ReadWrite`), streamed uploads from object storage via short-lived signed URLs, token revocation and purge on disconnect.

**Sync semantics.** Default one-way Archisign → provider for files and accounting documents; provider → Archisign only for status via webhooks plus reconciliation. No bi-directional field sync in v1; when needed, optimistic concurrency on external versions with a logged last-writer-wins.

Requirements: REQ-INT-05, REQ-SEC-01, REQ-SEC-03, REQ-WEB-05.

---

## 4. Founder decisions and costs

| # | Decision | Known cost (public) | Recurs | Recommended timing | Source |
|---|---|---|---|---|---|
| 1 | **Zapier-first for the CRM/FSM long tail**, natives only for Procore, JobTread, Jobber, QuickBooks, storage, CompanyCam | Zapier publishing: no fee found | — | M4 | [horizontal §2.14](./_raw/integrations-horizontal.md#214-zapier) |
| 2 | **CompanyCam stance:** integrate as a partner (recommended) or treat purely as a competitor | Engineering only; partner program terms not retrieved | — | M8 | [vertical §6](./_raw/integrations-vertical.md#6-founder-decisions-required) |
| 3 | **Procore Marketplace listing** and FY26 Managed Marketplace certification | No partner fee currently (right reserved); beta customer and review effort | Recertification | M8 | [vertical §2.1](./_raw/integrations-vertical.md#21-procore) |
| 4 | **Intuit App Partner Program tier** (Builder vs Silver for the Projects API) | Builder $0 (500k reads/mo); Silver ~$300/mo (secondary); annual security assessment (fee not published) | Monthly / annual | M8 | [horizontal §2.1](./_raw/integrations-horizontal.md#21-quickbooks-online-intuit) |
| 5 | **Xero tier** as connections grow; legal review of the reported AI/ML training restriction | Starter free (5), Core A$35/mo (50), Plus A$245/mo (1,000) + certification | Monthly | M8+ | [horizontal §2.2](./_raw/integrations-horizontal.md#22-xero) |
| 6 | **Google Drive scope policy:** `drive.file` only to avoid CASA | CASA if Restricted scopes: not published by Google; community reports ~$540–$4,500/yr | Annual (if used) | M8 | [horizontal §2.4](./_raw/integrations-horizontal.md#24-google-drive) |
| 7 | **Microsoft publisher verification** (needs a Cloud Partner Program account) | Free | One-off | M8 | [horizontal §2.6](./_raw/integrations-horizontal.md#26-onedrive-and-sharepoint-microsoft-graph) |
| 8 | **Stripe Connect pricing model** ("Stripe handles pricing" vs "you handle pricing") | $0 platform fee, or $2/active account/mo + 0.25% + 25¢ per payout; Invoicing 0.4–0.5% | Usage | M6 | [horizontal §2.3](./_raw/integrations-horizontal.md#23-stripe-connect-invoicing-payment-links-apple-iap-interplay) |
| 9 | **Verisk PRS partnership** (Xactimate ESX/XactAnalysis) or defer and offer PDF/CSV only | 2-year minimum annual commitment, per-transaction rate card, setup fee, 5% year-2 uplift, SOC 2 Type II, cyber/E&O insurance (amounts not public) | Annual | Only if restoration/insurance is a launch segment | [vertical §2.17](./_raw/integrations-vertical.md#217-xactimate--xactanalysis-verisk) |
| 10 | **ServiceTitan App Marketplace** | Annual dues by tier + per-tenant connection fee or revenue share (amounts not public) | Annual | Defer until mid-market trade customers ask | [vertical §2.12](./_raw/integrations-vertical.md#212-servicetitan) |
| 11 | **Buildertrend business development** (no public API) | Unknown | — | When residential-builder demand is proven | [vertical §2.3](./_raw/integrations-vertical.md#23-buildertrend-and-coconstruct) |
| 12 | **APS commercial terms** for Forma file uploads (free tier "non-commercial" conflict) and a quote for Revit Design Automation | Revit token rate not public as text; Flex tokens min 100, 12-month expiry | Usage | M4 (terms), M7 (RVT) | [vertical §2.2](./_raw/integrations-vertical.md#22-autodesk-construction-cloud--aps), [cad-format-feasibility §7](./cad-format-feasibility.md#7-decisions-requiring-founder-approval) |
| 13 | **ODA membership** for DWG (and BimRv for RVT) | Non-commercial $375 / $150 renewal; Sustaining $7,500 / $4,500 per yr; BimRv +$6,250 | Annual | M3 decision, M7 use | [cad-format-feasibility §7](./cad-format-feasibility.md#7-decisions-requiring-founder-approval) |
| 14 | **SketchUp SDK application** (server/SaaS terms unknown) | Fee not published; Windows/macOS worker needed | — | Apply in M3 | [cad-format-feasibility §4.4](./cad-format-feasibility.md#44-skp-sketchup) |
| 15 | **Cyncly contact** about a "From Archisign" import or `.kit` SDK; validation seat | Design Flex ~$2,495/yr (or $2,995 with Success Plan) + native Windows PC | Annual | M3 contact; M7 build | [2020 doc §9](./2020-design-integration.md#9-open-questions-for-the-founder) |
| 16 | **Laser-meter partnerships** (Leica, Bosch first) | Terms unknown | — | Talks from M2 | [hardware-compatibility.md](./hardware-compatibility.md) |
| 17 | **SOC 2 Type II program** (gate for Verisk, enterprise buyers; asked for by several marketplaces) | Not researched in these files | Annual | Before enterprise or PRS | [vertical §2.17](./_raw/integrations-vertical.md#217-xactimate--xactanalysis-verisk) |
| 18 | **Salesforce AppExchange** listing only if paid | Security review $999 or $2,550 + $150/yr (docs versions differ); free apps pay nothing | Annual | Not before Zapier proves demand | [vertical §2.16](./_raw/integrations-vertical.md#216-salesforce--hubspot--pipedrive--zoho-crm-horizontal) |
| 19 | **n8n:** community node only, or host n8n for customers (needs commercial/Embed licence) | Embed licence price not verified | — | M4+ | [horizontal §2.16](./_raw/integrations-horizontal.md#216-n8n) |
| 20 | **MCP timing:** read-only preview in M4 vs GA in M8 | Engineering only | — | M4 decision | [competitor-analysis §1](./competitor-analysis.md#1-executive-summary) |
| 21 | **Apple IAP structure** for Archisign's own subscription vs Stripe for contractor-to-client payments | Platform commission on in-app digital sales (rate not researched in these files); US link-out allowed | Ongoing | Before paid launch | [horizontal §2.3](./_raw/integrations-horizontal.md#23-stripe-connect-invoicing-payment-links-apple-iap-interplay) |

No account, application, purchase or vendor contact was made during this research. Every item above needs founder approval before any spending or outreach (`AGENTS.md`, rule 7).
