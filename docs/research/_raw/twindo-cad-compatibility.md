# Twindo CAD/BIM compatibility and service model, plus a per-application import matrix

Research date: 2026-12-12. Prepared for Archisign (iOS LiDAR scan, measurement and CAD/BIM).

Scope: (A) everything Twindo publicly claims about CAD/BIM compatibility and how its service works; (B) a per-application import and feasibility table for Chief Architect, Home Designer, Archicad and Vectorworks, with short pointers for AutoCAD, Revit and SketchUp. Another research track covers DWG, RVT and SKP in depth. 2020 Design / Cyncly is covered in depth in `../2020-design-integration.md`.

Conventions
- Each claim cites a source ID from the Sources table at the end. Every source was fetched and read on **2026-12-12 (verified 2026-12-12)** unless the row says otherwise.
- "Not publicly documented" means no public source reviewed in this session states it. It does not mean the thing is impossible.
- Quotes are kept under 15 words. Everything else is paraphrased.
- Nothing was downloaded, installed, signed up for, or submitted. No vendor was contacted.

---

## 1. Twindo at a glance

| Item | Finding | Source |
|---|---|---|
| Company / app | Twindo is the renamed Canvas app from Occipital, Inc. App Store listing: "Twindo: LiDAR Scan to CAD/BIM", v4.22.1, rated 4.8 from about 1.1K ratings, requires iOS/iPadOS 18+. | [T-LLM], [T-AS] |
| Capture hardware | LiDAR iPhone Pro / iPad Pro (2020 or newer). Non-LiDAR devices can view scans and place orders but cannot capture. | [T-HOME], [T-AS] |
| Inputs | Twindo app scans (Scan to CAD), DWG/DXF/PDF plans (Plan to CAD, Beta), third-party point clouds in E57, RCP/RCS, LAS/LAZ or PTS/PTX (Point Cloud to BIM, Beta). Scan to CAD takes **only** Twindo-app scans. | [T-P2C], [T-PC2B], [T-3P] |
| Production model | "Semi-automated" pipeline. How Twindo Works describes AI with human-in-the-loop review. The homepage says expert human modelers review and refine every deliverable. The split between AI and human work is not published. | [T-SC], [T-HOW], [T-HOME] |
| Quality target | AIA LOD 200 on every per-app page. Standardized components, so ornate or organic shapes are simplified. Hard-to-see items (for example windows behind blinds) may be assumed. | [T-INC], per-app pages |
| Accuracy claim | Homepage claims "up to 99%" accuracy with proper scanning. Support FAQ title refers to 1-2% accuracy. Neither figure is independently verified. | [T-HOME], [T-SUP] |
| SDK / API | Twindo advertises "Integrations (SDK + API)" and "Marketing support for completed integrations of the SDK". No public endpoint documentation was found. | [T-LLM], [T-PART] |
| Vendor partnerships | Graphisoft lists Twindo as a paid "Technology partner" (Archicad 25-27 at the time of that listing). No Cyncly, Chief Architect, Autodesk, Trimble or Vectorworks partner listing was found on Twindo's site. | [G-PART], [T-PART] |

## 2. Twindo's claimed CAD/BIM compatibility (full list)

Twindo groups its software list into "directly supported" and "indirectly supported" ([T-FMT]). All 3D files are human-in-the-loop production with LOD 200 targets.

### 2.1 Directly supported (native files)

| Target application | Version Twindo targets | Files delivered | Native or neutral | Notes | Sources |
|---|---|---|---|---|---|
| **2020 Design Live** | v13 | 3D `.kit`, 3D `.dwg` (sample details also list `.dae`) | Native `.kit` + neutral DWG/DAE | Not backward compatible with earlier Design Live versions. Contents listed: walls, doors, windows, bath fixtures, cabinets, countertops, built-in appliances, stairs. | [T-2020], [T-SAMP], [T-FMT] |
| **2020 Design Flex** | v14 | Same package as Design Live (format not restated) | Native | Orders placed on or after 2027-01-01 are delivered for Flex v14. Customers can still request v13 by note until February 1. | [T-2020], [T-FMT] |
| **Chief Architect Premier** | X17 | 3D `.plan`, 3D `.dwg` (sample details also list `.dae`) | Native + neutral | Cannot be saved down to older versions. Walls and other objects are built as real Chief elements with default properties. Note that Chief's current release is X18 ([CA-HD-SHARE]). | [T-CA], [T-FMT], [T-ORG], [T-SAMP] |
| **Revit** | 2026 | `.rvt`, 3D `.dwg`, `.ifc` | Native + neutral | Cannot be saved down. Walls are built as true families. 2D package also offers RVT for Revit 2021. | [T-RVT], [T-FMT], [T-ORG] |
| **SketchUp** | 2023 (opens in 2021+) | `.skp`, 3D `.dwg`, `.dae` | Native + neutral | Older SketchUp versions available on request. Tags are numbered by type with level suffixes (L1, L2). | [T-SKP], [T-FMT], [T-ORG] |
| **Archicad** | 28 (USA / International / Other) | `.pln`, 3D `.dwg`, 3D `.ifc`. The "Other" variant adds a `.pla` with the International library. | Native + neutral (IFC) | Sample page labels versions inconsistently (25, 26, 28). | [T-AC], [T-SAMP], [T-FMT] |
| **Vectorworks** | 24 | `.vwx`, 3D `.dwg` (sample details also list `.dae`) | Native + neutral | Back-saving to v19 available on request. Feature page claims delivery "in as little as one day". | [T-VW], [T-FMT], [T-SAMP] |
| **AutoCAD (2D)** | DWG for AutoCAD 2013 | 2D `.dwg` + PDF | Native DWG | Interior scans only. Fully dimensioned. Delivered in inches by default. | [T-2D], [T-FMT], [T-ACAD] |
| **Measurement Report** | n/a | PDF plan + PDF/XLSX quantities and dimensions | n/a | Interior scans only. | [T-FMT], [T-SAMP] |

### 2.2 Indirectly supported (Twindo says test first)

| Target | What Twindo offers | Sources |
|---|---|---|
| **Home Designer Pro** | Order Chief Architect output and request "Optimize for Home Designer" within 8 hours (standard) or 2 hours (rush) of ordering. | [T-FMT], [T-CA] |
| **Chief Architect Interiors** | Named as indirectly supported. No details published. | [T-FMT] |
| **AutoCAD LT** | Not tested by Twindo. 2D DWG reportedly works. Twindo says LT cannot work with its 3D DWG. | [T-FMT], [T-ACAD] |
| **AutoCAD Architecture** | Not tested by Twindo. 2D DWG reportedly works. Some users use the 3D DWG from the Revit package. | [T-FMT] |
| **Other software** | Native files plus IFC, DWG and DAE may import elsewhere, with limitations. | [T-FMT] |

### 2.3 Other Twindo products and outputs

| Product | Inputs | Outputs | Notes | Sources |
|---|---|---|---|---|
| Plan to CAD (Beta) | DWG, DXF, PDF plans | SketchUp, Chief Architect, Revit, Archicad, AutoCAD | Quote after upload. Delivered "within days". LOD 200. | [T-P2C] |
| Point Cloud to BIM (Beta) | E57 (preferred), RCP/RCS, LAS/LAZ, PTS/PTX | Revit, Archicad (3D); AutoCAD (2D) | BIM experts and AI work together. Scope and turnaround confirmed after review. | [T-PC2B], [T-3P] |
| Custom templates | Customer templates | Archicad, Chief Architect, Revit | Template guides exist per app. | [T-TPL] |
| Web viewer, Draft, Exteriors | Twindo scans | Browser viewer; instant simplified models; exterior shells | Draft is the only product described as instant. | [T-LLM], [T-HOME] |

### 2.4 Included / excluded objects (3D)

Included: walls, doors and casing, windows and casing, HVAC vents, crown molding, baseboards, trim, ceiling details, ceiling lights, beams, columns, islands, cabinets, countertops, major built-in appliances, stairs and railings, fireplaces, outlets and switches. Excluded: furniture, ceiling fans, movable fixtures, curtains, in-wall details. Twindo says details vary between target programs ([T-INC]).

## 3. Twindo service model, pricing and turnaround

### 3.1 Workflow ([T-HOW], [T-SC])
1. Scan in the Twindo app, or send a client an "Invite to Capture" link.
2. An on-device proof appears within seconds to confirm coverage.
3. Pick output formats. Price is per square foot, estimated up front, and billed on the final file's square footage.
4. Production runs through a proprietary AI + human-in-the-loop pipeline.
5. An email with download links arrives "in a few days".

**Classification of Twindo's model:** Requires professional human assistance. Native files are produced by a service with human review, not generated on the device ([T-HOW], [T-HOME]).

### 3.2 Pricing (current; per sq ft, Starter / Essentials) ([T-PRICE], [T-LLM])

| Service | Residential | Commercial |
|---|---|---|
| Standard 3D CAD/BIM (Chief Architect, SketchUp, Revit, Vectorworks) | $0.26 / $0.22 | $0.44 / $0.40 |
| "Select"/Premium 3D + Measurement Report (**2020 Design Live, Archicad**) | $0.29 / $0.25 | $0.44 / $0.43 |
| 2D floor plan (AutoCAD + PDF) | $0.18 / $0.14 | $0.32 / $0.28 |
| Point Cloud to BIM 3D (Revit/Archicad) | $0.40 / $0.36 | $0.55 / $0.51 |
| Point Cloud to BIM 2D (AutoCAD) | $0.30 / $0.26 | $0.44 / $0.40 |

- Plans: Starter $0/mo (2 projects/mo); Essentials $29/mo (5 projects/mo); Scale $100/mo billed annually (6+ projects, custom) ([T-PRICE]).
- Minimums: $20 for 3D and the Measurement Report; $10 for 2D. Each extra format is priced and added separately. Rush costs 20% more and is not guaranteed ([T-PRICE]).
- **From 2027-01-01:** residential Starter rates rise $0.01/sq ft (2D $0.19, Standard 3D $0.27, Premium 3D $0.30). Essentials, Scale, commercial and Point Cloud to BIM rates are unchanged. Sales tax applies to Washington and Texas billing addresses ([T-2027]).
- Implication: **2020 Design output sits in Twindo's premium price tier**, alongside Archicad.
- Worked example (our arithmetic): a 200 sq ft kitchen at $0.29 comes to $58, above the $20 minimum. A 60 sq ft bath at $0.29 comes to $17.40, so the $20 minimum applies.

### 3.3 Turnaround ([T-TAT])

| Area | Standard (business days, average) | Rush (+20%) |
|---|---|---|
| ≤1,000 sq ft | ~2 | ~1 |
| 1,001-2,000 | ~3 | ~2 |
| 2,001-3,000 | ~4 | ~3 |
| 3,001-4,000 | ~5 | ~3 |
| 4,001-5,000 | ~6 | not guaranteed |
| 5,001-8,000 | ~7 | not guaranteed |
| >8,000 | 7+ (contact support) | not guaranteed |

- Multi-format orders: the per-format time is multiplied by the number of formats. Twindo's example is 750 sq ft in two formats taking about 4 days ([T-TAT]).
- Orders after 6 pm local time start the next business day ([T-TAT]).
- **Competitive gap Archisign can exploit:** every native Twindo deliverable takes days and is billed per sq ft. Only "Draft" is instant ([T-LLM]).

### 3.4 Sources not reviewed
- Twindo YouTube demos, webinars and blog posts were not reviewed individually. The search budget ran out, and the feature, pricing and support pages already give the compatibility claims. A follow-up pass can cover them.

---

## 4. Per-application import matrix (Archisign delivery options)

Classification uses exactly one of: Verified and feasible | Requires commercial licensing | Requires partner approval | Requires physical-device testing | Requires professional human assistance | Experimental | Not currently feasible.

"Verified and feasible" means the target app's import of that format is publicly documented and no partner, SDK or paid gate stands between Archisign and producing the file. A round-trip test in the real app is still needed before any marketing claim.

### 4.1 2020 Design Live / Design Flex (summary; full detail in `../2020-design-integration.md`)

| Path | Classification |
|---|---|
| Native `.kit` (no public spec, no public SDK) | Requires partner approval |
| DWG/DXF import (AutoCAD import wizard; DWG up to R27/2013 per Cyncly support index) | Requires commercial licensing (Design Flex license and a Windows PC to validate) |
| Cloud import menu, like "From magicplan cloud" | Requires partner approval |
| Human modelers build `.kit` in licensed Design Flex | Requires professional human assistance |

### 4.2 Chief Architect Premier (and Interiors)

| Aspect | Finding | Sources |
|---|---|---|
| Accepted imports | DWG/DXF via the Import Drawing Assistant (AutoCAD 2025 and earlier; Model Space only; no xrefs, ACIS solids or native hatches). PDF and images for tracing. 3D symbols in `.dwg/.dxf/.obj/.3ds/.stl/.skp/.dae`. Legacy Room Planner files. Chief As-Built files (X18+). | [CA-DWG], [CA-IE], [CA-SYM], [CA-RP], [CA-ABKB] |
| CAD to walls | Premier can convert imported DWG/DXF lines into walls, windows and doors with "CAD to Walls". | [CA-C2W], [CA-IE] |
| IFC import | Not publicly documented in the Chief Architect support material reviewed. | [CA-IE] |
| Native `.plan` | Proprietary. No public spec or SDK found. Chief's own docs only describe version-compatibility rules. | [CA-PLAN] |
| First-party competitor | **Chief Architect As-Built** (free iOS LiDAR app) captures walls, windows, doors and annotations, and syncs through Chief Cloud into Premier X18+ (File > Import > Import Chief As-Built File). No third-party access to this pipeline is documented. Cabinets are not mentioned. | [CA-AB], [CA-ABKB] |
| Partner / import program | No public third-party developer or scan-import partner program was found. Not publicly documented. | [CA-PLAN], [CA-IE] |
| Best Archisign path | Deliver a **2D DXF/DWG** (clean wall centerline/face layers, door and window blocks) for the user to run CAD to Walls on, plus **3D OBJ/DAE/SKP** for cabinets and fixtures as 3D symbols. A native `.plan` is out of reach without a partner. | above |
| Requirements | A licensed Premier X17/X18 seat (Windows or macOS) to validate. | [CA-ABKB] |
| Fidelity expectation | Accurate geometry and dimensions. Walls, doors and windows are semantic only after the user runs CAD to Walls. Cabinets come in as generic 3D symbols, not Chief cabinet objects. | inferred from [CA-C2W], [CA-SYM] |
| **Classification** | DXF/DWG + CAD to Walls: **Requires commercial licensing** (to validate). Native `.plan`: **Not currently feasible**. | |

Chief Architect Interiors: Chief's DWG troubleshooting note says Paper Space comes in as a CAD block "in Premier and Interiors", which implies Interiors also imports DWG/DXF ([CA-DWG]). Whether Interiors has CAD to Walls is not publicly documented in the sources reviewed. Classification: **Requires commercial licensing**.

### 4.3 Home Designer (Pro / Architectural / Suite)

| Aspect | Finding | Sources |
|---|---|---|
| DWG/DXF | Imports as flat 2D linework, text and polylines; "cannot be converted to 3D". Users trace over it with Home Designer tools. | [HD-DWG] |
| 3D symbols | `.obj/.3ds/.skp/.dae` in all editions. Architectural and Pro add `.stl`. Pro adds 3D `.dwg/.dxf`. | [HD-SYM] |
| Chief plans | Home Designer can edit projects exported from the matching Chief Architect version (X18 ↔ HD 2027, X17 ↔ HD 2026). Projects are shared as exported project or zip packages. | [CA-HD-SHARE] |
| Best Archisign path | 2D DXF as a tracing underlay, plus OBJ/DAE/SKP 3D symbols. Native files would only arrive through Chief's sharing route, which needs a Chief `.plan`, which Archisign cannot produce. | above |
| Fidelity | Reference only. Walls must be redrawn manually. | [HD-DWG] |
| **Classification** | **Requires commercial licensing** (Home Designer Pro seat to validate). Twindo itself classes Home Designer as indirectly supported. | [T-FMT] |

### 4.4 Graphisoft Archicad (`.pln` / `.pla`)

| Aspect | Finding | Sources |
|---|---|---|
| Accepted imports | IFC (`.ifc`, `.ifcxml`, IFCzip); DWG/DXF (AutoCAD 2000 onward); DGN; DWF; 3DS (needs Goodies); Rhino `.3dm`; SketchUp `.skp` (becomes a GDL object); KMZ; STL (becomes a Morph); FBX. The interoperability index also lists RFA/RVT, point clouds, PDF and IDS/spreadsheet data. | [AC-3D], [AC-CAD], [AC-IO] |
| Native file via SDK | The Archicad API DevKit (C++ Add-On API) is free on GitHub. It supports Archicad 23-30 on Windows (Visual Studio) and macOS (Xcode). Testing with the demo is allowed. **Releasing an add-on requires developer registration and an MDID.** The DevKit page does not show element creation explicitly. | [AC-DEVKIT], [AC-API] |
| Partner program | Graphisoft runs a partner-solutions directory with "Technology partner, Paid" listings (Twindo is one). | [G-PART] |
| Best Archisign path | **IFC** export from Archisign (IfcWall, IfcDoor, IfcWindow, IfcSlab, IfcFurnishingElement for cabinets), which Archicad imports as a first-class format. Twindo also ships IFC alongside `.pln`. Optional later: an Add-On that rebuilds native elements from Archisign JSON. | [AC-3D], [T-AC] |
| Requirements | Archicad license or demo for validation. An Add-On needs a desktop build toolchain and an MDID registration. | [AC-DEVKIT] |
| Fidelity | IFC can carry semantic walls, doors and windows with dimensions. How cleanly they map to native Archicad tools depends on the IFC translator settings, which must be tested. | [AC-3D] |
| **Classification** | IFC path: **Verified and feasible** (round-trip test still required). Native via Add-On: **Experimental**. | |

### 4.5 Vectorworks (`.vwx`)

| Aspect | Finding | Sources |
|---|---|---|
| DWG/DXF/DWF import | Single and batch import. Model space becomes design layers and paper space becomes sheet layers. Multilines can become walls. AutoCAD Architecture AEC objects come in as grouped lines or meshes. | [VW-DWG] |
| IFC import | Documented for Vectorworks 2025. IFC presentation layers map to classes and storeys map to stories, with entity-type mapping and a referencing option. Whether IfcWall/IfcDoor become native Vectorworks walls and doors is **not stated** on that page. | [VW-IFC] |
| Other imports (SKP, 3DM, OBJ, point clouds) | Not verified this session. The Vectorworks help index returned HTTP 403. | -- |
| SDK | A Vectorworks developer site exists at developer.vectorworks.net but returned HTTP 403 on 2026-12-12. Its SDK terms and capabilities are **not verified in this session**. | -- |
| Best Archisign path | IFC (semantic) plus DWG (2D plan). | [VW-IFC], [VW-DWG] |
| Fidelity | Geometry reliable. Conversion to native semantic objects is unconfirmed. | [VW-IFC] |
| **Classification** | **Experimental** until a licensed round-trip confirms how IFC objects map. | |

### 4.6 Pointers: AutoCAD, Revit, SketchUp (covered in depth by another agent)

| App | Twindo delivers | Archisign likely path | Classification (provisional) |
|---|---|---|---|
| AutoCAD / LT / Architecture | 2D DWG (AutoCAD 2013) + PDF; 3D DWG in each 3D package, which Twindo says LT cannot use. | DXF/DWG writer (2D plan + 3D). See the DWG research doc. | Defer to the DWG doc |
| Revit | `.rvt` (2026), 3D DWG, IFC | IFC first; native RVT only via the Revit API on licensed Revit. See the Revit research doc. | Defer to the Revit doc |
| SketchUp | `.skp` (2023, opens 2021+), DWG, DAE | SKP via the SketchUp SDK, or DAE/OBJ. See the SKP research doc. | Defer to the SKP doc |

---

## 5. Takeaways for Archisign
1. Twindo's breadth comes from a **paid, human-in-the-loop service with multi-day turnaround**, not on-device export ([T-HOW], [T-TAT]). Archisign can compete on instant neutral formats (IFC/DXF/OBJ) and match native formats later through partnerships or an optional human-assisted tier.
2. For 2020 Design, Twindo ships `.kit` **and** 3D `.dwg` ([T-2020]). The DWG companion suggests DWG is the practical neutral fallback.
3. Twindo is moving from 2020 Design Live v13 to **Design Flex v14** on 2027-01-01 ([T-2020]). Archisign should target Flex.
4. Chief Architect's own free **As-Built** iOS app feeds Premier X18 directly ([CA-AB]). For Chief, Archisign's advantage has to come from measurement fidelity and cabinets or fixtures, not wall capture.
5. Twindo's materials show a Graphisoft paid technology partnership ([G-PART]) but no public Cyncly partnership. How Twindo produces `.kit` files is not publicly documented.

---

## Sources (all verified 2026-12-12 unless noted)

| ID | URL | Note |
|---|---|---|
| T-HOME | https://www.twindo.com/ | Homepage |
| T-2020 | https://www.twindo.com/features/2020-design/ | 2020 Design feature page |
| T-CA | https://www.twindo.com/features/chief-architect/ | |
| T-AC | https://www.twindo.com/features/archicad/ | |
| T-VW | https://www.twindo.com/features/vectorworks/ | |
| T-RVT | https://www.twindo.com/features/revit/ | |
| T-SKP | https://www.twindo.com/features/sketchup/ | |
| T-2D | https://www.twindo.com/features/2d-floor-plans/ | |
| T-P2C | https://www.twindo.com/features/twindo-plan-to-cad/ | |
| T-PC2B | https://www.twindo.com/features/point-cloud-to-bim/ | |
| T-PRICE | https://www.twindo.com/pricing/ | |
| T-2027 | https://www.twindo.com/support/january-1-2027-pricing-changes-faq/ | |
| T-HOW | https://www.twindo.com/how-twindo-works/ | |
| T-PART | https://www.twindo.com/partners-enterprise/ | |
| T-TPL | https://www.twindo.com/using-your-templates/ | |
| T-SAMP | https://sampledata.twindo.com/twindo-sample-files | Descriptions only; nothing downloaded |
| T-SUP | https://www.twindo.com/support/ | Article index (support.twindo.com redirects here) |
| T-TAT | https://www.twindo.com/support/how-long-will-it-take-to-receive-my-order/ | |
| T-FMT | https://www.twindo.com/support/what-file-formats-and-programs-does-scan-to-cad-export/ | |
| T-INC | https://www.twindo.com/support/what-gets-included-and-excluded-in-my-cad-model/ | |
| T-ORG | https://www.twindo.com/support/how-are-the-cad-models-organized/ | |
| T-SC | https://www.twindo.com/support/what-is-scan-to-cad/ | |
| T-ACAD | https://www.twindo.com/support/does-scan-to-cad-support-autocad/ | |
| T-3P | https://www.twindo.com/support/can-you-process-3d-scans-not-captured-with-twindo-into-cad/ | |
| T-LLM | https://www.twindo.com/llm-api/ | Twindo's machine-readable profile |
| T-AS | https://apps.apple.com/us/app/id1169235377 | App Store listing |
| G-PART | https://www.graphisoft.com/en-af/partner-solutions/twindo/ | Graphisoft partner listing |
| CA-DWG | https://www.chiefarchitect.com/support/article/KB-00283/troubleshooting-dwg-dxf-file-import-issues.html | Read via search-result summary |
| CA-IE | https://www.chiefarchitect.com/support/category/270/import-export.html | |
| CA-C2W | https://www.chiefarchitect.com/support/article/KB-00170/using-cad-to-walls-from-an-imported-dwg-dxf.html | Title and summary from the category index |
| CA-SYM | https://www.chiefarchitect.com/support/article/KB-00117/locating-and-importing-3d-symbols.html | Read via search-result summary |
| CA-RP | https://chiefarchitect.com/support/article/KB-02302/importing-a-room-planner-design-into-chief-architect-software.html | Read via search-result summary |
| CA-AB | https://www.chiefarchitect.com/products/as-built/ | |
| CA-ABKB | https://www.chiefarchitect.com/support/article/KB-03252/transferring-and-sharing-chief-architect-as-built-models.html | |
| CA-PLAN | https://www.chiefarchitect.com/support/article/KB-00279/opening-legacy-files.html | Read via search-result summary; no public `.plan` spec found |
| CA-HD-SHARE | https://www.chiefarchitect.com/support/article/KB-00516/sharing-a-project-with-a-home-designer-user.html | |
| HD-DWG | https://www.homedesignersoftware.com/support/article/KB-03139/importing-a-dwg-or-dxf-file-into-home-designer.html | |
| HD-SYM | https://www.homedesignersoftware.com/support/article/KB-00888/importing-3d-symbols.html | Read via search-result summary |
| AC-IO | https://help.graphisoft.com/AC/28/INT/_AC28_Help/120_Interoperability/120_Interoperability-1.htm | |
| AC-3D | https://help.graphisoft.com/AC/28/INT/_AC28_Help/120_Interoperability/120_Interoperability-6.htm | |
| AC-CAD | https://help.graphisoft.com/AC/28/INT/_AC28_Help/120_Interoperability/120_Interoperability-4.htm | |
| AC-DEVKIT | https://graphisoft.github.io/archicad-api-devkit/ | |
| AC-API | https://archicadapi.graphisoft.com/ | |
| VW-DWG | https://app-help.vectorworks.net/2020/eng/VW2020_Guide/DXFDWG/DXF_DWG_and_DWF_file_import.htm | Vectorworks 2020 help (older version) |
| VW-IFC | https://app-help.vectorworks.net/2025/eng/VW2025_Guide/IFC/Importing_IFC_files.htm | |

Limits of this research: the session's web-search budget ran out before targeted searches for Archicad and Vectorworks. developer.vectorworks.net, the Vectorworks 2025 import index and design.support.cyncly.com returned HTTP 403 to automated fetches. Rows marked "Read via search-result summary" were checked against search-engine summaries of those pages, not a full page read.
