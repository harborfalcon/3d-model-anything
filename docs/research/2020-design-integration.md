# 2020 Design Live and Design Flex (Cyncly): integration research for Archisign

Research date: 2026-12-12. Priority: HIGH. Kitchen and bath designers need this.
Companion raw notes: `_raw/twindo-cad-compatibility.md` (Twindo's full compatibility list and the per-app matrix).

Conventions
- Each claim cites a source ID from the Sources table at the end. Every source was fetched or checked on **2026-12-12 (verified 2026-12-12)**. Where Cyncly's support center blocked automated fetches (HTTP 403), the claim comes from the search engine's index summary of that page and is marked *(index summary)*.
- "Not publicly documented" means no public source found in this session states it.
- Nothing was downloaded, signed up for, or submitted. No vendor was contacted.

---

## 1. Executive summary

- **Design Flex is the successor to 2020 Design Live.** Cyncly says Flex is built on the same core and existing 2020 Design files keep working [C-BLOG]. Twindo switches its 2020 deliverable from Design Live v13 to **Design Flex v14** for orders placed on or after **2027-01-01** [T-2020]. **Archisign should target Design Flex v14.x.**
- **`.kit` is a proprietary, undocumented project format.** Third-party file references describe it only as the 2020 Design project file that opens only in 2020 Design [FI-KIT]. No public specification, schema or file SDK was found. Not publicly documented.
- **Cyncly has a developer portal** (developer.cyncly.com) running on Microsoft Azure API Management. It has sign-in and sign-up pages and an integrations contact address, but its API catalog is not publicly visible [C-DEV]. Whether any API covers room or design import into Design Flex is not publicly documented.
- **A working third-party precedent exists: magicplan.** Design Flex has a built-in **File > Import > From magicplan cloud** command, configured with a magicplan API key and customer ID in Design's Preferences [MP-2020]. That integration lives inside Cyncly's desktop software, so a comparable "From Archisign" route would need Cyncly to build or approve it. This is **partner approval**.
- **Neutral fallback: DWG.** Design imports AutoCAD DWG through an Import Wizard with layer, filter and dimension settings. DWG is supported up to **R27 (AutoCAD 2013)** *(index summary)* [C-ACAD3D]. Twindo ships 3D `.dwg` alongside `.kit` [T-2020]. Community posts describe DXF wall import as usable but laborious [SP-FORUM].
- **Platform and licensing:** Design Flex is a **Windows-native** desktop app. Cyncly says Apple Silicon Macs are incompatible and strongly discourages virtualization *(index summary)* [C-SYSREQ]. A licence is listed at **US$2,495/yr**, with US$2,995 including the Success Plan; a Foundation tier is about US$1,895/yr. Regional pages show slightly different prices [C-FLEX], [C-PRICE].
- **Twindo's position:** it delivers `.kit` plus 3D `.dwg` at its premium tier ($0.29/sq ft residential Starter, rising to $0.30 on 2027-01-01). Standard turnaround is about 2 business days for spaces up to 1,000 sq ft [T-PRICE], [T-2027], [T-TAT]. Twindo's site names no Cyncly partnership, and **how Twindo produces `.kit` files is not publicly documented** [T-2020], [T-PART]. Twindo describes its pipeline as AI with human-in-the-loop review [T-HOW].

**Most feasible path now:** ship a 2020-tuned **DWG/DXF** export (R2013-compatible, inches by default, clean layers) and validate it in a licensed Design Flex seat on a Windows PC. In parallel, **ask Cyncly about a cloud import integration like magicplan's** (needs founder approval). Offer a **human-assisted `.kit` tier** only if demand justifies a Design Flex seat and modeler time.

---

## 2. Product facts: 2020 Design Live vs Design Flex

| Topic | Finding | Source |
|---|---|---|
| Relationship | Flex is the new name and next chapter of 2020 Design, on the same core. Existing files continue to work. | [C-BLOG] |
| Migrating `.kit` projects | Existing 2020 Design Live projects can be imported into Design Flex one at a time, as `.kit` files through the Designs tab. | [C-BLOG-SR] *(index summary)* |
| Current version | Design Flex v14.10 is listed in Cyncly's customer center. Features named: Cycles rendering, cloud manufacturer catalogs, per-showroom payments. | [C-V14] |
| Version compatibility | Twindo says 2020 Design Live is not backward compatible, so a `.kit` for v13 will not open in earlier versions. | [T-2020] |
| Deployment | Desktop software plus cloud services: cloud catalogs, cloud rendering, real-time collaboration. | [C-BLOG], [C-FLEX] |
| OS | Windows 10/11 64-bit. Not native on macOS. Apple Silicon listed as incompatible; Parallels-style virtualization strongly discouraged. | [C-SYSREQ] *(index summary)*, [C-ONB] *(index summary)* |
| Recommended hardware | Intel i7 8-core or Ryzen 7, 16 GB RAM, NVMe with 30 GB free, dedicated GPU (for example RTX 3050). | [C-ONB] *(index summary)* |
| Price | Design Flex US$2,495/yr (US$2,995 with Success Plan). Foundation about US$1,895/yr. Regional pages differ slightly. Free trial offered. | [C-FLEX], [C-PRICE] |
| Audience | Professional designers. Homeowners see the results, not the tool. | [C-BLOG-SR] *(index summary)* |

## 3. What Design Live / Flex can import

| Import route | What it does | Fidelity | Source |
|---|---|---|---|
| **AutoCAD DWG (3D/2D)** via File > Import, AutoCAD Drawing (*.dwg) | Import Wizard with layer, filter and dimension-type settings. Supported **up to DWG R27 (AutoCAD 2013)**; newer files must be saved down first. | Geometry. Imported linework is a guide; native walls are not confirmed. | [C-ACAD3D] *(index summary)* |
| DWG/DXF (older community guidance) | Forum tip: File > Import, choose DWG, adjust layers. A 2017 reply says AutoCAD 2012 was the last importable version, which may be outdated. Another user found 2D DXF wall import inaccurate and laborious. | Low to medium | [SP-FORUM] *(index summary)* |
| Other import types | A 2020spaces forum reply lists `.dwg`, `.dxf`, `.xml`, `.skp` and `.json` as importable into Design. This is unofficial and unverified against current Flex docs. | Unknown | [SP-FORUM] *(index summary)* |
| **SketchUp model** | Cyncly support article "Import a Trimble SketchUp model" for Design Flex. This brings in models or objects, not room shells. | Geometry as an object | [C-SKP] *(title only; fetch 403)* |
| **magicplan cloud** | File > Import > From magicplan cloud. The user selects floor plans and a wall placement zone (inside, outside or both). Requires a magicplan Report or PRO subscription for the API key. magicplan side: Share/Export, then choose the Design Flex/Cyncly account. | Walls from the plan. Whether doors, windows or cabinets transfer is not stated. | [MP-2020], [C-MP] *(index summary)* |
| **2020 `.kit` project** | Native project open/import (Design Live to Flex migration). | Full native | [C-BLOG-SR] *(index summary)* |
| Room template DXF (**2020 Fusion**, a different product) | Insert > Import Template, then the AutoCAD Import Wizard lets you choose layers; used as a guide to draw walls. | Guide only | [C-FUSION] *(index summary)* |
| Cyncly Scan / Room Survey | Cyncly's own LiDAR iPhone app feeds **Winner Flex, Spaces Flex, Innoplus** (and SimpliPlan via Room Survey). Design Flex is **not** named. | n/a for Flex | [C-SCAN] |

Twindo's 2020 deliverable for comparison: `.kit` (Live v13, moving to Flex v14) + 3D `.dwg` (+ `.dae` per sample details). Contents: walls, doors, windows, bath fixtures, cabinets, countertops, built-in appliances, stairs. LOD 200. [T-2020], [T-SAMP]

## 4. The `.kit` file

- **What it is:** the 2020 Design project file, holding the full CAD project for a kitchen or bath design. Developer: 20-20 Technologies (now Cyncly). Only 2020 Design Live / Flex opens it [FI-KIT], [C-BLOG].
- **Format documentation:** none found. No public spec, schema, SDK or file-writing library. **Not publicly documented.**
- **Version coupling:** versions are not backward compatible [T-2020]. Any producer would have to track Cyncly's release cadence (v13, then v14.x).
- **Catalog dependency (inference, not verified):** 2020 designs place manufacturer catalog items, and cloud catalogs are now part of Flex [C-V14]. A `.kit` containing real cabinets would need valid catalog references, which a third party cannot produce without Cyncly's catalog data. This is an inference to test with Cyncly.
- **Not acceptable:** renaming a DWG, JSON or other file to `.kit`. Archisign will not do this.

**Classification for Archisign writing `.kit` directly: Requires partner approval.** No public format or SDK exists, so this is not feasible without Cyncly's cooperation.

## 5. Cyncly developer and partner channels

| Channel | Finding | Source |
|---|---|---|
| Developer portal | developer.cyncly.com is an Azure API Management developer portal with APIs, Products, Sign-in and Sign-up pages and an integrations contact address. The catalog is rendered client-side and was not visible without an account. | [C-DEV] |
| Published APIs for Design Flex room import | Not publicly documented. | [C-DEV] |
| Formal technology-partner program terms | Not publicly documented. No public page describing eligibility, fees or certification was found. | [C-DEV], search 2026-12-12 |
| Existing third-party scan integration | magicplan: built into Design's File > Import menu and configured in Design's Preferences. magicplan's help center calls it "our integration". Who built it and under what agreement is not stated. | [MP-2020], [C-MP] *(index summary)* |
| Twindo | No Cyncly partnership stated on Twindo's site or partner page. Twindo delivers `.kit`; its method is not publicly documented. | [T-2020], [T-PART] |
| CubiCasa | No 2020 Design integration found. | search 2026-12-12 (no result) |
| Cyncly's own scanning | Cyncly Scan (iPhone LiDAR), announced 2024-10-23, for Winner Flex, Spaces Flex and Innoplus. Cyncly is building first-party scanning for some products and could see a scanning partner for Flex as competition or as complementary. | [C-SCAN] |

## 6. Integration paths for Archisign (ranked)

| # | Path | What Archisign builds | Requirements | Fidelity expectation | Classification |
|---|---|---|---|---|---|
| 1 | **2020-tuned DWG/DXF export** | DWG saved in R2013 (AC1027) format, or DXF. Separate layers for wall faces, wall centerlines, doors (blocks with swing), windows, cabinets/counters (2D footprints + 3D solids or meshes), appliances, ceiling height notes. Units default to inches with a metric option. | Our own DWG/DXF writer (the DWG track covers library choice). A **Design Flex licence + native Windows PC** to validate. | Accurate dimensions and room shape as a reference or guide. Designers likely still place native walls and catalog cabinets by hand. Native wall creation from DWG is unconfirmed. | **Requires commercial licensing** |
| 2 | **Cloud import integration** like "From magicplan cloud" | An Archisign cloud API exposing room geometry (walls, openings, heights). Cyncly would add a "From Archisign" import in Design Flex. | Cyncly agreement and engineering on their side. Archisign cloud backend and auth. | Probably walls plus openings, as with magicplan. Cabinets unlikely unless Cyncly maps them. | **Requires partner approval** |
| 3 | **Native `.kit` writer** | A file writer for `.kit`. | Cyncly-provided spec or SDK and catalog access, under agreement. | Full native, design-ready. | **Requires partner approval** |
| 4 | **Human-assisted `.kit` service** (Twindo-style) | Archisign scan + measurements sent to trained modelers who rebuild the room in licensed Design Flex and save `.kit` (+ DWG). | Design Flex seat(s), Windows PCs, trained staff or contractor, SLA. Licence terms for commercial production on behalf of clients need legal review; not publicly documented. | Native and design-ready, LOD 200-like. Turnaround hours to days. | **Requires professional human assistance** |
| 5 | SketchUp model import into Flex | Our SKP export used as an object or reference inside Flex. | SKP writer (see the SKP track) + Flex licence. | Reference geometry only. | **Experimental** |
| 6 | Cyncly Scan / Room Survey route | n/a. Cyncly's own app; Design Flex not listed. | n/a | n/a | **Not currently feasible** |

### Recommendation
1. **Now (no partner needed):** build path 1 and validate it end-to-end in Design Flex v14.x (Section 8). Market it as a "2020 Design-ready DWG", never as a native `.kit`.
2. **In parallel (founder decision):** contact Cyncly through the integrations address listed on its developer portal to ask about (a) a cloud import integration like magicplan's (path 2) and (b) any `.kit`/design-file SDK (path 3). Do not promise either to customers until Cyncly confirms in writing.
3. **Optional premium tier:** path 4, if kitchen and bath customers will pay roughly Twindo's price (about $0.29-0.30/sq ft, $20 minimum). Compete on turnaround and Archisign's measurement accuracy.

## 7. Requirements summary

| Requirement | Path 1 DWG | Path 2 Cloud | Path 3 `.kit` | Path 4 Human |
|---|---|---|---|---|
| Cyncly commercial agreement | No | Yes | Yes | Possibly (licence terms) |
| Design Flex licence | Yes, for testing | Yes, for testing | Yes | Yes, for production |
| Windows PC (native, not Apple Silicon VM) | Yes | Yes | Yes | Yes |
| Archisign cloud backend | No | Yes | No | Yes (job queue) |
| Ongoing version tracking | Low | Shared with Cyncly | High | Medium |

## 8. Round-trip validation plan (in the real app)

**Licence:** one Design Flex seat (standard tier, about US$2,495/yr, or the free trial if it allows import) [C-FLEX], [C-PRICE]. Confirm before buying whether Foundation includes DWG import; that is not publicly documented.
**Hardware:** native Windows 11 x64 PC meeting Cyncly's recommended spec. Do not use Parallels on Apple Silicon [C-SYSREQ] *(index summary)*.
**Reference data:** compare against Twindo's public 2020 sample (`.kit` + `.dwg`) on the same machine, and inspect its layer structure in Design. Twindo's own support pages recommend testing samples first [T-SAMP], [T-FMT]. Download only with founder approval.

Test matrix (each case: scan with Archisign on a physical LiDAR iPhone/iPad, export, import into Design Flex, measure):

| # | Scene | Checks |
|---|---|---|
| 1 | Rectangular kitchen, 1 door, 1 window | Wall lengths within ±1/4 in (6 mm) of tape-measured values; ceiling height; opening positions and widths |
| 2 | L-shaped kitchen + island | Corner angles; island footprint and position |
| 3 | Bathroom with tub/shower alcove, toilet, vanity | Small-room accuracy; fixture footprints |
| 4 | Room with angled or bay wall and soffit | Non-orthogonal walls; soffit representation |
| 5 | Multi-room (kitchen + dining) | Shared walls; origin and alignment |
| 6 | Units | Imperial (inches) vs metric files; check the import scale is 1:1 |
| 7 | DWG versions | R2013 (AC1027) vs R2018: confirm R2013 imports and check what happens with newer versions |
| 8 | Layers | Toggling Archisign layers in the Import Wizard; naming conventions that map cleanly |
| 9 | Workflow | Can a designer draw native walls on the import quickly? Time to a design-ready room vs Twindo `.kit` vs a manual tape measure |
| 10 | Export back | Export the Design result to DWG and diff it against Archisign's source for drift |

Pass criteria (proposed): all critical dimensions within ±1/4 in; no scale errors; import completes without errors; a designer reaches a design-ready room in under 15 minutes. Record screenshots and the Design Flex version and build number.

**Classification of the validation itself:** Requires commercial licensing (Design Flex seat) and Requires physical-device testing (LiDAR capture).

## 9. Open questions for the founder

1. **Approach Cyncly?** Should we contact Cyncly's integrations team about a magicplan-style cloud import and/or `.kit` SDK access? This needs your approval; this research did not contact anyone.
2. **Budget:** approve one Design Flex seat (about US$2,495/yr) and a native Windows test PC for validation?
3. **Version target:** Flex v14.x only, or also legacy Design Live v13 users? Twindo is dropping v13 in early 2027 [T-2020].
4. **Human-assisted tier:** offer a paid `.kit` service like Twindo's? It needs staffing, an SLA and a legal review of Cyncly licence terms for producing files for third parties.
5. **Positioning:** are we comfortable marketing "2020 Design-ready DWG" while native `.kit` is pending, given Twindo advertises native `.kit` [T-2020]?
6. **Cabinets:** should Archisign try to detect cabinets, counters and appliances at all for the 2020 export? Twindo includes them [T-2020]. Without catalog mapping they would only be generic geometry.

## 10. Unknowns to resolve (not publicly documented)
- Whether DWG import in Design Flex v14 can create native walls, or only reference linework.
- Whether Foundation-tier Flex includes DWG and magicplan import.
- Whether Cyncly's developer portal includes any design, room or project import API.
- How Twindo produces `.kit` (human modelers in licensed 2020 software, or a Cyncly-sanctioned writer).
- Whether Cyncly has a formal technology-partner program with published terms.

---

## Sources (all verified 2026-12-12)

| ID | URL | Note |
|---|---|---|
| T-2020 | https://www.twindo.com/features/2020-design/ | Twindo 2020 Design page |
| T-SAMP | https://sampledata.twindo.com/twindo-sample-files | Sample descriptions only; nothing downloaded |
| T-FMT | https://www.twindo.com/support/what-file-formats-and-programs-does-scan-to-cad-export/ | |
| T-PRICE | https://www.twindo.com/pricing/ | |
| T-2027 | https://www.twindo.com/support/january-1-2027-pricing-changes-faq/ | |
| T-TAT | https://www.twindo.com/support/how-long-will-it-take-to-receive-my-order/ | |
| T-HOW | https://www.twindo.com/how-twindo-works/ | |
| T-PART | https://www.twindo.com/partners-enterprise/ | |
| C-BLOG | https://www.cyncly.com/resources/blog/from-2020-design-to-design-flex | |
| C-BLOG-SR | https://www.cyncly.com/resources/blog/from-2020-design-to-design-flex | Index summary (FAQ portion) |
| C-V14 | https://www.cyncly.com/products/design-flex/customer-center/version-14.9 | Redirect target of the 2020spaces v14 page; shows v14.10 |
| C-FLEX | https://www.cyncly.com/products/design-flex | |
| C-PRICE | https://www.cyncly.com/products/design-flex/pricing | Index summary; regional variants differ |
| C-ONB | https://www.cyncly.com/products/design-flex/customer-center/onboarding | Index summary |
| C-SYSREQ | https://design.support.cyncly.com/hc/articles/19806076266641 | Index summary (direct fetch 403) |
| C-ACAD3D | https://design.support.cyncly.com/hc/en-us/articles/20596616656401-Import-an-AutoCAD-3D-file | Index summary (direct fetch 403) |
| C-SKP | https://design.support.cyncly.com/hc/en-us/articles/20596555806737-Import-a-Trimble-Sketchup-model | Title only (direct fetch 403) |
| C-MP | https://design.support.cyncly.com/hc/en-us/articles/20596476235793 | Index summary (direct fetch 403) |
| C-FUSION | https://fusion.support.cyncly.com/hc/en-us/articles/19806705590545-Importing-a-Room-Template | Index summary; 2020 Fusion, not Flex |
| C-DEV | https://developer.cyncly.com/ | Azure APIM portal shell; catalog not public |
| C-SCAN | https://www.cyncly.com/en-AU/resources/news/cyncly-scan-winner-spaces-innoplus-simpliplan | |
| MP-2020 | https://help.magicplan.app/2020-design-integration | |
| SP-FORUM | https://www.2020spaces.com/forums/topic/quick-tip-2020-design-importing-autocad-shapesfiles/ | Index summary; now redirects to cyncly.com |
| FI-KIT | https://fileinfo.com/extension/kit | Third-party file-extension reference |

Limits: Cyncly's support center (design.support.cyncly.com) blocks automated fetches (HTTP 403), so those rows rely on search-index summaries and must be re-checked in a browser or in the app during validation. The session's web-search budget ran out before further Cyncly partner-program searches.
