# Horizontal Integrations Research: Accounting, Storage, Collaboration, Automation, Public API, MCP

Prepared for Archisign (scan, measure, estimate and photo-documentation SaaS). Research date: 2026-12-12.

**Conventions**
- Every factual claim carries a source URL and "verified 2026-12-12" (shortened to **[V]** inside the tables; the full source list is in each platform section).
- **"Secondary"** means the figure comes from a third-party summary because the vendor page would not render for automated fetch (Intuit's developer portal is JavaScript-only). Treat these as provisional until someone checks them on the vendor site.
- **"Not verified"** means we could not confirm the item from an official source in this pass. No capability or price is assumed.
- Demand, complexity and priority ratings are **analyst judgement**, not sourced facts. The reasoning is given for each.
- The web-search budget ran out late in this pass. Items flagged "Not verified" are the follow-ups to do next.

---

## 1. Master table

| Platform | Category | Public API | Auth | Approval / assessment | Webhooks | Read/Write for our use | Rate limits | Pricing (to us) | Complexity | Demand | Competitors integrating | Priority |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| QuickBooks Online | Accounting | REST (JSON) Accounting API [V] | OAuth 2.0, `com.intuit.quickbooks.accounting` scope (not verified on the rendered page) | App assessment questionnaire before production keys. Security review for App Store listing, then **annual** security assessment [V] | Yes. Migrating to CloudEvents format [V] | W: customers, estimates, invoices, attachments. R: customer/item lists | 500 req/min per realm; 10 req/s per realm+app; batch limits changing [V, search snippet of official page] | **App Partner Program** (from 28 Jul 2025). Builder $0 with 500k CorePlus (read) calls/mo. Silver $300/mo, Gold $1,700/mo, Platinum $4,500/mo (secondary). Core (write) calls free/unlimited | Med-High | **High** | CompanyCam [V], magicplan [V] | **P0** |
| Xero | Accounting | REST Accounting API [V] | OAuth 2.0. Granular scopes mandatory for apps created on/after 2 Mar 2026 (e.g. `accounting.invoices`) [V] | Starter/Core: none. Plus: certification. Advanced/Enterprise: certification + security assessment (initial + annual) [V] | Yes (event list not verified) | W: contacts, quotes, invoices. R: contacts/items | 60/min, 5 concurrent, 5,000/day per org (1,000/day on Starter); 10,000/min per app [V] | AUD/month: Starter free (5 connections), Core $35 (50), Plus $245 (1,000), Advanced $1,445 (10,000), Enterprise on application. Egress overage A$2.40/GB [V] | Med | Med (US), High (AU/NZ/UK) | magicplan: not listed [V]. CompanyCam: not listed [V] | **P1** |
| Stripe | Payments | REST [V] | Secret keys; Connect (Accounts v2; OAuth only on Accounts v1) [V] | Standard Stripe platform onboarding (no marketplace review found) | Yes (Stripe-signed events) | W: connected accounts, invoices, payment links. R: payment status | 100 req/s live (global); 25 req/s per endpoint default; read allocation 500 reads per transaction [V] | Connect "Stripe handles pricing": $0 platform fees. "You handle pricing": $2 per active account/mo + 0.25% + 25¢ per payout. Invoicing 0.4% (Starter) / 0.5% (Plus) per paid invoice on top of card fees [V] | Med | High (as an "invoice and get paid" feature) | Not listed by CompanyCam or magicplan [V] | **P1** |
| Google Drive | Storage | REST v3 [V] | OAuth 2.0. Use `drive.file` (non-sensitive, recommended) with Google Picker [V] | `drive.file`: lighter verification. `drive`/`drive.readonly` are **Restricted** and need annual CASA security assessment [V] | Push notifications (`changes.watch`, `files.watch`) [V] | W: create project folder, upload PDFs/photos/exports | 1M quota units/min per project; 325k/min per user; 750 GB/day upload per user [V] | Free (Standard Tier). Optional Scaled Tier is billed from **1 Apr 2027** above daily allowances ($0.10–$0.50 per 1K) [V] | Low-Med | **High** | magicplan [V] | **P0** |
| Dropbox | Storage | HTTP API v2 [V] | OAuth 2 + PKCE; short-lived tokens + refresh (`token_access_type=offline`) [V] | Production approval once 50 users link (2-week window, otherwise linking freezes); branding review [V] | Yes (not verified this pass) | W: upload to App Folder or chosen folder | Not published (not verified) | Free (not verified) | Low-Med | Med | magicplan [V] | **P1** |
| OneDrive / SharePoint (Microsoft Graph) | Storage | REST (Graph v1.0) [V] | Entra ID OAuth 2.0. Delegated `Files.ReadWrite` (least privilege); app-only `Sites.ReadWrite.All` [V] | **Publisher verification** (free; needs a Microsoft AI Cloud Partner Program account), otherwise user consent is blocked in many tenants [V] | Change notifications: driveItem (root on OneDrive for work/school), SharePoint lists; subscription lifetime under 30 days [V] | W: upload sessions (fragments in multiples of 320 KiB, under 60 MiB per request) [V] | 130,000 req/10 s per app globally; per-service SharePoint limits [V] | Free (no fees found) | Med | **High** (commercial/enterprise GC/architects) | magicplan: OneDrive yes, SharePoint not listed [V] | **P0** |
| Box | Storage | REST [V] | OAuth 2.0; JWT/CCG need enterprise admin authorization [V] | Admin may need to enable the app. App Center listing requirements not verified | Webhooks v2, dual-key HMAC-SHA256 [V] | W: upload, folders | 1,000 req/min per user; 240 uploads/min per user [V] | Free to us. Customer plans include 50k (Business/Business Plus) or 100k (Enterprise/Enterprise Plus) API calls/mo [V] | Med | Low-Med | magicplan [V] | **P2** |
| Slack | Collaboration | Web API + Events API [V] | OAuth v2; `chat:write` (+ `chat:write.public`) [V] | Marketplace review optional. **Non-Marketplace commercial apps** get throttled history reads since 29 May 2025. Marketplace requires 10+ active workspace installs (from Jul 2026) [V] | Events API | W: post notifications. R: none needed | `chat.postMessage` about 1 msg/s per channel [V]. `conversations.history` 1/min for non-Marketplace apps [V] | Free | Low | Med | magicplan [V] | **P1** |
| Microsoft Teams | Collaboration | Graph + Bot Framework + Workflows webhooks [V] | Entra ID. Channel post via Graph needs delegated `ChannelMessage.Send`. App-only only for migration [V] | Teams Store validation via Partner Center; publisher verification recommended before submission [V] | Graph change notifications (chatMessage, 3-day subscriptions) [V] | W: post project notifications | Graph global 130k/10 s [V] | Free | Med | Med | Not listed by magicplan or CompanyCam [V] | **P2** |
| Google Sheets | Collaboration | REST v4 [V] | OAuth. `spreadsheets` is **Sensitive**; `drive.file` non-sensitive works for app-created sheets [V] | Sensitive scope means Google verification (no CASA). Use `drive.file` to avoid it [V] | None native (use Drive push) | W: export takeoffs/estimates to a new sheet | 300 req/min per project; 60/min per user per project [V] | Free [V] | Low | Med | magicplan [V] | **P2** |
| Trello | Work mgmt | REST [V] | API key + token, or OAuth 2.0 with scopes like `read:board:trello` [V] | Power-Up listing review not verified | Yes. HMAC-SHA1 `X-Trello-Webhook`; 3 retries [V] | W: create card with link/PDF attachment | 300 req/10 s per key; 100 req/10 s per token [V] | Free (not verified) | Low | Low | magicplan [V] | **P3** |
| Asana | Work mgmt | REST [V] | OAuth 2.0 / PAT (detail not verified) | App directory requirements not verified | Yes. `X-Hook-Secret` handshake, HMAC-SHA256 `X-Hook-Signature`; at-most-once delivery [V] | W: create task with attachment | 150/min (free domains), 1,500/min (paid); 50 GET / 15 write concurrent [V] | Free (not verified) | Low | Low | magicplan [V] | **P3** |
| monday.com | Work mgmt | GraphQL [V] | OAuth / app tokens | Marketplace review in 4 phases incl. Burp scan, TLS 1.2+, HSTS; built-in monetization for new apps [V] | Yes (not verified this pass) | W: create item + file | Complexity 5M/min per app token; daily calls 200 (Free) to 25,000 (Enterprise) per customer account [V] | Free to build (marketplace revenue share not verified) | Med | Low-Med | Not listed [V] | **P3** |
| Zapier | Automation | Zapier Platform (CLI/UI) [V] | We expose OAuth 2.0 / API key | Public listing: app must be GA, owner-built, every trigger/action tested in live Zaps; partner tiers by active users (Silver 50, Gold 350, Platinum 3,000) [V] | Uses our REST hooks/webhooks | Triggers: scan/report/estimate ready. Actions: create project, upload photo | Our limits | Free to publish (no fee found) [V] | Med | **High** (long tail) | CompanyCam [V] | **P0** |
| Make | Automation | Custom Apps (JSON/IML) [V] | Our OAuth/API key | QA code review; test scenarios required; changes to approved apps need re-approval [V] | Instant triggers via our webhooks | Same as Zapier | Our limits | Not verified | Med | Med | Not listed [V] | **P2** |
| n8n | Automation | Community nodes (npm) [V] | Our OAuth/API key | Verified-node review up to 4 weeks; no runtime deps; provenance publish via GitHub Actions from 1 May 2026 [V] | Our webhooks | Same as Zapier | Our limits | Free. **Sustainable Use License** limits **embedding/reselling** n8n, not building a node [V] | Low-Med | Low-Med | Not listed [V] | **P2** |
| Archisign public REST API + webhooks | Platform | Ours | OAuth 2.0 (+ PATs) | n/a | Standard Webhooks (HMAC v1 / ed25519 v2a) [V] | R/W all core objects | Ours | n/a | Med-High | **High** (prerequisite for Zapier/Make/n8n/MCP) | CompanyCam (API + webhooks) [V]; magicplan (API docs) [V] | **P0** |
| Archisign remote MCP server | AI/agents | MCP Streamable HTTP, spec **2026-07-28** [V] | OAuth 2.1 resource server; PRM (RFC 9728); RFC 8707 audience; Client ID Metadata Documents [V] | Directory listings vary by client (not researched) | `subscriptions/listen`; MCP Events signed with Standard Webhooks [V] | R: projects, measurements, reports. W: create project, request export | Ours | n/a | Med | Med-High (rising) | magicplan "MCP (Claude & ChatGPT)" [V]; CompanyCam MCP (secondary) | **P1** |

---

## 2. Per-platform detail

### 2.1 QuickBooks Online (Intuit)
- **API:** QuickBooks Online Accounting REST API. Official docs: https://developer.intuit.com/app/developer/qbo/docs/get-started (portal is JavaScript-rendered, so content was confirmed through search snippets of official pages). Verified 2026-12-12.
- **Partner program and fees:**
  - The Intuit App Partner Program has four tiers: Builder, Silver, Gold and Platinum. Builder has no platform fees but is capped at 500,000 CorePlus calls/month. Paid tiers pay a flat monthly fee plus variable CorePlus fees. Source: https://developer.intuit.com/app/developer/qbo/docs/get-started/partner-faq (search-indexed text), verified 2026-12-12.
  - Platform service fees began 28 Jul 2025 (same FAQ, verified 2026-12-12).
  - Dollar amounts are **secondary**: Silver $300/mo (1M CorePlus credits, $3.50 per 1K over), Gold $1,700/mo, Platinum $4,500/mo.
  - Metering: Core means data-in (mainly POST/create-update) and is free and unlimited. CorePlus means data-out (mainly GET/query) and is metered. Only 2xx calls count.
  - The variable-fee waiver ran until 31 Oct 2025.
  - Source for the dollar amounts and metering: https://www.apideck.com/blog/quickbooks-api-pricing-and-the-intuit-app-partner-program, verified 2026-12-12. Intuit's own rate card (help.developer.intuit.com/s/article/platform-service-fees) would not render.
- **Premium APIs:** The Projects, Custom Fields and Sales Tax APIs need a paid tier (Silver+). Sources: https://developer.intuit.com/app/developer/qbo/docs/learn/premium-apis and the Apideck page above, verified 2026-12-12. The **Projects API matters to us** (mapping Archisign projects to QBO projects), so budget Silver if we need it.
- **Implication for us:**
  - Our workload is write-heavy: push customers, estimates, invoices and attachments. Writes are Core and free.
  - Reads (customer/item pickers, status polling) are CorePlus. Use webhooks, not polling, to stay inside Builder's 500k reads/month.
- **Approval and security:**
  - An app assessment questionnaire must be completed before production keys are issued.
  - App Store listing requires a security review, and listed apps need an annual security assessment.
  - Source: https://developer.intuit.com/app/developer/qbo/docs/go-live/publish-app/security-requirements (search-indexed text), verified 2026-12-12.
  - Hosting country and IP declaration is required (secondary: https://developers.apideck.com/connectors/quickbooks/docs/application_owner+app_compliance, verified 2026-12-12).
- **Rate limits:** 500 requests/min per realm ID and 10 requests/s per realm ID and app. Batch limits were revised in 2025. Source: https://developer.intuit.com/app/developer/qbo/docs/learn/limits-and-throttles (search snippet), verified 2026-12-12.
- **Webhooks:**
  - Supported. Intuit is migrating webhook payloads to CloudEvents, and apps that don't adapt will stop receiving notifications.
  - Sources: https://developer.intuit.com/app/developer/qbo/docs/develop/webhooks and https://blogs.intuit.com/?p=35371 (search snippet), verified 2026-12-12.
  - The legacy-format cutoff date was not verified.
- **Our use:** Create Customer, Estimate and Invoice from an Archisign estimate, attach PDF/photos, and sync status back through webhooks. Direction: Archisign to QBO (primary), QBO to Archisign (status).
- **Complexity:** Med-High (entity mapping, tax codes, items, CloudEvents migration, partner-program billing).
- **Demand:** **High**. QBO is the dominant SMB accounting tool among US contractors. Both CompanyCam (https://companycam.com/integrations) and magicplan (https://www.magicplan.app/integrations) list QuickBooks, verified 2026-12-12.
- **Commercial restrictions:** Tier fees and Premium-API gating apply, and US terms are in force. Whether Intuit restricts AI/ML use of API data was **not verified**.

### 2.2 Xero
- **API:** Accounting API. Pricing source: https://developer.xero.com/pricing, verified 2026-12-12.
- **Pricing (AUD per month, tax exclusive):**

  | Tier | Price | Connections | Included egress |
  |---|---|---|---|
  | Starter | Free | 5 | n/a |
  | Core | $35 | 50 | 10 GB |
  | Plus | $245 | 1,000 | 50 GB |
  | Advanced | $1,445 | 10,000 | 250 GB |
  | Enterprise | On application | Unlimited | Negotiated |

  - Overage is A$2.40/GB, and ingress (our writes) is unlimited.
  - Source: https://developer.xero.com/pricing, verified 2026-12-12.
- **Certification:**
  - Plus requires App Certification.
  - Advanced and Enterprise also need a security assessment, initial and annual.
  - Only Enterprise requires an App Store listing.
  - Source: https://developer.xero.com/faq/pricing-and-policy-updates, verified 2026-12-12.
- **Rate limits:** 5 concurrent, 60/min, 5,000/day per org (1,000/day on Starter), and 10,000/min per app. Same FAQ, verified 2026-12-12.
- **Scopes:**
  - Apps created on or after 2 Mar 2026 use granular scopes. `accounting.invoices` covers Invoices, Quotes and CreditNotes.
  - Broad scopes remain until September 2027.
  - Sources: https://developer.xero.com/documentation/guides/oauth2/scopes/ and https://developer.xero.com/faq/granular-scopes, verified 2026-12-12.
- **AI restriction:**
  - Reported prohibition on using Xero API data to train AI/ML models. Sources: https://www.theregister.com/2025/12/04/xero_api_fees_change/ (secondary) and the terms page https://developer.xero.com/xero-developer-platform-terms-conditions, verified 2026-12-12.
  - The exact clause text was not retrieved. Legal should review it before any cost-model or ML use of invoice data.
- **Webhooks:** Supported (https://developer.xero.com/documentation/guides/webhooks/overview/). The event list and signature details were **not verified** because the page did not render.
- **Our use:** Push Contacts, Quotes and Invoices with attachments. Writes are ingress, so they are unmetered.
- **Complexity:** Med. **Demand:** Med in the US, High in AU/NZ/UK (analyst judgement based on Xero's market).
- **Competitors:** Not on the CompanyCam or magicplan integration pages (verified 2026-12-12).
- **Cost note:** Plus (A$245/mo, certification) is needed once more than 50 customer orgs connect.

### 2.3 Stripe (Connect, Invoicing, Payment Links, Apple IAP interplay)
- **Connect pricing:**
  - "Stripe handles pricing": $0 platform fees.
  - "You handle pricing": $2 per active account/month plus 0.25% + 25¢ per payout.
  - Instant Payouts cost 1%.
  - Source: https://stripe.com/connect/pricing, verified 2026-12-12.
- **Accounts v2:** Configurations are merchant, customer and recipient. OAuth Connect needs Accounts v1. Source: https://docs.stripe.com/connect/accounts-v2, verified 2026-12-12.
- **Invoicing:** Starter 0.4%, Plus 0.5% per paid invoice, plus Payments fees. Quotes are only on Plus. Source: https://stripe.com/invoicing/pricing, verified 2026-12-12.
- **Payment Links:** Can be created via API with up to 20 line items, and support recurring prices. Source: https://docs.stripe.com/payment-links/api, verified 2026-12-12.
- **Rate limits:** 100 req/s live, 25 req/s sandbox, 25 req/s per endpoint. Read allocation is 500 reads per transaction (minimum 10k/month). 429 responses carry a `Stripe-Rate-Limited-Reason` header. Source: https://docs.stripe.com/rate-limits, verified 2026-12-12.
- **Apple IAP interplay:** Source for all points: https://developer.apple.com/app-store/review/guidelines/, verified 2026-12-12.
  - **Contractor-to-client payments** for real-world construction work fall under guideline 3.1.3(e). Those must use non-IAP methods (Stripe / Apple Pay), so Stripe Connect is compliant.
  - **Archisign's own subscription** unlocks digital functionality, so 3.1.1 requires IAP, except:
    - (a) 3.1.3(c) enterprise services sold directly to organizations ("Consumer, single user, or family sales must use in-app purchase").
    - (b) 3.1.3(b) multiplatform access, which still requires the item also be offered via IAP.
    - (c) US storefront apps may include external purchase links or buttons without an entitlement.
- **Our use:** "Get paid" on estimates. Stripe Invoice or Payment Link created on the contractor's connected account, with an optional application fee.
- **Complexity:** Med (KYC onboarding, disputes, webhooks). **Demand:** High, because contractors want deposits collected from the estimate (judgement).
- **Competitors:** Not listed by CompanyCam or magicplan (verified 2026-12-12).

### 2.4 Google Drive
- **Scopes:**
  - `drive.file` is "Recommended Non-sensitive" and covers files the app creates or the user picks via Google Picker.
  - `drive` and `drive.readonly` are **Restricted**.
  - Source: https://developers.google.com/workspace/drive/api/guides/api-specific-auth, verified 2026-12-12.
- **Restricted scopes:**
  - Verification with a demo video takes "several weeks".
  - A security assessment by Google-empanelled assessors (CASA) is required if data reaches a third-party server.
  - Re-assessment is due **every 12 months** after the Letter of Assessment.
  - Source: https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification, verified 2026-12-12.
- **CASA:**
  - Tier 2 self-scanning is deprecated, and an authorized lab or assessor validates the scan. Source: https://appdefensealliance.dev/casa/tier-2/tier2-overview, verified 2026-12-12.
  - **Cost is not published by Google.** Community reports range from about $540 to $4,500/yr (https://groups.google.com/g/google-apps-script-community/c/XgsHT2Fr7u8 and https://developers.google.com/health/app-verification, the latter citing $500–$4,500), verified 2026-12-12. Treat as an estimate.
  - **Recommendation: design for `drive.file` and avoid CASA entirely.** Creating per-project folders and uploading exports works with files and folders the app creates.
- **Quotas:**
  - 1,000,000 quota units/min per project and 325,000/min per user. Uploads are capped at 750 GB/day per user.
  - Push notifications are available through `changes.watch` and `files.watch`.
  - Source: https://developers.google.com/workspace/drive/api/guides/limits, verified 2026-12-12.
- **New Workspace API billing:**
  - Standard Tier stays free. Optional Scaled Tier charges from **1 Apr 2027** above daily allowances (Drive: 20M Light, 7M Medium, 4M Plus, 1M Premium) at $0.10/$0.20/$0.25/$0.50 per 1K.
  - From 1 Feb 2027, external AI agents calling REST APIs directly are held to Standard Tier quotas.
  - Source: https://developers.google.com/workspace/guides/quota-pricing, verified 2026-12-12.
- **Our use:** Archisign writes to Drive. Create a project folder, then upload PDF reports, photos, and DXF/IFC/OBJ exports.
- **Complexity:** Low-Med. **Demand:** High (Google Workspace is common in small firms; judgement).
- **Competitors:** magicplan (https://www.magicplan.app/integrations, verified 2026-12-12).

### 2.5 Dropbox
- **Developer guide** (https://docs.dropboxapi.com/dropbox-api/docs/developer-resources/developer-guide, verified 2026-12-12):
  - Apps start in development, with a 500-user ceiling.
  - Once 50 users link, the app has **two weeks** to get production approval, or linking freezes.
  - Access is either App folder or Full Dropbox. Least privilege is checked in review, and branding guidelines are enforced.
  - Chooser and Saver don't require production approval.
- **OAuth:** Short-lived access tokens, with refresh tokens via `token_access_type=offline`. PKCE is supported for public clients. Scopes include `files.content.write`. Source: https://developers.dropbox.com/oauth-guide, verified 2026-12-12.
- **Not verified:** rate-limit numbers, webhook payload details, upload-session size limits.
- **Our use:** Upload into an app folder or a chosen folder. **Complexity:** Low-Med. **Demand:** Med.
- **Competitors:** magicplan (verified 2026-12-12).

### 2.6 OneDrive and SharePoint (Microsoft Graph)
- **Publisher verification:**
  - Requires a verified Microsoft AI Cloud Partner Program account, and it is free: "Microsoft doesn't charge developers for publisher verification."
  - Since Nov 2020, users can't consent to most unverified multitenant apps when risk-based step-up consent is enabled.
  - Source: https://learn.microsoft.com/en-us/entra/identity-platform/publisher-verification-overview, verified 2026-12-12.
  - Microsoft 365 App Certification is a separate, optional programme (same page).
- **Upload:**
  - `createUploadSession`. Least-privilege delegated permission is `Files.ReadWrite`; app-only is `Sites.ReadWrite.All`.
  - Fragments must be multiples of 320 KiB and under 60 MiB per request, with 5–10 MiB recommended.
  - Source: https://learn.microsoft.com/en-us/graph/api/driveitem-createuploadsession?view=graph-rest-1.0, verified 2026-12-12.
- **Change notifications:**
  - driveItem: OneDrive for work/school is supported at root only. SharePoint lists are supported. Maximum lifetime is 42,300 minutes, and latency can reach 6 hours.
  - Source: https://learn.microsoft.com/en-us/graph/change-notifications-overview, verified 2026-12-12.
- **Throttling:** 130,000 requests per 10 s per app across tenants. 429 responses carry Retry-After. Source: https://learn.microsoft.com/en-us/graph/throttling-limits, verified 2026-12-12.
- **Our use:** Write to a SharePoint document library or OneDrive folder per project.
- **Complexity:** Med (tenant admin consent, Sites.Selected patterns). **Demand:** High for commercial contractors and architecture firms on M365 (judgement).
- **Competitors:** magicplan lists OneDrive, not SharePoint (verified 2026-12-12).

### 2.7 Box
- **Auth:** JWT and Client Credentials Grant always need admin authorization. OAuth 2.0 needs admin enablement only when certain enterprise settings are on. Source: https://developer.box.com/guides/authorization/, verified 2026-12-12.
- **Rate limits:** 1,000 API req/min per user, and 240 upload requests/min per user. Source: https://developer.box.com/guides/api-calls/permissions-and-errors/rate-limits/, verified 2026-12-12.
- **Customer-side API allowance:** 50,000 calls/month on Business and Business Plus, 100,000 on Enterprise and Enterprise Plus. Source: https://www.box.com/pricing, verified 2026-12-12. Our traffic consumes the **customer's** allowance.
- **Webhooks v2:** Primary and secondary HMAC-SHA256 keys, with rotation and no downtime. Source: https://developer.box.com/guides/webhooks/v2/signatures-v2, verified 2026-12-12.
- **Not verified:** App Center listing requirements.
- **Demand:** Low-Med (enterprise niche). **Competitors:** magicplan (verified 2026-12-12).

### 2.8 Slack
- **Posting:** `chat.postMessage` needs the `chat:write` scope. Slack generally allows 1 message per second per channel. Source: https://docs.slack.dev/reference/methods/chat.postMessage, verified 2026-12-12.
- **2025 rate-limit change:**
  - Since 29 May 2025, commercially distributed non-Marketplace apps are limited to 1 `conversations.history` request per minute, with at most 15 messages.
  - Marketplace and internal apps are unaffected.
  - Sources: https://docs.slack.dev/changelog/2025/05/29/rate-limit-changes-for-non-marketplace-apps and https://api.slack.com/changelog/2025-05-terms-rate-limit-update-and-faq, verified 2026-12-12.
  - Our notify-only use doesn't read history, so the impact is low.
- **Marketplace:**
  - From Jul 2026, apps need 10+ active workspace installs to submit. Source: https://docs.slack.dev/changelog/2026/09/01/slack-marketplace-install-requirement/, verified 2026-12-12.
  - Review also requires a demo video and the OAuth `state` parameter. Source: https://docs.slack.dev/slack-marketplace/slack-marketplace-app-guidelines-and-requirements/, verified 2026-12-12.
- **Our use:** Post "scan complete / report ready / estimate approved" messages with links.
- **Complexity:** Low. **Demand:** Med. **Competitors:** magicplan (verified 2026-12-12).

### 2.9 Microsoft Teams
- **Connectors retired:** Office 365 Connectors (including Incoming Webhook URLs) were retired 18–22 May 2026, and the replacement is Workflows webhooks. Sources: https://devblogs.microsoft.com/microsoft365dev/retirement-of-office-365-connectors-within-microsoft-teams/ and the Message Center entry MC1181996 (via https://mc.merill.net/message/MC1181996), verified 2026-12-12.
- **Graph channel posts:**
  - Delegated `ChannelMessage.Send` works. Application permission (`Teamwork.Migrate.All`) is for migration only.
  - Source: https://learn.microsoft.com/en-us/graph/api/channel-post-messages?view=graph-rest-1.0, verified 2026-12-12.
  - Proactive app-only notifications therefore need a Teams bot (detail not verified this pass) or a customer-created Workflows webhook URL.
- **Teams Store publishing:**
  - Goes through Partner Center with validation against marketplace certification policies. Microsoft gives a test report within about 24 working hours, and recommends completing publisher verification first.
  - From July 2026, channel-enabled apps need manifest schema 1.25 or later.
  - Source: https://learn.microsoft.com/en-us/microsoftteams/platform/concepts/deploy-and-publish/appsource/publish, verified 2026-12-12.
- **Complexity:** Med. **Demand:** Med. **Competitors:** Not listed by magicplan or CompanyCam (verified 2026-12-12).
- **MVP:** Accept a customer-pasted Workflows webhook URL (Low complexity) before building a Store app.

### 2.10 Google Sheets
- **Scopes:** `spreadsheets` and `spreadsheets.readonly` are **Sensitive**. `drive.file` is non-sensitive. Source: https://developers.google.com/workspace/sheets/api/scopes, verified 2026-12-12.
- **Quotas:** 300 read and 300 write req/min per project, and 60/min per user per project. No charge. Source: https://developers.google.com/workspace/sheets/api/limits, verified 2026-12-12.
- **Our use:** Create a new sheet with a room/area/takeoff schedule using `drive.file`, which keeps it in the non-sensitive verification path.
- **Complexity:** Low. **Demand:** Med (estimators live in spreadsheets; judgement).
- **Competitors:** magicplan (verified 2026-12-12).

### 2.11 Trello
- **Rate limits:** 300 req/10 s per API key and 100 req/10 s per token. 429 codes are `API_TOKEN_LIMIT_EXCEEDED` and `API_KEY_LIMIT_EXCEEDED`. Source: https://developer.atlassian.com/cloud/trello/guides/rest-api/rate-limits/, verified 2026-12-12.
- **Webhooks:** Creation is checked with a HEAD request to the callback. Payloads are signed with HMAC-SHA1 over body + callbackURL in the `X-Trello-Webhook` header. Delivery is retried 3 times. OAuth 2.0 is supported with scopes like `read:board:trello`. Source: https://developer.atlassian.com/cloud/trello/guides/rest-api/webhooks/, verified 2026-12-12.
- **Not verified:** Power-Up listing review.
- **Demand:** Low. Better served via Zapier. **Competitors:** magicplan (verified 2026-12-12).

### 2.12 Asana
- **Rate limits:** 150 req/min on free domains and 1,500 on paid. Concurrency is 50 GET and 15 write requests. 429 responses carry Retry-After. Source: https://developers.asana.com/docs/rate-limits, verified 2026-12-12.
- **Webhooks:**
  - Creation uses an `X-Hook-Secret` handshake, and deliveries carry an HMAC-SHA256 `X-Hook-Signature`.
  - Delivery is **at-most-once**, so a polling fallback is advised.
  - Source: https://developers.asana.com/docs/webhooks-guide, verified 2026-12-12.
- **Not verified:** app directory requirements.
- **Demand:** Low. Use Zapier. **Competitors:** magicplan (verified 2026-12-12).

### 2.13 monday.com
- **Limits** (source: https://developer.monday.com/api-reference/docs/rate-limits, verified 2026-12-12):
  - GraphQL complexity budget: 5M read + 5M write per minute for app tokens.
  - Daily calls by customer plan: Free 200, Standard 1,000, Pro 10,000, Enterprise 25,000.
  - Concurrency: 40 to 250 simultaneous requests depending on plan.
- **Marketplace:**
  - Review covers product, engineering, security, privacy and legal, and all domains must pass a Burp scan. TLS 1.2+ and HSTS are required.
  - New apps must use monday's built-in monetization.
  - Apps primarily built with no-code tools or AI-generated "vibe code" are ineligible.
  - Sources: https://developer.monday.com/apps/docs/submit-your-app and https://developer.monday.com/apps/docs/privacy-and-security (search-indexed text), verified 2026-12-12.
- **Demand:** Low-Med. **Competitors:** Not listed (verified 2026-12-12).

### 2.14 Zapier
- **Publishing requirements** (source: https://docs.zapier.com/platform/publish/integration-publishing-requirements, verified 2026-12-12):
  - The integration must be built by the API owner, and the app must be publicly launched (not beta or invite-only).
  - Every trigger, action and search must be tested in live Zaps with successful runs.
  - Zapier needs a non-expiring test account, and the integration must use production endpoints over HTTPS.
  - Naming must match our brand.
- **Partner tiers:** Bronze, then Silver at 50, Gold at 350, Platinum at 3,000 active users (or 350 with 20% QoQ growth). Evaluated quarterly. Source: https://docs.zapier.com/integrations/publish/partner-program, verified 2026-12-12.
- **Fees:** None stated (same pages).
- **Our use:**
  - Triggers via REST hooks: new scan, report ready, estimate approved.
  - Actions: create project, upload photo, create client.
- **Complexity:** Med (mostly depends on our public API). **Demand:** **High**, because it covers the long tail (Trello, Asana, monday, CRMs).
- **Competitors:** CompanyCam lists Zapier (https://companycam.com/integrations, verified 2026-12-12).

### 2.15 Make
- **Review prerequisites** (source: https://developers.make.com/custom-apps-documentation/app-review/prerequisites, verified 2026-12-12):
  - The app must cover a service Make doesn't already integrate.
  - Code requirements: sanitized secrets, error handling, a universal module, and pagination with a `limit` parameter.
  - Test scenarios must exercise every module and include one that produces an error.
- **Publishing:** Publishing is irreversible, and changes to approved apps need Make approval. Source: https://developers.make.com/custom-apps-documentation/app-review/overview, verified 2026-12-12.
- **Not verified:** developer fees. **Demand:** Med (strong in EU/agency segments; judgement).

### 2.16 n8n
- **Licence:**
  - The Sustainable Use License allows use "for your own internal business purposes" or non-commercial use. Redistribution is allowed only free of charge for non-commercial purposes. `.ee` files need an Enterprise licence.
  - Source: https://github.com/n8n-io/n8n/blob/master/LICENSE.md, verified 2026-12-12.
  - n8n's docs say disallowed use means selling a product whose value derives substantially from n8n. Source: https://docs.n8n.io/privacy-and-security/sustainable-use-license (search-indexed text), verified 2026-12-12.
- **Implications for Archisign:**
  - Publishing an `n8n-nodes-archisign` community node, which customers run in their own n8n, is fine.
  - **Embedding or hosting n8n inside Archisign** as a paid automation feature would need an n8n commercial/Embed licence.
  - Legal should confirm.
- **Community nodes:**
  - Package name must be `n8n-nodes-*`.
  - Verified nodes allow no runtime dependencies. From 1 May 2026 they must be published from GitHub Actions with provenance.
  - Creator Portal review takes up to 4 weeks.
  - Source: https://docs.n8n.io/integrations/community-nodes/build-community-nodes/, verified 2026-12-12.
- **Complexity:** Low-Med. **Demand:** Low-Med (technical users).

### 2.17 Archisign public REST API (design best practice)
- **Errors:** Use **RFC 9457 Problem Details**. Retry-related error semantics should follow the IETF Idempotency-Key draft: 400 when a required key is missing, 422 when a key is reused with a different payload, 409 when the original request is still in flight.
- **Idempotency:** Support an `Idempotency-Key` header on POST. The IETF draft is at -09 (21 Nov 2026), still a WG document (https://datatracker.ietf.org/doc/draft-ietf-httpapi-idempotency-key-header/, verified 2026-12-12).
- **Rate limiting:** Follow Stripe's documented pattern (https://docs.stripe.com/rate-limits, verified 2026-12-12):
  - 429 responses with a machine-readable reason header.
  - Separate global and per-endpoint limits.
  - Retry advice of exponential backoff plus jitter.
- **Other conventions (design guidance, not sourced claims):**
  - Resource-oriented, versioned URLs (`/v1/projects/{id}/scans`).
  - Cursor pagination.
  - `expand`/`include` parameters.
  - OAuth 2.0 authorization code + PKCE for third-party apps, PATs for scripts.
  - Scopes per resource (`projects:read`, `exports:write`).
  - OpenAPI 3.1 as source of truth.
  - Sandbox workspaces.
  - Changelog and a deprecation policy of at least 12 months.
- **Why first:** Zapier, Make, n8n and MCP all sit on top of this API. CompanyCam is moving partners to a new API and deprecating its legacy API in early 2027 (https://docs.companycam.com/docs/overview-1, verified 2026-12-12).

### 2.18 Outbound webhooks (Standard Webhooks)
- **Spec** (https://github.com/standard-webhooks/standard-webhooks/blob/main/spec/standard-webhooks.md, verified 2026-12-12):
  - Headers: `webhook-id`, `webhook-timestamp`, `webhook-signature`.
  - Signing: `v1` is HMAC-SHA256 over `msg_id.timestamp.payload`. `v2a` is ed25519 (`v1a` is deprecated).
  - Secrets use the `whsec_` prefix with base64 encoding. Multiple signatures are allowed, which supports key rotation.
  - Retries use exponential backoff with jitter over about 3 days. A `410` response disables the endpoint.
  - Payload shape is `{type, timestamp, data}`.
- **Adopters:** OpenAI, Anthropic, Twilio and GitLab, among others. MCP Events webhooks also use Standard Webhooks signing. Source: https://www.standardwebhooks.com/, verified 2026-12-12.
- **Recommendation:** Adopt as-is and use the reference libraries (TS and Python available, same source).

### 2.19 Remote MCP server
- **Current spec:**
  - Latest revision is **2026-07-28**. It removes protocol-level sessions and the `initialize` handshake (stateless), and adds `server/discover`.
  - Tasks moved to an extension. Roots, Sampling and Logging are deprecated. Dynamic Client Registration is deprecated in favour of **Client ID Metadata Documents**.
  - Source: https://modelcontextprotocol.io/specification/2026-07-28/changelog, verified 2026-12-12.
- **Auth** (source: https://modelcontextprotocol.io/specification/latest/basic/authorization, verified 2026-12-12):
  - The MCP server is an OAuth 2.1 resource server and MUST publish Protected Resource Metadata (RFC 9728).
  - Clients send the RFC 8707 `resource` parameter, and the server MUST validate token audience.
  - PKCE is required.
  - Insufficient scope gets a 403 with `WWW-Authenticate` scope challenges.
  - Tokens must never go in the query string.
  - Authorization servers SHOULD send `iss` (RFC 9207).
- **Competitors:**
  - magicplan lists "MCP (Claude & ChatGPT)" (https://www.magicplan.app/integrations, verified 2026-12-12).
  - A CompanyCam MCP endpoint is reported by a third party (https://supergood.ai/api-report-card/companycam, secondary, verified 2026-12-12).
- **Our use:** Read-mostly tools: list projects, get measurements and areas, fetch report links, create a project, request an export. Reuse the public API's OAuth server and scopes.
- **Complexity:** Med once the public API exists. **Demand:** Med-High and rising, since a direct competitor already ships one.

---

## 3. Competitor coverage summary
- **CompanyCam** (https://companycam.com/integrations, verified 2026-12-12):
  - Lists QuickBooks Online and Zapier, plus many trade CRMs and FSMs (JobNimbus, Jobber, ServiceTitan, AccuLynx, JobTread).
  - Has a public API with webhooks; the legacy API is deprecated in early 2027 (https://docs.companycam.com/docs/overview-1).
  - The integrations page does not list Xero, Stripe, storage platforms, Slack, Teams or work-management tools.
- **magicplan** (https://www.magicplan.app/integrations, verified 2026-12-12):
  - Lists QuickBooks, Google Drive, OneDrive, Dropbox, Box, Slack, Google Sheets, Trello, Asana, Xactimate, public API docs, and MCP.
  - Not listed: Xero, Stripe, Teams, monday, Zapier.
- **Other competitors:** Not researched in this pass.

---

## 4. Approval and assessment costs (founder sign-off list)

| Item | Cost | Recurs | Source (verified 2026-12-12) |
|---|---|---|---|
| Intuit App Partner Program (Silver tier, needed for Premium APIs such as Projects, or for >500k reads/mo) | ~$300/mo (secondary) | Monthly | https://www.apideck.com/blog/quickbooks-api-pricing-and-the-intuit-app-partner-program |
| Intuit app assessment, App Store security review, annual security assessment | Fee not published; engineering and possibly SOC 2 effort (secondary) | Annual | https://developer.intuit.com/app/developer/qbo/docs/go-live/publish-app/security-requirements |
| Xero Core then Plus as connections grow | A$35/mo, then A$245/mo + certification | Monthly / annual cert. | https://developer.xero.com/pricing |
| Google CASA (only if we use Restricted Drive scopes) | Not published by Google; community reports ~$540–$4,500/yr. **Avoid by using `drive.file`** | Annual | https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification |
| Microsoft publisher verification | Free (needs Cloud Partner Program account) | One-off | https://learn.microsoft.com/en-us/entra/identity-platform/publisher-verification-overview |
| Stripe Connect ("you handle pricing" model) | $2 per active account/mo + 0.25% + 25¢ per payout | Usage | https://stripe.com/connect/pricing |
| n8n embed (only if we host n8n for customers) | Commercial licence required (price not verified) | n/a | https://github.com/n8n-io/n8n/blob/master/LICENSE.md |
| Apple IAP for Archisign's own subscriptions | Platform commission applies to in-app digital sales (rate not researched here). US link-out allowed | Ongoing | https://developer.apple.com/app-store/review/guidelines/ |

---

## 5. Recommended priorities (analyst judgement)
- **P0:**
  - Public REST API + Standard Webhooks.
  - QuickBooks Online: estimates, invoices, customers, attachments; webhook-driven, write-heavy to stay within the Builder tier.
  - Google Drive (`drive.file` only).
  - OneDrive/SharePoint (with publisher verification).
  - Zapier.
- **P1:**
  - Stripe Connect payment links and invoices on estimates.
  - Xero.
  - Dropbox.
  - Slack notifications.
  - Remote MCP server (spec 2026-07-28).
- **P2:** Microsoft Teams (start with Workflows webhook URL), Box, Google Sheets export, Make, n8n community node.
- **P3:** Trello, Asana, monday.com. Cover them via Zapier/Make first.

---

## 6. Integration adapter framework (technology-agnostic; Postgres + TypeScript/Python compatible)

### 6.1 Provider interface (one adapter per platform)
```
interface IntegrationProvider {
  key: "qbo" | "xero" | "gdrive" | ...;         // stable id
  capabilities: Set<"files.write"|"folders.create"|"invoice.create"|"notify.post"|...>;
  auth: OAuthConfig | ApiKeyConfig;               // endpoints, scopes, PKCE, token_access_type, etc.
  rateLimitPolicy: { buckets: BucketSpec[]; parseHeaders(res): RateInfo };
  classifyError(res|err): "retryable"|"rate_limited"|"auth_expired"|"permanent"|"conflict";
  refreshToken(conn): Promise<TokenSet>;
  // Domain operations (only those in capabilities):
  ensureFolder(ctx, projectRef): Promise<ExternalRef>;
  uploadFile(ctx, folderRef, blobRef, meta): Promise<ExternalRef>;   // chunked/resumable inside
  upsertCustomer(ctx, customer): Promise<ExternalRef>;
  createEstimate / createInvoice(ctx, doc): Promise<ExternalRef>;
  postNotification(ctx, channelRef, message): Promise<ExternalRef>;
  // Inbound:
  verifyWebhook(headers, rawBody, secrets): boolean;
  parseWebhook(rawBody): NormalizedEvent[];
  healthCheck(conn): Promise<HealthResult>;
}
```
- **ctx** carries `tenantId`, `connectionId`, `idempotencyKey`, `traceId` and the logger.
- Adapters are **stateless**. All state lives in Postgres, and secrets come from the token vault.
- The core never calls vendor SDKs directly, only the interface.

### 6.2 Data model (Postgres)
- **`integration_connections`**
  - Columns: `id`, `tenant_id`, `provider`, `external_account_id` (realmId / tenantId / driveId), `status` (active | needs_reauth | disabled | error), `scopes[]`, `created_by`, `last_success_at`, `last_error_at`, `error_count`.
  - Constraint: `UNIQUE(tenant_id, provider, external_account_id)`.
- **`integration_tokens`**
  - Columns: `connection_id`, `ciphertext`, `wrapped_dek`, `kms_key_id`, `key_version`, `access_expires_at`, `refresh_expires_at`, `rotated_at`.
  - Kept separate from connections so only the token service role can read it.
- **`external_id_map`**
  - Columns: `tenant_id`, `provider`, `connection_id`, `local_type` (project | customer | estimate | file | folder), `local_id`, `external_type`, `external_id`, `external_version` (etag / SyncToken), `last_synced_hash`, `updated_at`.
  - Unique on (connection_id, local_type, local_id) and on (connection_id, external_type, external_id).
- **`sync_jobs`** (outbox/queue)
  - Columns: `id`, `tenant_id`, `connection_id`, `operation`, `payload_ref`, `idempotency_key` (UNIQUE per connection), `status`, `attempt`, `next_run_at`, `last_error_class`, `last_error_detail`, `locked_by`, `locked_until`.
- **`sync_log`** (append-only, partitioned by month)
  - Columns: `job_id`, `tenant_id`, `provider`, `direction` (outbound | inbound), `operation`, `request_summary` (redacted), `http_status`, `provider_request_id`, `latency_ms`, `outcome`, `at`.
- **`webhook_inbox`**
  - Columns: `id`, `provider`, `connection_id?`, `delivery_id` (UNIQUE per provider), `received_at`, `signature_ok`, `raw_body` (encrypted, TTL), `processed_at`, `error`.
- **`webhook_endpoints`** and **`webhook_deliveries`**, for our *outbound* Standard Webhooks:
  - Columns: `secret` (encrypted), `event_types[]`, `status`, `failure_count`, `disabled_at`.
- **Row-level security** on every table, keyed on `tenant_id`. Workers set `app.tenant_id` per job.

### 6.3 Token storage: envelope encryption with KMS
- **Encryption:**
  - Per-connection random 256-bit DEK, using AES-256-GCM with `connection_id` + `tenant_id` as AAD.
  - The DEK is wrapped by a KMS key (cloud KMS or HSM). Store `wrapped_dek` + `kms_key_id` + `key_version`.
  - Optional per-tenant KEK for enterprise customers.
- **Access:**
  - Decrypt only inside the token service. Short-lived DEK cache (<5 min) in memory, never logged.
  - Tokens are redacted in `sync_log` and error traces (Slack's Marketplace guidance also says tokens should never be logged; https://docs.slack.dev/slack-marketplace/slack-marketplace-app-guidelines-and-requirements/, verified 2026-12-12).
- **Rotation:** Rotate the KMS key, then lazily re-wrap DEKs. Re-encrypt on every refresh-token rotation.

### 6.4 Token refresh
- **Proactive:** Refresh when `access_expires_at - now < 5 min`. Reactive: on a 401, refresh once and retry once.
- **Single-flight per connection:** Use a Postgres advisory lock (`pg_try_advisory_xact_lock(hash(connection_id))`) or a row lock. This avoids refresh-token races, which matters for providers that rotate refresh tokens.
- **Persist first:** Store the new refresh token *before* using the new access token.
- **Failure:** On `invalid_grant`, set `status = needs_reauth`, pause that connection's jobs, and notify the tenant admin in-app and by email. Never hot-loop.

### 6.5 Retries: exponential backoff with full jitter
- **Formula:** `delay = random(0, min(cap, base * 2^attempt))`, with base 1 s, cap 15 min, and max 8–10 attempts. Then move to `dead_letter` with a manual "retry" action in the UI.
- **Retry on:** network errors, 5xx, 429, lock timeouts. Stripe documents 429 `lock_timeout` as retryable (https://docs.stripe.com/rate-limits, verified 2026-12-12). Graph upload guidance is to back off on 5xx and restart on 404 of a session (https://learn.microsoft.com/en-us/graph/api/driveitem-createuploadsession?view=graph-rest-1.0, verified 2026-12-12).
- **Do not retry:** 400/422 validation errors, or 403 scope errors (mark `needs_reauth` or `permanent`).
- **Honour Retry-After:** Always use the server's `Retry-After` when present. Asana and Graph send it (sources above).

### 6.6 Idempotency
- **Outbound:**
  - Idempotency key = `hash(tenant_id, provider, operation, local_id, local_version)`, stored on `sync_jobs` with a UNIQUE constraint.
  - Pass it natively where supported (e.g. Stripe `Idempotency-Key`; QBO `requestid` query param, not verified this pass).
  - Otherwise use **check-then-create via `external_id_map`**, plus a deterministic external marker (e.g. `PrivateNote`/memo containing the Archisign ID) so creates can be reconciled.
- **Inbound:**
  - Dedupe on `(provider, delivery_id)` in `webhook_inbox`.
  - Standard Webhooks recommends `webhook-id` as the idempotency key (spec link above).
- **Our own API:** Accept `Idempotency-Key` per the IETF draft semantics (400/409/422) and store responses for 24 h.

### 6.7 Webhook signature verification
- **Verify first:** Verify on the raw bytes before JSON parsing, with constant-time comparison.
- **Per-provider verifiers:**
  - Standard Webhooks HMAC/ed25519 (ours, MCP Events).
  - Box dual-key HMAC-SHA256 over body + `box-delivery-timestamp`.
  - Asana `X-Hook-Signature` (HMAC-SHA256 with the handshake secret).
  - Trello HMAC-SHA1 over body + callbackURL.
  - Graph `validationToken` echo plus `clientState` check.
  - Stripe signed events.
  - QBO/Xero signatures: implement per vendor docs (details not verified this pass).
- **Replay protection:** Reject timestamps outside ±5 min where a timestamp is provided.
- **Handshakes:** Asana `X-Hook-Secret` echo, Trello HEAD 200, Graph validation.
- **Fast ack:** Persist to `webhook_inbox`, return 2xx quickly (Asana expects a response within 10 s), and process asynchronously.
- **Delivery gaps:** Asana is at-most-once and Graph driveItem latency can reach 6 h, so run **periodic reconciliation polls** (delta queries / `changes.list`) as a backstop.

### 6.8 Rate-limit handling
- **Client-side token buckets** keyed `(provider, scope)`:
  - QBO: `realmId` (500/min, 10/s).
  - Xero: org (60/min, 5 concurrent, 5,000/day).
  - Slack: channel (~1/s).
  - Trello: token (100/10 s) and app key (300/10 s).
  - Graph: app (130k/10 s).
  - Sheets: user (60/min).
- **Implementation:** Buckets live in Redis or Postgres. Limits come from the adapter's `rateLimitPolicy` and are updated from response headers (e.g. Trello `x-rate-limit-*`, Graph `x-ms-throttle-*`).
- **Fair scheduling:** A per-tenant concurrency cap in the worker pool stops one large tenant from starving others under a shared app-level limit (Graph, Trello key, Stripe platform).
- **Metered APIs:** Track QBO CorePlus reads per month against the Builder cap and Xero egress GB per month. Alert at 70% and 90%.

### 6.9 Health monitoring
- **Per-connection health:** `last_success_at`, rolling error rate, `needs_reauth`, and token expiry horizon, plus a scheduled `healthCheck()` (cheap identity call) every 6–24 h.
- **Per-provider SLOs:** success rate, p95 latency, 429 rate, dead-letter count. Alert on provider-wide failure spikes to detect vendor outages or API changes.
- **Subscription keeper:** Renews expiring webhook subscriptions. Graph driveItem expires in under 30 days and Teams resources in 3 days (source in 2.6). Also handles Asana heartbeats.
- **Tenant UI:** Shows connection status, last sync and recent errors in plain language, with Reconnect and Retry buttons. Export the sync log for support.

### 6.10 Per-tenant isolation
- **Tenant scoping:** Every row carries `tenant_id`, enforced with RLS. Workers run jobs under the tenant context, and connections are never shared across tenants.
- **Separate OAuth apps:** Use separate OAuth client credentials for sandbox and production. Avoid Restricted scopes (Google), and use least-privilege scopes (Dropbox App Folder, Graph `Files.ReadWrite`, Drive `drive.file`).
- **Upload paths:** Files are streamed from object storage to the provider with short-lived signed URLs. No cross-tenant temp paths.
- **Audit trail:** Who connected or disconnected, scopes granted, and data sent (summary).
- **Data deletion:** Revoke tokens at the provider on disconnect, and purge tokens and inbox bodies under the retention policy. Google's CASA scope explicitly checks deletion on request (restricted-scope page above).

### 6.11 Sync semantics
- **Direction:** Default to one-way **Archisign to provider** for files and accounting documents. For status (invoice paid, estimate accepted) use **provider to Archisign** via webhooks with reconciliation.
- **Conflicts:** Avoid bi-directional field sync in v1. When needed, use `external_version` (etag/SyncToken) with optimistic concurrency; on conflict, last-writer-wins plus a sync-log entry.
- **Change detection:** Content hash (`last_synced_hash`) skips no-op updates, which saves metered reads/writes.
