# Archisign legal and licensing research

Status: research draft · Prepared: 2026-12-12

> **Not legal advice.** This is a research summary to brief counsel. Every item in section 9 needs review by qualified counsel before launch, before signing any customer contract, and before publishing any marketing claim. License summaries are not substitutes for the license texts.

## Sourcing conventions

- Source tags like `[L12]` point to section 10. Every source was checked on **2026-12-12**.
- **Fetched** means the official page was read directly. **Search summary** means the item came from a search-engine result. **Local** means it was read from the installed package or repository files on 2026-12-12.
- **UNVERIFIED** marks an item that was not confirmed from an official source. The session's web-search budget ran out before every item could be checked; gaps are listed in section 9.3.
- Related documents:
  - `docs/research/open-source-audit.md` (repository provenance, branding purge, CI risk)
  - `docs/research/cad-format-feasibility.md` (CAD SDK technical choices)
  - `docs/research/business-model.md` (App Store payments)

---

## 1. Base repository obligations (fork of `wesbos/3d-model-anything`)

| Item | Terms | Obligation / restriction | Src |
|---|---|---|---|
| Source code and agent skill | MIT, "Copyright (c) 2026 Wes Bos" | Keep the copyright and permission notice in all copies or substantial portions, including in the app's acknowledgements screen if code ships in the binary. Add our own copyright line for new work; never remove his | `LICENSE` (Local) [L1] |
| `data/**` and `docs/images/thumb-1.png` | Excluded from MIT. `ASSETS-LICENSE.md` limits them to running and studying the example. No selling, sublicensing, standalone redistribution or implied endorsement | **Must not ship** in the app, the web viewer, marketing, App Store screenshots or training datasets. Exclude `data/` from product builds | `ASSETS-LICENSE.md` (Local) [L1] |
| Third-party logos and depicted products in demo data | "No trademark or artwork rights are granted" | Same exclusion | `ASSETS-LICENSE.md` (Local) [L1] |
| Generic material maps (Poly Haven, ambientCG) | Upstream says original licenses apply and that "a complete per-file provenance ledger has not yet been reconstructed" | Build a per-file provenance ledger (asset ID, source URL, license, download date) before any texture ships | `ASSETS-LICENSE.md`; `fetch_textures.py` (Local) [L1] |
| Poly Haven assets | **CC0**. Commercial use and redistribution allowed, no attribution required. Site content that is not an asset (logos, renders, text) is **not** CC0 | Fine to ship once provenance is confirmed. Don't use Poly Haven branding | Fetched [L2] |
| ambientCG assets | **CC0 1.0**. Commercial use allowed, no credit required | Same as above. Note that `fetch_textures.py` downloads directly from both sites. Bundle textures at build time; do not fetch them at runtime in the product | Fetched [L3] |

## 2. Current dependency licenses

Installed versions were read from `node_modules` and `package.json` (Local). Licenses were checked against the official repositories.

| Package (installed) | License | Used where | Obligations | Src |
|---|---|---|---|---|
| `three` 0.186.0 | MIT ("Copyright © 2010-2026 three.js authors") | Web viewer (runtime) | Keep the notice in the shipped bundle or in a third-party notices page | Fetched [L4] |
| `@dimforge/rapier3d-compat` 0.20.0 | **Apache-2.0** (confirmed) | Demo physics only | Keep the license and any NOTICE file. State changes if modified. Apache-2.0 includes a patent grant with a termination clause. `open-source-audit.md` plans to remove it with the demo | Fetched [L5]; Local |
| `gl-matrix` 3.4.4 | MIT | Dev | Notice if bundled | Local (`LICENSE`) |
| `pngjs` 7.0.0 | MIT | Dev | Notice if bundled | Local (`LICENSE`) |
| `@gltf-transform/core` 4.5.0 | MIT | Dev or tooling | Notice if bundled. Optional encoders it can call (Draco, meshoptimizer, Basis) have their own licenses; check them before adoption | Fetched [L6] |
| `vite` 8.3.5 | MIT | Build tool. Vite's own LICENSE lists bundled dependency licenses | Not shipped. Bundled output may include Vite runtime snippets, so keep the notice | Local |
| `typescript` 7.0.2 | Apache-2.0 | Build tool | Not shipped | Local |
| Transitive (npm) | MIT ×21, Apache-2.0 ×4, **MPL-2.0 ×2** (`lightningcss`), ISC ×1, BSD-3-Clause ×1 | Build-time | MPL-2.0 is file-level copyleft. Fine as an unmodified build tool. If modified and distributed, publish the modified files | Local scan of `node_modules` |
| Pillow (Python) | **MIT-CMU** | Skill scripts (server-side or offline) | Keep notices. Do not use the Secret Labs or author names for endorsement | Fetched [L7] |
| NumPy (Python) | **BSD-3-Clause**. **The macOS wheel bundles** OpenBLAS (BSD-3), the GCC runtime (**GPL-3.0-or-later WITH GCC-exception-3.1**) and **libquadmath (LGPL-2.1-or-later)** | Skill scripts | BSD notice. The bundled runtimes matter only if we **redistribute** NumPy binaries, for example in a desktop tool; then include their notices. Server-side use is not distribution | Fetched [L8]; Local (`numpy-*.dist-info/LICENSE.txt`) |
| Open3D (Python) | **MIT** ("Copyright (c) 2018-2026 www.open3d.org") | `reconstruct_bundle.py` (prototype) | Notice. The LICENSE file lists no third-party notices; the wheel's bundled libraries were **not audited (UNVERIFIED)**. Audit them before shipping Open3D binaries | Fetched [L9] |
| Apple frameworks (ARKit, RoomPlan, RealityKit) | Apple Developer Program License Agreement | iOS app | Governed by the Apple agreement; not reviewed in detail here | — |

**Action:** generate a third-party notices file (an SPDX or CycloneDX SBOM, plus an in-app "Acknowledgements" screen) as a CI artifact. Block GPL, AGPL and non-commercial licenses in CI with an allowlist.

## 3. Licensing traps for likely future dependencies

| Component | License (verified) | Risk for Archisign | Recommendation | Src |
|---|---|---|---|---|
| **CGAL** | Mixed: Kernel/Support roughly **LGPL-3+**; most geometric algorithms **GPL-3+**. A **commercial license** is available from GeometryFactory | GPL packages in the iOS app make the whole app GPL. That is incompatible with App Store distribution in practice (see 3.1). Server-side SaaS use is not "distribution" under GPL-3, but check per package | Commercial license, or server-only use after counsel review, or alternatives | Fetched [L10] |
| **LibreDWG** | **GPL-3.0-or-later**. Status: **beta**; the writer is usable only for R1.1–R2000 | GPL contamination if linked into the app or any distributed tool. The writer's format coverage is also weak | Avoid in the app. Server-side use is possible but legally and technically weak. Prefer the ODA SDK or APS | Fetched [L11] |
| **Open CASCADE (OCCT)** | **LGPL-2.1 with an additional exception**. The exception text is in each release; the page fetched does not describe it | LGPL on iOS: static linking needs relinkable object files or dynamic linking, plus the right to modify and replace. That is hard on iOS (see 3.1). Read the exception text in the chosen release | Server-side use preferred. Counsel to review iOS use | Fetched [L12] |
| **IfcOpenShell** | Core **LGPL-3.0**. **Bonsai** and **ifcsverchok** are **GPL-3.0-or-later**. Several components carry an unexplained asterisk | LGPL-3 adds "installation information" duties for user products. iOS distribution is problematic | Use server-side for IFC export. Never pull Bonsai or ifcsverchok code | Fetched [L13] |
| **COLMAP** | **New BSD**. Third-party dependencies "may affect the resulting COLMAP license" | Build options can pull in GPL or non-commercial components | Audit the build configuration. Pin a BSD-only configuration | Fetched [L14] |
| **OpenMVS** | **AGPL-3.0** | AGPL: network use triggers source disclosure, so **server-side SaaS use is a trap** | Avoid, or obtain a commercial license if the authors offer one (none was stated on the page fetched) | Fetched [L15] |
| **Original 3D Gaussian Splatting (Inria/MPII)** | **Non-commercial: research and evaluation only.** Commercial use needs Inria approval | Cannot be used in the product, including on servers | Do not use. Contact Inria only if needed | Fetched [L16] |
| **gsplat** (nerfstudio) | **Apache-2.0** | OK. Keep the notice. Check its CUDA and other dependencies | Preferred splatting library | Fetched [L17] |
| **ODA SDKs** (Drawings/DWG, IFC, and others) | Commercial membership. Published 2026 prices: **Sustaining $7,500 first year / $4,500 renewal**; **Founding $37,500 / $18,000**; Non-Commercial $375/$150 (in-house only). The join page says some fees depend on monthly active users | Membership rules include confidentiality and trademark terms (not reviewed). The Commercial-tier price could not be extracted (**UNVERIFIED**) | Counsel to review the membership agreement. Budget for Sustaining or higher. See `cad-format-feasibility.md` | Search summary [L18] |
| **Autodesk Platform Services (APS)** | Two tiers since Dec 2025: Free and Paid. Model Derivative, Automation, Flow Graph and Reality Capture are rated in **Flex tokens**, which expire 12 months after purchase. The simple-job rate conflicts between Autodesk pages (0.1 vs 1 token) | Platform dependency. APS terms of use were **not reviewed**. Output-ownership and data-use terms need counsel review | Counsel to read the APS Terms of Service before integrating | Search summary [L19] |
| **SketchUp C SDK** (Trimble) | The SDK's own license text was not retrieved. Forum answers say the SDK falls under Trimble's API terms and that commercial import is allowed (**UNVERIFIED**) | Redistribution of the SDK binaries, trademark use and fees are unknown | Obtain the agreement through the developer program; counsel review | Search summary [L20] |

### 3.1 App Store and the GPL

- In 2010–2011 the FSF took the position that App Store usage rules impose "further restrictions" that the GPL forbids. VLC for iOS (GPLv2) was **removed** after a contributor complained, and GNU Go was removed earlier [L21]. No later change of position was found (**search only; sources are from 2010–2011**).
- **Practical rule:** no GPL or AGPL code in the iOS binary, and no LGPL code unless counsel approves a relinking plan. GPL tools may run server-side, but **AGPL may not run server-side either** without releasing source [L15].

## 4. Privacy law

### 4.1 Why scans are personal data

LiDAR meshes, posed photos and depth frames of homes can capture faces, family photos, mail and documents (names, addresses), screens, medication, religious items, and vehicle plates. `photos.json` also stores camera poses, and the bundle may include **GPS or location**. Treat scans as personal data by default. Faces are not "biometric data" under GDPR unless processed "for the purpose of uniquely identifying" a person (Art. 9(1)) [L22]. Do not build face recognition.

### 4.2 GDPR (EU/EEA; the UK GDPR is broadly similar but **not researched**)

- **Roles.** For professional users (an architect or contractor scanning a client's home), the **customer is usually the controller** and **Archisign is the processor**, so we need an **Art. 28 DPA** [L23]. For our own account, billing and analytics data, Archisign is the controller. Counsel should confirm the role split, including for consumer users.
- **Lawful basis (Art. 6)** [L24]:
  - Account and service delivery: contract, Art. 6(1)(b).
  - Security and fraud prevention: legitimate interests, Art. 6(1)(f), with a balancing test.
  - Marketing analytics and AI training: **consent**, Art. 6(1)(a).
  - Bystanders and occupants captured in scans: the controller (our customer) needs a basis, typically legitimate interests. Give customers in-app notice templates.
- **Sub-processors (Art. 28(2)/(4)).** We need the controller's prior specific or general written authorisation. With general authorisation we must notify customers of changes and let them object, and we flow the same obligations down to sub-processors [L23]. Publish a sub-processor list covering cloud, GPU, LLM, email, error tracking and offshore drafting vendors. **Offshore human drafters are sub-processors** and need contracts plus transfer safeguards.
- **International transfers (Art. 46):** standard contractual clauses or other safeguards [L25]. The **EU-US Data Privacy Framework** was upheld by the General Court on 2025-09-03 (*Latombe*, T-553/23). An appeal to the Court of Justice (C-703/25 P, filed 2025-10-31) is **pending**, so the framework remains usable for now. Keep SCCs as a fallback [L26]. Transfers to drafting vendors in India or the Philippines need SCCs and transfer impact assessments.
- **DPIA (Art. 35).** Required where processing is "likely to result in a high risk", especially with new technologies [L27]. 3D capture of private homes, AI analysis and offshore human review together make a **DPIA strongly advisable**. Counsel should check national DPIA lists, which were not researched.
- **Data-subject rights and retention:** export, deletion, a retention schedule, and the minimisation features in section 4.6.

### 4.3 California (CCPA/CPRA)

The CPPA's regulations on **risk assessments, cybersecurity audits and ADMT** took effect **2026-01-01** [L28]:

- **Risk assessments:** compliance from 2026-01-01; attestations due by **2028-04-01**.
- **ADMT** used for significant decisions: from **2027-01-01**.
- **Cybersecurity audits:** due 2028–2030, by revenue band.

The applicability thresholds were **not re-verified this session**; counsel to confirm. Where Archisign acts for business customers, a **service-provider contract** is needed. AI processing of scans should be assessed for the risk-assessment triggers.

### 4.4 Other US state laws (summary)

- About **21 comprehensive state privacy laws** were counted as of April 2026 (FPF, via a syndicated article). The IAPP/FPF material notes **Oklahoma and Alabama** as 2026 additions. Indiana, Kentucky and Rhode Island took effect **2026-01-01** [L29]. Counsel should run a current map, because the IAPP tracker could not be fetched.
- These laws share common themes: privacy notices, opt-outs of sale, targeted advertising and profiling, **sensitive-data consent** (precise geolocation, biometrics), processor contracts and data-protection assessments.

### 4.5 Biometric laws (Illinois BIPA)

- BIPA requires a written policy and retention schedule plus informed written consent before collecting a "biometric identifier". A face-geometry scan counts.
- **SB 2979 (signed 2024-08-02)** limits recovery to **one violation per person** for repeated collection by the same method, and allows electronic signatures for consent. Damages stay at **$1,000 negligent / $5,000 intentional or reckless** per violation [L30]. Whether the amendment is retroactive was reported as decided by the Seventh Circuit; that report was not verified.
- The statute text could not be fetched (certificate error on ilga.gov), so the photograph exclusion is **UNVERIFIED**.
- **Risk is low if we never derive face geometry.** Face *blurring* with on-device detection that keeps no templates is probably outside BIPA, but counsel should confirm. Texas (CUBI) and Washington biometric laws were **not researched**.

### 4.6 Children's data

The product is professional and B2B. Rate it 4+ in the App Store, but the terms of service should require users to be 18+. Children may appear in scans of homes; this is covered by blurring and minimisation. COPPA was **not researched**.

### 4.7 Privacy-by-design recommendations

- Strip GPS from photo EXIF by default. Make location an opt-in, project-level setting.
- Offer an on-device "privacy pass" before upload: blur faces, documents and screens.
- Use the iOS file-protection class (see `open-source-audit.md` §6).
- Make scans private by default. Share links should expire.
- Provide a per-project retention setting and hard deletion across backups within a documented window.

## 5. Apple platform requirements

| Requirement | Summary | Src |
|---|---|---|
| Privacy policy (5.1.1(i)) | Link it in App Store Connect and in the app. It must list what is collected, all uses, third-party protections, retention, deletion and how to revoke consent | Fetched [L31] |
| Consent and purpose strings (5.1.1(ii), (iii)) | Purpose strings must "clearly and completely describe" the use. Request only data relevant to core features. Prefer pickers or the share sheet over full Photos access | Fetched [L31] |
| Recording indication (2.5.14) | Explicit consent plus a clear indicator when recording camera or other activity | Fetched [L31] |
| Location (5.1.5) | Explain the purpose in the app | Fetched [L31] |
| **Third-party AI (5.1.2(i))** | Clearly disclose sharing personal data with third parties, **"including with third-party AI"**, and obtain **explicit permission** first | Fetched [L31] |
| Privacy nutrition labels | Must disclose our own and SDK collection. **Photos or Videos**, **Precise Location** (three or more decimal places) and **Other User Content** apply. "Collect" means sent off-device and kept longer than needed to serve the request | Fetched [L32] |
| Privacy manifest (`PrivacyInfo.xcprivacy`) and required-reason APIs | Since **2024-05-01**, uploads that use required-reason APIs without approved reasons are **blocked**. Commonly used SDKs need their own manifests and signatures. The category list (UserDefaults, file timestamps, boot time, disk space, active keyboards) comes from general knowledge, because Apple's documentation page did not render (**partly UNVERIFIED**) | Fetched [L33] |
| App Tracking Transparency | Required only if we "track": link our data with other companies' data for advertising or share it with data brokers. Fingerprinting is prohibited. **Recommendation: no tracking SDKs, so no ATT prompt** | Fetched [L34] |
| Account deletion (5.1.1(v)) | In-app deletion of the account record, personal data and user content (deactivation alone is not enough). Revoke Sign in with Apple tokens. Tell users the timing and confirm completion. Guide users to cancel subscriptions | Fetched [L35] |
| Sign in with Apple / login (4.8) | If a third-party or social login is the primary account option, we must also offer an equivalent option that limits data to name and email, allows email hiding and does no ad tracking without consent. Exemptions include apps that use only our own account system, and enterprise apps that require an existing enterprise account | Fetched [L31] |
| Camera and location usage keys | `NSCameraUsageDescription` and the location keys are required. Missing keys reportedly cause the app to terminate on access; Apple's page did not render, so this comes from general knowledge (**UNVERIFIED**) | [L36] |

## 6. AI training and AI providers

### 6.1 Policy recommendations (draft)

1. **No training on customer scans, photos or documents by default.**
2. Training or product improvement requires **separate, opt-in consent**. It must not be bundled with the terms of service or gate paid features (Apple 5.1.1(ii) [L31]). It needs to be revocable in settings, scoped to de-identified or blurred data, and logged. For B2B, the **controller (our customer) must authorise** it, and the occupants of scanned homes cannot consent through us.
3. Show an explicit in-app permission before any personal data goes to a third-party AI (Apple 5.1.2(i) [L31]).
4. Keep a model and data register: which model, which provider, the retention terms and the purpose.
5. Run on-device inference first (consistent with `infrastructure-costs.md`).

### 6.2 Provider terms (fetched)

| Provider | Training on API data | Default retention | Zero / reduced retention | Src |
|---|---|---|---|---|
| **Anthropic** (Commercial Terms) | "Anthropic may not train models on Customer Content from Services" | API inputs and outputs deleted **within 30 days**. Exceptions: flagged content up to 2 years, plus legal holds and services such as the Files API | A ZDR agreement can override the default (separate article; terms not reviewed). A DPA is incorporated by reference | Fetched [L37, L38] |
| **OpenAI** API | Not used for training unless opted in (since 2023-03-01) | Abuse-monitoring logs up to **30 days** | **ZDR** and **Modified Abuse Monitoring** require approval. Some endpoints are not ZDR-eligible (files, assistants, conversations, fine-tuning) | Fetched [L39] |

**Action:** apply for ZDR, or the equivalent, with the chosen provider before sending any scan imagery. List each provider as a sub-processor.

## 7. Professional liability, standards and marketing claims

### 7.1 Disclaimers (draft themes for counsel)

- **Measurements:** stated as estimates with a displayed uncertainty. Not a survey and not for legal boundary, appraisal or permit use unless a professional verifies them. Accuracy depends on device and conditions.
- **Fire-safety and code observations:** informational only. **Not a certified inspection or code-compliance determination.** Don't use words like "inspection", "certified" or "compliant".
- **Estimates and takeoffs:** not a bid or quote. Material quantities and prices must be checked.
- **Human-assisted CAD:** state the scope, tolerances, level of development and turnaround. Include a liability cap and an acceptance window in the service terms.
- **AI output:** flag AI-generated content as such.

### 7.2 Standards claims

- **ANSI Z765** (square footage): CubiCasa markets a GLA report "aligned with the ANSI Z765 standard" [L40]. The standard's text and rules were **not verified** (search budget exhausted). Do not claim conformance until the standard has been purchased, implemented and tested. Prefer wording like "calculated using a method based on ANSI Z765-2021", reviewed by counsel.
- **IPMS:** the current standard is **IPMS: All Buildings** (published 2023-01-16), which supersedes the asset-class standards. The page makes no statement about certification or compliance claims [L41]. The same caution applies as for ANSI Z765.

### 7.3 Trademarks

- **Autodesk:** use our own product name with a referential phrase such as "for use with", "compatible with" or "runs on". Don't put Autodesk marks in our product, company or domain names. **DWG is treated as an Autodesk trademark.** Autodesk lists phrases like "works with DWG files" as a don't and "AutoCAD's native format" disclosure as a do. No compatibility logos may use DWG. Autodesk does not object to the `.dwg` extension or to compatible software [L42] (search summary; the guidelines page returned 403, so counsel should confirm the current text).
- **Other marks:** treat SketchUp, Revit, Archicad, IFC/buildingSMART, Matterport and others the same way. Use them nominatively only, with no logos without a license and an attribution line. Don't use competitor names in App Store keywords or ads without counsel review (not researched).
- **Apple:** follow Apple's marketing guidelines for "LiDAR", "iPhone" and the App Store badge (not researched).

### 7.4 Security claims

- SOC reports are CPA-performed attestation engagements under AICPA standards [L43]. **Claim "SOC 2" only after a Type 1 or Type 2 report has actually been issued.** Before then, say "designed with SOC 2 controls in mind" at most, with counsel approval. The same applies to ISO 27001 and to "GDPR compliant" (prefer "supports GDPR compliance").
- Competitors' practice: ArcSite advertises SOC 2 Type II, ISO 27001 and GDPR [business-model S12]. Polycam sells SOC 2 as an enterprise add-on [business-model S6].

## 8. Contract stack needed before launch (for counsel to draft)

- Terms of service (with a B2B variant)
- Privacy policy
- DPA with a sub-processor list and SCCs
- Human-CAD service terms (scope, SLA, liability cap)
- Acceptable-use policy (no scanning without the occupant's permission)
- In-app occupant and bystander notice template
- AI and data-use policy
- Third-party notices
- Offshore drafting vendor agreement (confidentiality, sub-processing, IP assignment, SCCs)

## 9. Items requiring counsel review

### 9.1 Highest priority

1. Controller/processor roles for scans of third-party homes, plus the DPA, DPIA and transfer impact assessments for offshore drafters.
2. IAP classification of human-assisted CAD and of Team plans; the US link-out position after the *Epic* remand (see `business-model.md` §4).
3. A dependency policy: GPL, AGPL and non-commercial bans; LGPL on iOS (OCCT, IfcOpenShell); the CGAL commercial license; ODA membership terms; APS and SketchUp SDK terms.
4. Disclaimers and limitation of liability for measurements, fire-safety observations, estimates and human CAD output. Insurance needs (professional or E&O, cyber); not researched.
5. AI consent flows under Apple 5.1.2(i), GDPR consent and CPPA risk assessments, plus ZDR contracts.

### 9.2 Also review

6. Standards claims (ANSI Z765, IPMS) and trademark usage (Autodesk/DWG, competitor names).
7. Biometric exposure from face blurring (BIPA, CUBI, Washington), and whether any AI feature could derive face geometry.
8. The US state-law applicability map, CCPA thresholds and the UK GDPR.
9. Wes Bos asset restrictions: confirm nothing from `data/` reaches builds or marketing; complete the texture provenance ledger; decide on the GitHub Pages workflow (see `open-source-audit.md`).
10. SOC 2 roadmap and the wording of security claims.

### 9.3 Not researched or unverified this session

- UK GDPR, COPPA, Texas and Washington biometric laws
- National DPIA lists
- CCPA thresholds
- The full text of ANSI Z765 and BIPA
- APS, SketchUp and ODA agreement texts
- Apple required-reason API page body and camera-key documentation (pages did not render)
- The Autodesk trademark page (403)

## 10. Sources (all verified 2026-12-12)

| ID | Source | URL | Access |
|---|---|---|---|
| L1 | Repo `LICENSE`, `ASSETS-LICENSE.md`, `fetch_textures.py` (upstream) | https://github.com/wesbos/3d-model-anything | Local copy read |
| L2 | Poly Haven license | https://polyhaven.com/license | Fetched |
| L3 | ambientCG license | https://docs.ambientcg.com/license/ | Fetched |
| L4 | three.js LICENSE | https://github.com/mrdoob/three.js/blob/dev/LICENSE | Fetched |
| L5 | rapier.js repository | https://github.com/dimforge/rapier.js | Fetched |
| L6 | glTF-Transform repository | https://github.com/donmccurdy/glTF-Transform | Fetched |
| L7 | Pillow LICENSE | https://github.com/python-pillow/Pillow/blob/main/LICENSE | Fetched |
| L8 | NumPy license | https://numpy.org/doc/stable/license.html | Fetched |
| L9 | Open3D LICENSE | https://github.com/isl-org/Open3D/blob/main/LICENSE | Fetched |
| L10 | CGAL license | https://www.cgal.org/license.html | Fetched |
| L11 | GNU LibreDWG | https://www.gnu.org/software/libredwg/ | Fetched |
| L12 | Open CASCADE Technology | https://occt3d.com/open-cascade-technology/index.html | Fetched |
| L13 | IfcOpenShell repository | https://github.com/IfcOpenShell/IfcOpenShell | Fetched |
| L14 | COLMAP license | https://colmap.github.io/license.html | Fetched |
| L15 | OpenMVS repository | https://github.com/cdcseacave/openMVS | Fetched |
| L16 | Inria 3DGS LICENSE | https://github.com/graphdeco-inria/gaussian-splatting/blob/main/LICENSE.md | Fetched |
| L17 | gsplat repository | https://github.com/nerfstudio-project/gsplat | Fetched |
| L18 | ODA membership pricing | https://www.opendesign.com/pricing ; https://www.opendesign.com/agreements/2026/en/ODA%20Membership%20&%20Extension%20pricing.pdf | Search summary |
| L19 | APS business model; APS pricing | https://aps.autodesk.com/blog/aps-business-model-evolution ; https://aps.autodesk.com/pricing | Search summary |
| L20 | SketchUp license and forum | https://sketchup.com/license/c/sketchup ; https://forums.sketchup.com/t/is-the-sketchup-sdk-free-to-use-for-me/220079 | Search summary |
| L21 | Computerworld: GPLv2 blocks VLC; Engadget: the GPL and the App Store | https://www.computerworld.com/article/1347653/gplv2-blocks-vlc-from-apple-s-app-store.html ; https://www.engadget.com/2011-01-09-the-gpl-the-app-store-and-you.html | Search summary |
| L22 | GDPR Art. 9 | https://gdpr-info.eu/art-9-gdpr/ | Fetched |
| L23 | GDPR Art. 28 | https://gdpr-info.eu/art-28-gdpr/ | Fetched |
| L24 | GDPR Art. 6 | https://gdpr-info.eu/art-6-gdpr/ | Fetched |
| L25 | GDPR Art. 46 | https://gdpr-info.eu/art-46-gdpr/ | Fetched |
| L26 | WilmerHale: CJEU to review DPF; EUR-Lex C-703/25 P | https://www.wilmerhale.com/en/insights/blogs/wilmerhale-privacy-and-cybersecurity-law-blog/20251201-european-court-of-justice-to-review-challenge-to-eu-us-data-privacy-framework ; https://eur-lex.europa.eu/eli/C/2025/6610/oj | Search summary |
| L27 | GDPR Art. 35 | https://gdpr-info.eu/art-35-gdpr/ | Fetched |
| L28 | CPPA announcement (2025-09-23) | https://cppa.ca.gov/announcements/2025/20250923.html | Fetched |
| L29 | FPF state-law report; IAPP tracker | https://fpf.org/blog/fpf-releases-third-annual-report-on-the-state-comprehensive-privacy-law-landscape/ ; https://iapp.org/resources/article/us-state-privacy-legislation-tracker | Search summary |
| L30 | Greenberg Traurig: BIPA update; Seyfarth: BIPA amendment | https://www.gtlaw.com/de/insights/2024/8/bipa-update-illinois-limits-liability-and-clarifies-electronic-consent-for-biometric-data-collection ; https://seyfarth.com/news-insights/bipa-legislative-update-governor-pritzker-signs-amendment-limiting-damages-to-a-single-recovery-1.html | Search summary |
| L31 | Apple App Review Guidelines | https://developer.apple.com/app-store/review/guidelines/ | Fetched |
| L32 | Apple App Privacy Details | https://developer.apple.com/app-store/app-privacy-details/ | Fetched |
| L33 | Apple news: privacy manifest enforcement (2024-02-29) | https://developer.apple.com/news/?id=3d8a9yyh | Fetched |
| L34 | Apple User Privacy and Data Use (ATT) | https://developer.apple.com/app-store/user-privacy-and-data-use/ | Fetched |
| L35 | Apple: Offering account deletion in your app | https://developer.apple.com/support/offering-account-deletion-in-your-app/ | Fetched |
| L36 | Apple: NSCameraUsageDescription | https://developer.apple.com/documentation/bundleresources/information-property-list/nscamerausagedescription | Page did not render (UNVERIFIED) |
| L37 | Anthropic Commercial Terms | https://www.anthropic.com/legal/commercial-terms | Fetched |
| L38 | Anthropic Privacy Center: data retention | https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data | Fetched |
| L39 | OpenAI: your data | https://developers.openai.com/api/docs/guides/your-data | Fetched |
| L40 | CubiCasa pricing (GLA report wording) | https://www.cubi.casa/pricing/ | Fetched |
| L41 | IPMS Coalition standards | https://ipmsc.org/standards/ | Fetched |
| L42 | Autodesk trademark guidelines | https://www.autodesk.com/company/legal-notices-trademarks/trademarks/guidelines-for-use | Search summary (page returned 403 when fetched) |
| L43 | AICPA SOC 2 | https://www.aicpa-cima.com/topic/audit-assurance/audit-and-assurance-greater-than-soc-2 | Fetched |
