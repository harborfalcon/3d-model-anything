# Vertical / industry integrations research (Archisign)

Research date: 2026-12-12. Scope: construction management, CRM / field service, estimating and insurance, plus the full integration catalogs of CompanyCam and magicplan.

## Method and evidence rules

- Each claim carries its source URL and the tag "verified 2026-12-12".
- **[page]** means the official page was loaded and read directly.
- **[search excerpt]** means the claim comes from a search-engine excerpt of the official URL shown. The page itself was JS-rendered or blocked, so confirm it before committing engineering time.
- **[3rd-party]** means the only evidence is a third-party aggregator (Supergood, Truto, apis.io and similar). Treat it as low confidence.
- "Docs gated" means the documentation sits behind a partner login, an in-app setting or a sales process.
- Nothing was signed up for, no API keys were requested and no forms were submitted. The only file pulled was Encircle's public OpenAPI JSON, which was read as data.
- **Limitation:** the shared web-search budget ran out late in the session. Roofle, ServiceM8 pricing, the Cotality developer program and some marketplace details could therefore not be researched further. These gaps are flagged inline.
- **Demand ratings are analyst estimates, not measured data.** The reasoning is given in each section. They should be validated with customer interviews.

---

## 1. Master table

Legend:
- **Auth:** OA2-AC = OAuth 2.0 authorization code; OA2-CC = OAuth 2.0 client credentials.
- **Complexity:** L / M / H.
- **Demand:** demand from Archisign's target users (architects, designers, remodelers, GCs, restoration and roofing contractors).
- **Priority:** P0 = build first; P3 = do not build.

| Platform | Category | Public API | Auth | Partner approval | Webhooks | Read/Write for our use | Rate limits | Pricing | Complexity | Demand | Competitors integrating | Priority |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Procore | Construction mgmt | Yes, REST | OA2-AC (+ client creds) | Marketplace listing requires Partner Framework Agreement, review questionnaire, ≥1 beta customer; program fee: none currently | Yes | W: upload photos (Photos tool), documents (2-step direct upload); R: projects, companies | Hourly + 10-s spike limits via headers (3,600/hr commonly cited, unconfirmed) | API free; no partner fee stated (reserves right to add) | M | High (commercial GCs) | CompanyCam | **P0** |
| Autodesk Construction Cloud (APS) | Construction mgmt / BIM | Yes, REST (+ GraphQL Data Model APIs) | 3-legged OAuth (Photos API 3LO only); ACC account admin must add app as Custom Integration | No marketplace approval needed for custom integration; App Store optional | Yes (Data Mgmt `dm.version.added`, Cost, Forma Issues/Reviews…) | W: upload files to Docs/Data Management; R: projects; Photos API read-only | Per-minute, per-endpoint; 429 + Retry-After | Free tier for non-rated APIs; 4 rated APIs (Model Derivative, Automation, Flow Graph, Reality Capture); Data Model API data-out charged | M-H | Med (architects/BIM-heavy firms) | None verified (CC, magicplan, Hover don't list) | **P1** |
| Buildertrend | Residential construction mgmt | No public API (partner-gated) | Unknown (Docs gated) | Partner agreement required; no self-serve | Unknown | Unknown | Unknown | Unknown | H (BD-dependent) | High (residential builders/remodelers) | None of CC / magicplan / Hover in BT marketplace | **P2** (pursue BD) |
| JobTread | Residential construction mgmt | Yes ("Pave" GraphQL-like, single endpoint) | Grant key (in request body) | None for custom; listing via JobTread | Yes (UI-created, API-managed) [3rd-party] | Jobs, customers, documents/estimates, files: Docs at app.jobtread.com/docs (JS) | Per-grant-key limit, numbers unpublished | API included (plan req. unconfirmed) | L-M | High (fast-growing remodeler/builder base) | CompanyCam, Hover | **P0** |
| Fieldwire (Hilti) | Jobsite / plans | Yes, REST (Super + regional US/EU/CA) | API key → JWT | None; API must be enabled by sales | Yes (beta) | W: projects, attachments, **sheet/plan uploads**, tasks, photos (bubbles) | 3,000 req / 5 min catch-all + per-endpoint tiers | API not in any plan by default; Enterprise or paid add-on via sales | M | Med | None verified | **P1** |
| Houzz Pro | Design/remodel CRM | No Pro back-office API | n/a | n/a | No | Zapier one-way **into** Houzz Pro only (select packages) | n/a | n/a | H (no API) | Med-High (designers) | None verified | **P2** (Zapier-in only) |
| Contractor Foreman | Construction mgmt | No public REST API [3rd-party]; Zapier app exists | Private account key (Zapier) | n/a | No | CompanyCam pushes photos only | n/a | n/a | H | Low-Med | CompanyCam | **P3** |
| PlanRadar | Construction / defects | Yes, REST "Open API" | API token (user with "API Access") | None; Pro & Enterprise plans only | Yes (ticket/user/layer events) | Tickets, layers (plans); Docs gated (in-app, password confirm) | 30 req/min per account | Requires Pro/Enterprise subscription | M | Low (US), Med (EU) | None verified | **P2** |
| CoConstruct | Construction mgmt | Not mentioned | n/a | n/a | n/a | n/a | n/a | n/a | n/a | Declining → zero | n/a | **P3** (sunsetting into Buildertrend; new projects end 2027-03-31) |
| Jobber | FSM | Yes, GraphQL | OA2-AC (refresh-token rotation required for review) | App Review (functional, UX and listing review); Draft apps work for ≤5 accounts | Yes | R: clients, properties, requests, quotes, jobs; W: notes/records (file attach via API unconfirmed) | 2,500 req / 5 min + 10,000-point query-cost bucket, 500 pts/s restore | No fee stated | M | High (home-service SMB) | CompanyCam, magicplan (via Zapier) | **P0** |
| Housecall Pro | FSM | Yes, REST | API key (Pro on MAX/XL plan) or OAuth 2.0 (verified Integration Partner) | Partners sign contract; apply by email | Yes (job, estimate, customer events) | W: create customers, jobs, **add attachments to jobs**; R: estimates | Not published (Docs on Stoplight) | Customer API needs MAX/XL plan; partner terms by contract | M | High | CompanyCam, magicplan | **P1** |
| JobNimbus | Roofing CRM | Yes, REST (Postman docs) | API key (Bearer) [3rd-party] | Not documented | Yes, per-event [3rd-party] | Contacts, jobs, files [3rd-party] | Not published | API plan-gated (reportedly top tier) [3rd-party] | M | High (roofing) | CompanyCam, magicplan, Hover, SumoQuote | **P1** |
| ServiceTitan | FSM (enterprise trades) | Yes, REST | OAuth 2.0 client creds + app key; tenant must approve | App Marketplace Program: annual dues + connection fee or rev share; Request Access form | Yes (per docs) | Jobs, customers, estimates, attachments | 60 calls/s per app per tenant; reporting 1/min | **Paid partnership** (dues + fees) | H | Med-High (larger HVAC/plumbing/electrical/roofing) | CompanyCam, Hover | **P2** |
| ServiceM8 | FSM (AU/NZ/UK) | Yes, REST | OAuth 2.0 (required for Add-on Store) | Add-on Store review | Yes (per docs) | Job diary attachments documented | 180 req/min, 20,000/day per app+account | Fees not stated | M | Low (US) / Med (AU/UK) | magicplan | **P2** |
| AccuLynx | Roofing CRM | Yes, REST | API key (per company location, admin-generated) | Partnership Application for software vendors | Yes (webhook docs listed) | All endpoints via Advanced API | 30 req/s per IP; 10 req/s per key | Not stated | M | High (roofing) | CompanyCam, Hover, SumoQuote (Zapier) | **P1** |
| Leap (SalesPro / Leap CRM) | In-home sales / CRM | No public docs found | Token (Leap CRM Settings → Developers) [3rd-party] | Unknown | Unknown | Unknown | Unknown | Unknown | M-H | Med (home-improvement sales) | CompanyCam, Hover, SumoQuote | **P2** |
| Salesforce | Horizontal CRM | Yes, REST/SOAP/Bulk | OA2-AC (Connected App) | AppExchange only if listing; security review fee for paid apps | Yes (Platform Events/CDC) | Full CRUD; Files/ContentVersion | Org daily allocation (Enterprise: 100,000 + 1,000/license) | API needs Enterprise+ (Professional = add-on) | M | Low-Med | CompanyCam, magicplan, Hover | **P2** (Zapier first) |
| HubSpot | Horizontal CRM | Yes, REST | OAuth (mandatory for marketplace) | Marketplace listing: ≥3 active installs, review ≤60 days | Yes | Full CRUD; files, deals, notes | 100 req / 10 s per account (certification guidance) | Free to build | L-M | Med | CompanyCam, magicplan (Zapier) | **P2** (Zapier first) |
| Pipedrive | Horizontal CRM | Yes, REST | OA2-AC (marketplace) / API token | Marketplace approval ≤21 business days; developer sandbox + partner agreement | Yes | Full CRUD; files | Token-based daily budget + 2-s burst window | Free to build | L-M | Low-Med | CompanyCam, magicplan | **P3** (Zapier) |
| Zoho CRM | Horizontal CRM | Yes, REST | OAuth 2.0 | Zoho Marketplace (not researched) | Yes | Full CRUD | Credit-based per 24 h by edition; concurrency 5–25 | Free to build | L-M | Low | CompanyCam, magicplan, Hover | **P3** (Zapier) |
| Xactimate / XactAnalysis (Verisk) | Insurance estimating | No public API; **ESX file** import; partner integration | Docs gated: requires PRS partner access | **PRS Partner Program**: 2-yr agreement, min annual commitment, SOC 2 Type II, cyber/E&O insurance, setup fee | Docs gated | ESX (sketch, rooms, photos) into a claim; XactAnalysis assignment flows | Docs gated | **Paid**: per-transaction rate card + setup fee + 5% yr-2 uplift | H (commercial + security) | High (restoration/insurance) | magicplan (ESX), Hover, EagleView (ESX) | **P1** (founder decision) |
| Cotality Claims Workspace (ex-Symbility/CoreLogic) | Insurance claims/estimating | "API integrations with top vendors" stated; no public docs found | Docs gated | Not public (partner) | Docs gated | magicplan exports FML file uploaded to a claim | Docs gated | Unknown | H | Med (carrier/adjuster-driven) | magicplan (FML), Hover | **P2** |
| Cotality DASH (ex-Next Gear) | Restoration job mgmt | No API mentioned | n/a | n/a | n/a | n/a | n/a | n/a | H | Med (restoration) | CompanyCam | **P2** |
| Roofr | Roofing measurement/proposals | No public API found | n/a | Partner-only (CompanyCam has one) | n/a | (CC: two-way jobs↔projects, photos→proposals) | n/a | n/a | H | Med (roofing) | CompanyCam | **P2** (BD) |
| EagleView | Aerial measurement | Yes, REST (Imagery, Property Data, **Measurement Orders**, TrueDesign) | OA2-CC (system-to-system) | Free dev account; go-live request | Yes (Measurement Orders, signed) | Order roof/wall reports; retrieve PDF/XML/JSON/DXF | Per-app limits (FAQ; numbers not shown) | Free dev account; reports paid per order | M | Med-High (roofing/exterior) | CompanyCam, SumoQuote | **P1** |
| Hover | 3D exterior capture (competitor and partner) | Yes, REST | OAuth 2.0 | Marketplace submission for public integrations | Yes | Create jobs/capture requests; measurements; images | Documented (values not retrieved) | Not covered | M | Med | n/a (has 42 integrations) | **P2** (co-opetition) |
| Encircle | Restoration documentation | Yes, REST (OpenAPI 3) | Bearer token (UUID) | Not documented | Yes (`/v1|v2/webhooks`) | **W: create property claims, structures, rooms, media upload, notes**; R: moisture/equipment | Not stated | Not stated | L-M | Med (restoration) | PSA lists Encircle; CC/magicplan don't | **P1** |
| Albiware (Albi) | Restoration CRM | No public API found | n/a | n/a | n/a | (CompanyCam has integration) | n/a | n/a | H | Med (restoration) | CompanyCam | **P2** |
| PSA (Canam Systems) | Restoration ERP | "Open API access" claimed; no public docs | Docs gated | Contact vendor | Unknown | Integrates Xactimate, XactAnalysis, Symbility, Encircle, Matterport, DocuSketch | Unknown | Unknown | H | Low-Med (larger restorers) | None of CC/magicplan/Hover | **P3** |
| SumoQuote | Roofing proposals | No public API found; Zapier | n/a | n/a | n/a | Partner integrations exist (CompanyCam, Hover, EagleView…) | n/a | n/a | M (via Zapier) | Med (roofing) | CompanyCam, Hover | **P2** |
| Roofle | Roofing instant-quote lead gen | **Not researched** (redirect to offers site; search budget exhausted) | — | — | — | — | — | — | — | Low (est.) | Unknown | **P3** |
| CompanyCam (not in brief; found in magicplan list) | Photo documentation (competitor and integration hub) | Yes, REST | OAuth 2.0 / access tokens (per help center) | "Registering an Application" path | Yes | **W: create project, add photo, upload document**; R: projects, photos, videos | Not retrieved | Not retrieved | L | High (most-integrated contractor photo app) | magicplan | **P0** (strategic) |

---

## 2. Per-platform sections

### 2.1 Procore
- **API:** REST over OAuth 2.0. The authorization-code grant exchanges a 10-minute one-use code at `login.procore.com/oauth/token`, and a sandbox host exists. [search excerpt] Sources: https://procore.github.io/documentation/oauth-auth-grant-flow, https://procore.github.io/documentation/oauth-endpoints (verified 2026-12-12)
- **Photos / files:** the Photos tool supports Create/Update of images. General file upload is a two-step direct-upload process. [search excerpt] Sources: https://procore.github.io/documentation/attachments, https://procore.github.io/documentation/tutorial-uploads (verified 2026-12-12)
- **Webhooks:** available; Procore notes a deprecation for project-directory update hooks. [search excerpt] Source: https://procore.github.io/documentation/webhooks (verified 2026-12-12)
- **Rate limits:** Procore runs an hourly (60-min) limit plus a 10-second spike limit, and reports both in response headers. 3,600/hr appears only as an example. 429 errors mean back off. [search excerpt] Source: https://procore.github.io/documentation/rate-limiting (verified 2026-12-12). A reseller claims the limit can be raised to 7,200 or 14,400 [3rd-party]: https://proconnector.hingepoint.com/support/throttle-limits/ (verified 2026-12-12)
- **Partner / marketplace:**
  - Listing requires signing the Partner Framework Agreement and Technology Partner Addendum.
  - Apps must pass the Procore Review Questionnaire, have at least one beta customer, and go through final validation.
  - Sources [search excerpt]: https://procore.github.io/documentation/marketplace-requirements, https://procore.github.io/documentation/listing-your-app, https://procore.github.io/documentation/marketplace-checklist (verified 2026-12-12)
  - Procore currently charges no fee for the Technology Partner Program but reserves the right to change that. This comes from a Procore partner FAQ hosted on Google Docs [search excerpt]. Confirm it in the Partner Program Guide: https://mkt-cdn.procore.com/downloads/guide/Procore_Partner_Program_Guide.pdf (verified 2026-12-12)
- **Developer portal:** developers.procore.com is a JS app, and doc bodies did not render for automated reading. Procore now advertises a "Procore Developer MCP" for AI-assisted development. [page] https://developers.procore.com/documentation/rate-limiting (verified 2026-12-12)
- **Competitors:** CompanyCam syncs Procore projects in and pushes photos back to Procore. It is listed in the Procore Marketplace and requires a CC Pro/Premium plan. [search excerpt] https://help.companycam.com/en/articles/6828457-integrate-companycam-procore (verified 2026-12-12)
- **Demand (High):** Procore dominates commercial GC workflows, and photo and drawing uploads are a natural fit for scans and plans.
- **Complexity (M):** OAuth, company/project scoping, two-step uploads and marketplace QA.

### 2.2 Autodesk Construction Cloud / APS
- **Custom integration setup:** the ACC account admin adds the APS Client ID under Account Admin → Custom Integrations. [search excerpt] https://help.autodesk.com/cloudhelp/ENU/Docs-Admin/files/account-administration/Custom_Integrations.html (verified 2026-12-12)
- **Photos API:** read-only in its first release (`POST photos:filter`, `GET photos/:id`) and accepts 3-legged OAuth only. [search excerpt] https://aps.autodesk.com/en/docs/acc/v1/reference/http/photos-getfilteredphotos-POST (verified 2026-12-12). Uploads would therefore go through Data Management / Docs file upload instead.
- **Rate limits:** set per minute and per endpoint. Exceeding them returns 429 with Retry-After. Numbers sit on per-API pages. [page] https://aps.autodesk.com/en/docs/acc/v1/overview/rate-limits/ (verified 2026-12-12)
- **Webhooks:**
  - Supported sources include Data Management (`dm.version.added`), Model Derivative, Cost Management, BuildingConnected, Forma Issues and Forma Reviews. [page] https://aps.autodesk.com/en/docs/webhooks/v1/developers_guide/overview/ (verified 2026-12-12)
  - Note the "Forma" naming: Autodesk is rebranding parts of ACC.
- **Pricing:**
  - From December 2025 there are four rated APIs: Automation, Model Derivative, Flow Graph Engine and Reality Capture. All other APIs are unrated. A Free tier replaces the 90-day trial. [search excerpt] https://aps.autodesk.com/blog/aps-business-model-evolution (verified 2026-12-12)
  - AEC Data Model API pricing took effect 2026-10-06, charging only for "Data Out". [page] https://aps.autodesk.com/blog/data-model-apis-included-subscriptions-plus-flexible-ways-scale (verified 2026-12-12)
  - The Autodesk product page calls the Free tier "non-commercial", which conflicts with the above. [search excerpt] https://www.autodesk.com/products/autodesk-platform-services/overview (verified 2026-12-12). **Founder decision:** confirm the commercial-use terms.
- **Competitors:** none found among CompanyCam, magicplan or Hover.
- **Demand (Med):** strong for architecture firms and BIM-centric GCs, lower for residential.
- **Complexity (M-H):** hub/project/folder model, admin provisioning step, and possible use of a rated API such as Model Derivative for model viewing.

### 2.3 Buildertrend (and CoConstruct)
- **No public developer portal.** Third-party profiles describe a partner-gated REST API with no self-serve keys. [3rd-party] https://apis.io/providers/buildertrend/, https://supergood.ai/api-report-card/buildertrend (verified 2026-12-12)
- **Marketplace:** the official page lists QuickBooks, Sage Intacct, Xero, Gusto, HubSpot, Salesforce, Pipedrive and Bluebeam. It shows no developer or partner application path, and CompanyCam, magicplan and Hover are not listed. [page] https://www.buildertrend.com/marketplace (verified 2026-12-12)
- **CoConstruct:**
  - Buildertrend acquired CoConstruct in February 2021. [search excerpt] https://buildertrend.com/press-releases/coconstruct-acquisition (verified 2026-12-12)
  - CoConstruct customers are migrating to Buildertrend. Projects can still be added through **March 31, 2027**, and historical data stays viewable. [page] https://coconstruct.com/migration (verified 2026-12-12)
  - **Do not build for CoConstruct.**
- **Demand (High), access (blocked):** reaching Buildertrend needs business development. CompanyCam's absence suggests Buildertrend is restrictive.

### 2.4 JobTread
- **Official page:** says the Open API keeps data in sync and supports triggers, and links docs at https://app.jobtread.com/docs. That page is JS-rendered and its content was not retrievable. [page] https://www.jobtread.com/integrations/open-api (verified 2026-12-12)
- **API shape [3rd-party]:**
  - Single endpoint `POST https://api.jobtread.com/pave` using "Pave", a GraphQL-like query language.
  - Grant key goes in `query.$.grantKey` and expires after 3 months of inactivity.
  - Webhooks are created in the UI and managed via the API.
  - Sources: https://www.usecarly.com/blog/jobtread-api/, https://truto.one/integrations/detail/jobtread/ (verified 2026-12-12)
- **Developer certification:** JobTread offers an API developer certification: https://www.jobtread.com/resources/training/certifications/api-developer (verified 2026-12-12, search result)
- **Competitors:** CompanyCam ("Integrate CompanyCam + JobTread") [page] https://help.companycam.com/en/collections/3768822-integrate. Hover [page] https://hover.to/integrations (verified 2026-12-12)
- **Demand (High):** JobTread actively targets CoConstruct refugees and remodelers.
- **Complexity (L-M).**

### 2.5 Fieldwire
- **API structure:** a Super API (accounts, API keys) at `client-api.super.fieldwire.com` plus regional project APIs (US/EU/CA, `/api/v3`). An API key is exchanged for a short-lived JWT. [page] https://developers.fieldwire.com/docs/getting-started.md (verified 2026-12-12)
- **Capabilities:** projects, attachments, sheet uploads (with a guide to uploading plans via the API), floorplans, tasks, photo bubbles, forms, RFIs and submittals. Webhooks are in **beta**. [page] https://developers.fieldwire.com/ (verified 2026-12-12)
- **Rate limits:** Tier 1 is 3,000 requests per 5 minutes. Tier 2 adds per-endpoint minute/hour limits read from headers. [page] https://developers.fieldwire.com/docs/rate-limiting.md (verified 2026-12-12)
- **Access:**
  - API access is not included in plans by default. It comes with Enterprise or as an add-on to Pro/Business/Business Plus through sales.
  - Developer access must be requested via support, and each account can hold up to 10 keys.
  - [search excerpt] https://help.fieldwire.com/hc/en-us/articles/205097173 (verified 2026-12-12)
- **Demand (Med):** specialty subs and GCs. Plan uploads fit well with Archisign floor-plan PDFs.

### 2.6 Houzz Pro
- **Integrations:** Houzz Pro lists Clipper, QuickBooks Online, calendars, video conferencing, Google Drive, a Gmail extension, Gusto (coming) and Zapier.
- **Zapier:** a "one-way integration" that brings data into Houzz Pro only, available on select packages. [page] https://pro.houzz.com/pro-help/r/what-integrations-does-houzz-pro-support (verified 2026-12-12)
- **No public Pro back-office API.** [3rd-party] https://supergood.ai/api-report-card/houzz-pro (verified 2026-12-12)
- **Demand (Med-High for designers):** we can push leads/projects in via Zapier, but cannot pull data or attach files programmatically.

### 2.7 Contractor Foreman
- **No public REST API**; Zapier is the only documented route. [3rd-party] https://supergood.ai/api-report-card/contractor-foreman, https://providers.apievangelist.com/providers/foreman/ (verified 2026-12-12)
- **CompanyCam integration:** photos sync only. [search excerpt] https://help.companycam.com/en/articles/7198505-integrate-companycam-contractor-foreman (verified 2026-12-12)

### 2.8 PlanRadar
- **Access:**
  - Open APIs are available to Pro and Enterprise accounts only, and the user needs the "API Access" permission.
  - The rate limit is 30 requests per minute per account.
  - Webhooks cover ticket, user and layer events.
  - Docs are in-app, under Settings → API Documentation with password confirmation, so they are effectively gated.
  - [search excerpt] https://help.planradar.com/hc/en-gb/articles/33438887517853-Core-API-Concepts, https://help.planradar.com/hc/en-gb/articles/36022032179357-Webhooks-in-PlanRadar-Connect (verified 2026-12-12)
- **Demand:** low in the US, medium in the EU/DACH.

### 2.9 Jobber
- **Rate limits [page]:**
  - Rack::Attack caps traffic at 2,500 requests per 5 minutes per app/account.
  - A GraphQL query-cost leaky bucket allows a 10,000-point maximum with a 500 points/s restore.
  - Collection queries should pass `first`/`last`; otherwise they are costed as 100 nodes.
  - https://developer.getjobber.com/docs/using_jobbers_api/api_rate_limits (verified 2026-12-12)
- **App Review [page]:**
  - Required only for the public marketplace. Draft apps work with up to 5 accounts indefinitely.
  - Review requires refresh-token rotation, an `APP_DISCONNECT` webhook subscription, a test account, a live demo meeting, and functional, UX and listing review.
  - https://developer.getjobber.com/docs/publishing_your_app/app_review_process/ (verified 2026-12-12)
- **File attachments:** no evidence found that the API can attach files to notes. Verify in GraphiQL before promising photo/PDF upload.
- **Competitors:**
  - CompanyCam (sub-collection) [page] https://help.companycam.com/en/collections/3768822-integrate (verified 2026-12-12)
  - magicplan via **Zapier**: Jobber request/quote/job creates a magicplan project, and floor-plan links/files can go back as a Note/Attachment through an extra Zap. [page] https://magicplan.app/integrations/jobber (verified 2026-12-12)
- **Demand (High):** the largest SMB home-service base.

### 2.10 Housecall Pro
- **API access and auth [page]:**
  - The API is open to Pros on MAX or XL plans, or to third-party software companies.
  - Pros use API keys. **Verified Integration Partners use OAuth 2.0 and sign contracts**; applications go to apideveloper@housecallpro.com.
  - Endpoints and webhooks include: create customers, jobs and employees; "create, get, or add attachments and links to jobs"; and events for jobs, estimates and customers.
  - https://docs.housecallpro.com/ (verified 2026-12-12)
- **Help center [page]:**
  - Keys can be created by Admins as full or read-only.
  - HCP does not support custom integrations.
  - https://help.housecallpro.com/en/articles/8505035-api-overview (verified 2026-12-12)
- **Competitors:** CompanyCam (photos/videos/files to the active Estimate/Job) [search excerpt] https://help.housecallpro.com/en/articles/5138242-companycam-integration-overview. magicplan [page] https://www.magicplan.app/integrations (verified 2026-12-12)

### 2.11 JobNimbus
- **Docs:** official docs are a Postman collection (https://documenter.getpostman.com/view/3919598/S11PpG4x). JobNimbus warns against building without coding experience. [page] https://support.jobnimbus.com/how-do-i-create-an-integration-using-jobnimbuss-open-api (verified 2026-12-12)
- **Details [3rd-party]:**
  - API key sent as a Bearer token.
  - Per-event webhooks.
  - API access is plan-gated.
  - https://supergood.ai/api-report-card/jobnimbus, https://rollout.com/integration-guides/jobnimbus/api-essentials (verified 2026-12-12)
- **Competitors:** CompanyCam, magicplan, Hover, SumoQuote. [page] CC help collection; https://www.magicplan.app/integrations; https://hover.to/integrations; https://docs.sumoquote.com/docs (verified 2026-12-12)

### 2.12 ServiceTitan
- **Access:**
  - Third-party developers get **only** an integration environment, through a Request Access form.
  - Developers must not ask customers to create users for them.
  - [page] https://developer.servicetitan.io/docs/getting-started/getting-access (verified 2026-12-12)
- **Rate limits:** 60 calls per second per app per tenant. Reporting APIs allow one identical report per minute. [search excerpt] https://help.servicetitan.com/docs/default-api-rate-limitsfor-regular-apis-and-reporting-apis (verified 2026-12-12)
- **Fees:** the App Marketplace Program requires **upfront annual dues by tier**, plus either a per-active-tenant connection fee or a revenue share. [search excerpt] https://www.servicetitan.com/legal/app-marketplace-program-guide (verified 2026-12-12)
- **Demand (Med-High), cost (High):** defer until we have mid-market trade customers asking.

### 2.13 ServiceM8
- **Rate limits:** 180 requests per minute and 20,000 per day per app+account, stated by ServiceM8 staff on its forum. [search excerpt] https://community.servicem8.com/t/unlisted-public-app-used-across-multiple-client-accounts-connection-caps-rate-limit-scope-and-removing-the-consent-screen-warning/1135 (verified 2026-12-12)
- **Add-on Store:**
  - OAuth 2.0 is required (Basic Auth apps are not listed).
  - Value criteria, naming rules, support and privacy requirements, and a pre-submission checklist all apply.
  - ServiceM8 may build competing features.
  - [page] https://developer.servicem8.com/docs/addon-store-requirements (verified 2026-12-12)
- **Job diary attachments:** documented. https://developer.servicem8.com/docs/attaching-files-to-a-job-diary (verified 2026-12-12, search result)
- **Competitors:** magicplan.

### 2.14 AccuLynx
- **Rate limits:** 30 requests per second per IP and 10 requests per second per API key. Increases go through the Partner Program form. [page] https://apidocs.acculynx.com/docs/rate-limits (verified 2026-12-12)
- **API keys:**
  - One key per company *location*, generated by an admin.
  - The Advanced API exposes all endpoints, and support covers troubleshooting only.
  - [page] https://apidocs.acculynx.com/docs/api-integrations-for-developers (verified 2026-12-12)
- **Partnerships:** software vendors apply through the Partnership Application. Webhook documentation appears in the nav. [search excerpt] https://apidocs.acculynx.com/ (verified 2026-12-12)
- **Competitors:** CompanyCam (featured), Hover, SumoQuote (via Zapier).

### 2.15 Leap (LeapToDigital: SalesPro and Leap CRM)
- **Product names:** the app is now "SalesPro, formerly Leap"; Leap CRM was formerly JobProgress.
- **No public developer portal found.**
  - Leap CRM issues tokens under Settings → Developers. [3rd-party] https://heavysettech.zendesk.com/hc/en-us/articles/49704423905683-Leap-CRM-Integration-Setup-Configuration-Guide (verified 2026-12-12)
- **Competitors:** CompanyCam (two articles), Hover (Leap CRM and Leap SalesPro), SumoQuote.

### 2.16 Salesforce / HubSpot / Pipedrive / Zoho CRM (horizontal)
- **Salesforce:**
  - API is on by default in Enterprise, Performance, Unlimited and Developer editions. Professional needs an add-on, and Essentials has none. [search excerpt] https://developer.salesforce.com/docs/atlas.en-us.api_rest.meta/api/intro_rest_compatible_editions.htm
  - Daily limit for Enterprise is 100,000 plus 1,000 per license. https://developer.salesforce.com/docs/platform/salesforce-app-limits-cheatsheet/guide/salesforce-app-limits-platform-api.html (verified 2026-12-12)
  - Security review for paid AppExchange apps: older docs list $2,550 plus a $150/yr listing fee; a newer version shows $999. Free apps pay nothing. [search excerpt] https://developer.salesforce.com/docs/atlas.en-us.244.0.packagingGuide.meta/packagingGuide/security_review_fees.htm (verified 2026-12-12)
- **HubSpot:**
  - Listing needs ≥3 active installs and OAuth only. Review takes up to 10 business days initially and ≤60 days in total.
  - Certification guidance is 100 requests per 10 seconds per account.
  - [search excerpt] https://developers.hubspot.com/docs/apps/developer-platform/list-apps/listing-your-app/app-marketplace-listing-requirements, https://developers.hubspot.com/docs/apps/developer-platform/list-apps/apply-for-certification/certification-requirements (verified 2026-12-12)
- **Pipedrive:**
  - Public apps go through approval (up to 21 business days) and need a developer sandbox plus the partner agreement.
  - Token-based daily limits apply, plus a 2-second burst window.
  - [search excerpt] https://pipedrive.readme.io/docs/marketplace-app-approval-process, https://pipedrive.readme.io/docs/core-api-concepts-rate-limiting (verified 2026-12-12)
- **Zoho CRM:**
  - Credits per 24-hour rolling window by edition.
  - Concurrency is 5 (Free) up to 25 (Ultimate).
  - [search excerpt] https://www.zoho.com/crm/developer/docs/api/v5/api-limits.html (verified 2026-12-12)
- **How competitors connect:** magicplan uses **Zapier** for HubSpot, with triggers creating projects and reports/images attached back to deals. [page] https://magicplan.app/integrations/hubspot (verified 2026-12-12). Ship a Zapier app first, and build native connectors only on demand.

### 2.17 Xactimate / XactAnalysis (Verisk)
- **PRS Ecosystem Partner Program [page]:**
  - Tiers are Registered, Select and Premier.
  - **Every partner** must sign a **two-year agreement with a minimum annual commitment**. That commitment pre-purchases transactions, typically per completed claim or job, on a tiered rate card. Overages are billed at the same rate.
  - A 5% uplift applies in year two, and a possible assignment fee applies.
  - Partners need a **security assessment**, **SOC 2 Type II**, **cyber and E&O insurance**, and a one-time setup fee.
  - No contract redlines are accepted at the Registered tier.
  - https://www.verisk.com/company/strategic-alliances/prs-partner-program/ (verified 2026-12-12)
- **Third-party data import:** Xactimate imports third-party data via the Sketch "Import" icon once a vendor account is set up. Some vendors accept only XactAnalysis-assignment requests. [search excerpt] https://xactware.helpdocs.io/l/enUS/article/g9066knrbq-requesting-data-from-third-parties (verified 2026-12-12)
- **magicplan's ESX export [page]:**
  - Carries sketch, room dimensions, doors/windows, objects, affected areas and photos with metadata.
  - One-way into Xactimate Online/Desktop.
  - Requires PRO and is limited to the US/CA.
  - https://magicplan.app/integrations/xactimate (verified 2026-12-12)
- **EagleView:** also delivers ESX files. [search excerpt] https://www.eagleview.com/wp-content/uploads/2026/06/ESX-Files-UserGuide.pdf (verified 2026-12-12)
- **API and ESX spec:** both gated (Docs gated — requires partner access).
- **Demand (High for restoration/insurance), cost (High).** See founder decisions.

### 2.18 Cotality (formerly CoreLogic): Claims Workspace / Symbility, DASH
- **Claims Workspace:**
  - The page mentions "robust API integrations with the top vendors" and a Guidewire Marketplace listing. Login goes to symbility.net.
  - No public developer docs were found: Docs gated — requires partner access.
  - [page] https://www.cotality.com/products/claims-workspace (verified 2026-12-12)
- **magicplan's Cotality export:**
  - Targets Claims Connect / Mobile Claims via **FML (Floorplan Markup Language) file** export, one-way.
  - [page] https://magicplan.app/integrations/cotality (verified 2026-12-12)
- **DASH:**
  - "Formerly known as DASH by Next Gear Solutions"; no API mentioned. [page] https://www.cotality.com/products/dash (verified 2026-12-12)
  - The Next Gear integrations page names no partners or API. [page] https://www.nextgearsolutions.com/integrations/ (verified 2026-12-12)
- **Competitors:** CompanyCam integrates with "Dash (Cotality)". [page] CC help collection (verified 2026-12-12)

### 2.19 Roofr
- **Public API:** none found. The /integrations page returns 404, and the homepage shows CompanyCam only as a "Featured Partner" logo. [page] https://roofr.com/ (verified 2026-12-12)
- **CompanyCam + Roofr:** two-way. Jobs and projects create each other, CC photos go to Roofr proposals, and Roofr measurement reports and signed proposals sync to CC. [page] https://companycam.com/integrations/roofr (verified 2026-12-12)
- **Access requires business development.**

### 2.20 EagleView
- **Developer platform [page]:**
  - Free developer accounts with self-serve sandbox data.
  - APIs: Imagery, WMTS, Property Data, Measurement Orders, TrueDesign.
  - Client-credentials auth and signed Measurement Orders webhooks.
  - https://developer.eagleview.com/ (verified 2026-12-12)
- **Measurement Orders API:**
  - REST. Place and adjust orders; retrieve PDF/XML/JSON/DXF/JPG; webhooks for status.
  - [page] https://developer.eagleview.com/documentation/measurement-orders/v1/overview (verified 2026-12-12)
- **Rate limits:** the FAQ says limits can be raised, but no numbers are visible. [page] https://developer.eagleview.com/support/faq (verified 2026-12-12)
- **Positioning:** complementary to our interior scans (exterior roof and walls) but competes on measurement.

### 2.21 Hover (competitor and possible partner)
- **Developer API:** OAuth 2.0; API-created jobs and capture requests; measurements download; webhooks; rate-limit doc; Marketplace submission for public integrations; Hover MCP. [page] https://developers.hover.to/docs (verified 2026-12-12)
- **Integrations:** 42 listed. [page] https://hover.to/integrations (verified 2026-12-12)

### 2.22 Encircle
- **OpenAPI 3 spec "Encircle Public API" v1.7.0 [page]:**
  - Bearer auth.
  - Endpoints include `POST /v1/property_claims`, `/structures`, `/rooms`, `POST /v1/property_claims/{id}/media`, `POST /v1/upload`, notes, moisture/equipment readings, property inspections, and `/v1|v2/webhooks`.
  - https://api.encircleapp.com/openapi_v3.json, viewer https://encircleinc.github.io/public-api/ (verified 2026-12-12)
- **Product page:** describes access to "jobs, rooms, media, notes, hydro data, events, and floor plan metadata". It gives no plan or pricing. [page] https://www.getencircle.com/home/api/ (verified 2026-12-12)
- **Best-documented restoration target:** room-level write fits Archisign scans directly.

### 2.23 Albi (Albiware), PSA, SumoQuote, Roofle
- **Albiware:**
  - The /api and /integrations pages return 404, and no public API was found. (verified 2026-12-12)
  - CompanyCam has an "Albiware" connection article. [page] CC help collection (verified 2026-12-12)
- **PSA (Canam):**
  - Claims "open API access" and integrates with Xactimate, XactAnalysis, CoreLogic Symbility, Encircle, Matterport and DocuSketch.
  - No public docs.
  - [page] https://canamsys.com/ (verified 2026-12-12)
- **SumoQuote:**
  - The docs index shows Zapier plus partner integrations (QXO, CompanyCam, EagleView, HOVER, JobNimbus, Leap, QuickBooks Online, RoofScope, Sunlight Financial, and AccuLynx via Zapier).
  - No public API docs.
  - [page] https://docs.sumoquote.com/docs (verified 2026-12-12)
- **Roofle:** the domain redirects to offers.roofle.com. **Not researched further** because the search budget ran out.

---

## 3. CompanyCam integration catalog (full)

### 3.1 Marketing page: companycam.com/integrations
All slugs present in the page HTML are listed below. "Load More" only reveals items that are already in the HTML. [page] https://companycam.com/integrations (verified 2026-12-12)

| Integration | Category shown |
|---|---|
| AccuLynx | CRM / FSM (featured) |
| Jobber | CRM / FSM (featured) |
| JobNimbus | CRM / FSM (featured) |
| JobTread | CRM / FSM (featured) |
| Leap | n/a (featured) |
| QuickBooks Online | Other (featured) |
| Roofr | Estimating / Proposals (featured) |
| ServiceTitan | CRM / FSM (featured) |
| Conduit For Contractors | CRM / FSM |
| Girderly | Other |
| Dispatch Scout | CRM / FSM |
| Notifi | CRM / FSM |
| RoofIT | n/a |
| Trussi | n/a |
| SalesAsk | Other |
| Tugger | Other |
| EagleView | Other |
| LeadPerfection | CRM / FSM |
| LeadScout | n/a |
| HighLevel | CRM / FSM |
| Zapier | "thousands more integrations" |
| Google Chrome extension | n/a |

### 3.2 Help-center "Integrate" collection (117 articles)
The collection is broader than the marketing page. [page] https://help.companycam.com/en/collections/3768822-integrate (verified 2026-12-12)

- **CRM & Sales:** Builder Prime, ClientTether, Contractors Cloud, ContractorFlow, DripJobs, Followup CRM, GiddyUp, Groundwork, LeadPerfection, MarketSharp, ProLine, SalesRabbit, serviceminder, Zoho CRM, LeadScout, HighLevel, HubSpot, improveit360, Pipedrive, Salesforce.
- **Field Service Management:** Aspire (via MindCloud), Contractor+, CQ, FieldPulse, HeyPros, Markate, SuccessWare, REIS, Workiz, Housecall Pro, Jobber, ServiceTitan.
- **Roofing & Restoration:** Albiware, Dash (Cotality), Dataforma, GAF Project, iRestore, Job-Dox, Leap, Roof Chief, Roof.Link, Roofr, Xcelerate Restoration Software, AccuLynx, JobNimbus, EagleView.
- **Developer & API:** custom integrations via API, access tokens and app keys, app registration, Zapier, Legacy API, **MCP Server**.
- **Backup & Storage:** Dropbox, Google Drive, Microsoft SharePoint.
- **Construction & Project Management:** Bolster, Contractor Foreman, ContractorHUB, JobTread, Knowify, Ressio, monday.com, Procore, Smartsheet.
- **Estimating / Proposals:** AtlasPro+, Beam, Estimate Rocket, One Click Contractor, PaintScout, SalesPro, SRS Roof Hub, SumoQuote, QXO (Beta), Hover.
- **Marketing & Reviews:** Merchynt (Paige), RealWork, Topline Pro, NiceJob, GetTheReferral.
- **Time Tracking / Scheduling:** Arrivy, busybusy, Supercrew, Google Calendar, Teamup.
- **Other:** Ingage, Inspect.Properties, IssueID, naturalForms, Siro.ai, Chrome Extension, Project Map It, OneClick Code, Rilla, Tugger, QuickBooks Online.

Notable absences: **Buildertrend**, Autodesk ACC, Fieldwire, Houzz Pro, PlanRadar, Xactimate/XactAnalysis (direct) and Encircle.

## 4. magicplan integration catalog (full)
magicplan lists 36 integrations. [page] https://www.magicplan.app/integrations (verified 2026-12-12)

| # | Integration | Category (as labeled) | Mechanism (where verified) |
|---|---|---|---|
| 1 | H2X | Project management | — |
| 2 | viaSocket | Project management | iPaaS connector |
| 3 | MILESEEY Tools | Measurement tools | — |
| 4 | QuickBooks | Accounting and billing | — |
| 5 | Floorplanner | Project management | — |
| 6 | Service Fusion | CRM | — |
| 7 | Xactimate® | Estimating | ESX file export, one-way, PRO, US/CA |
| 8 | Cotality™ | Estimating | FML file export, one-way, PRO |
| 9 | Tramex Moisture Meters | Moisture meters | — |
| 10 | Insta360 Cameras | 360 imaging | — |
| 11 | Ricoh 360° Cameras | 360 imaging | — |
| 12 | Stanley Laser Measures | Measurement tools | — |
| 13 | Stabila Laser Measures | Measurement tools | — |
| 14 | Leica DISTO Laser Measures | Measurement tools | — |
| 15 | DeWalt Laser Measures | Measurement tools | — |
| 16 | Bosch Laser Measures | Measurement tools | — |
| 17 | Asana | Project management | — |
| 18 | Box | Project management | — |
| 19 | CompanyCam | Project management | — |
| 20 | Dropbox | Project management | — |
| 21 | Gmail | Project management | — |
| 22 | Google Drive | File storage | — |
| 23 | Google Sheets | Project management | — |
| 24 | Housecall Pro | Project management | — |
| 25 | HubSpot | CRM | Zapier (two-way per Zap) |
| 26 | Jobber | Project management | Zapier |
| 27 | JobNimbus | CRM | — |
| 28 | OneDrive | File storage | — |
| 29 | Pipedrive | CRM | — |
| 30 | ServiceM8 | Project management | — |
| 31 | ServiceTrade | Project management | — |
| 32 | Slack | Project management | — |
| 33 | Trello | Project management | — |
| 34 | Zendesk Sell | CRM | — |
| 35 | Zoho CRM | CRM | — |
| 36 | Salesforce | CRM | — |

Mechanism sources: https://magicplan.app/integrations/xactimate, https://magicplan.app/integrations/cotality, https://magicplan.app/integrations/hubspot, https://magicplan.app/integrations/jobber (verified 2026-12-12).

**Observation:** magicplan's CRM/FSM breadth comes largely from Zapier recipes rather than native APIs. Its native depth sits in insurance file exports (ESX/FML) and in hardware: laser measures, moisture meters and 360 cameras.

## 5. Platforms surfaced from competitor catalogs but not in the brief
None of these were researched in depth. Priorities are provisional.

| Platform | Found in | Why it matters | Provisional priority |
|---|---|---|---|
| CompanyCam (as integration target) | magicplan | Contractor photo hub with an open REST API (create project, add photo, upload document, webhooks) and an MCP server | P0 |
| Zapier | CC, magicplan, Hover, SumoQuote | Covers the CRM long tail cheaply (magicplan's pattern) | P0 (covered by horizontal research) |
| QuickBooks Online | CC, magicplan | Estimates/invoices | P2 |
| Google Drive / Dropbox / OneDrive / Box / SharePoint | CC, magicplan | PDF/plan export destinations | P1 (cheap) |
| Builder Prime, MarketSharp, improveit360, Followup CRM, ProLine | CC, Hover | Remodeler sales CRMs | P2 |
| Workiz, FieldPulse, Service Fusion, ServiceTrade, Zendesk Sell | CC / magicplan | FSM/CRM long tail | P3 (via Zapier) |
| Xcelerate, iRestore, Job-Dox, Dataforma, Albiware | CC | Restoration job management | P2 |
| GAF Project, SRS Roof Hub, QXO, Roof.Link, RoofScope | CC, Hover, SumoQuote | Roofing supplier/manufacturer ecosystem | P2 |
| Bolster, Knowify, Ressio, ContractorHUB, monday.com, Smartsheet | CC | Project management | P3 |
| Laser measures (Leica DISTO, Bosch, Stanley, Stabila, DeWalt, MILESEEY) | magicplan | Bluetooth measurement input to scans (hardware SDKs) | P1 for a measurement product (separate research) |
| Tramex moisture meters, Insta360 / Ricoh 360 cameras | magicplan | Restoration documentation hardware | P2 |
| H2X, Floorplanner | magicplan | Design/engineering handoff | P2 |
| SketchUp, Matterport, DocuSketch | Hover, PSA | 3D/BIM handoff, competitor formats | P1 (SketchUp export likely matters to architects) |
| HighLevel, LeadPerfection, LeadScout, Conduit, Dispatch Scout, Notifi, Girderly, RoofIT, Trussi, SalesAsk, Tugger | CC | Marketing/lead tools | P3 |

## 6. Founder decisions required
1. **Verisk PRS partnership.** It means a 2-year minimum commitment, SOC 2 Type II, cyber/E&O insurance and a setup fee. Is the restoration/insurance segment core enough at launch to justify this? The alternative is to defer and offer PDF/CSV exports only.
2. **Zapier-first vs native.** Should we copy magicplan's approach (Zapier for CRM/FSM) and reserve native builds for Procore, JobTread, Jobber and CompanyCam?
3. **Buildertrend business development.** High demand, but there is no public API. Pursue a partnership conversation, or skip?
4. **ServiceTitan paid program.** Annual dues plus per-tenant or revenue-share fees. Defer until mid-market trade customers ask?
5. **APS commercial terms.** Confirm whether the Free tier covers commercial production use, and whether we would need rated APIs such as Model Derivative.
6. **CompanyCam stance.** Integrate (it is the largest contractor photo hub, and magicplan does) or treat it purely as a competitor?
7. **Customer-plan gating.** Fieldwire (sales add-on), Housecall Pro (MAX/XL) and PlanRadar (Pro/Enterprise) only work for customers on higher plans, so marketing must state these prerequisites.
