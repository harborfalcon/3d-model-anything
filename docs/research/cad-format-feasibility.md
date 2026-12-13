# CAD / BIM Export Format Feasibility for Archisign

- **Status:** Research draft for founder review
- **Date:** 2026-12-12
- **Scope:** Exporting Archisign's canonical semantic building model (walls with thickness, doors, windows, openings, rooms, floors, ceilings, stairs, columns, cabinets, fixtures, dimensions) plus raw LiDAR point clouds. Export runs from a Linux backend (Python/TypeScript) and, where useful, on the iOS device.
- **Related documents (not duplicated here):**
  - 2020 Design / `.KIT`: [2020-design-integration.md](./2020-design-integration.md)
  - Twindo CAD compatibility notes: [_raw/twindo-cad-compatibility.md](./_raw/twindo-cad-compatibility.md)

> **How to read the citations.** `[S#]` points to the numbered source list at the end. Every source marked "verified 2026-12-12" was fetched or searched on that date. A few general-knowledge statements, such as open format specs I did not re-fetch, are marked **(not re-verified)**. Treat those as leads to confirm, not as findings. Where a price or term is not public, the document says so. This is engineering research, not legal advice. Every license conclusion needs counsel's sign-off before launch.

> **Policy.** We never rename one format's file to another's extension to fake native support. For example, a DXF saved as `.dwg` or a glTF saved as `.skp` is not native support. Each export is either written by a library that really implements the target format, or it is not offered.

---

## 1. Executive summary

1. **The MVP can ship eight-plus useful formats with $0 in licensing, all generated on Linux.** These are IFC (IfcOpenShell, LGPL-3.0), DXF (ezdxf, MIT), glTF/GLB, OBJ, STL, PLY, USD/USDZ (OpenUSD, TOST-1.0), E57 (libE57Format, BSL-1.0), LAS/LAZ (PDAL BSD, LASzip/laz-perf Apache-2.0), SVG/PDF plans, CSV/XLSX schedules, and our own JSON plus GeoJSON. Sources: [S43][S11][S57][S55][S53][S54][S60].
2. **IFC is the one open format that carries semantics into all four BIM/CAD targets.** Revit, Archicad, Vectorworks and SketchUp all import IFC [S19][S37][S42][S32]. In Revit, however, **IFC walls do not reliably become native, editable, door-hosting Revit walls**:
   - Autodesk says IFC exchange does not enable "accurate, full, 1:1 translation," and it recommends linking IFC as a reference [S19].
   - Forum reports say IFC from non-Revit tools arrives largely as non-parametric DirectShapes [S21].
   - Plan on "semantic, coordinated reference model" fidelity in Revit, not "native authoring model."
3. **DWG needs a commercial SDK for a SaaS product.**
   - The ODA Drawings SDK runs on Linux [S4]. Web/SaaS use requires at least the **Sustaining** tier: **$7,500 initial, $4,500 annual renewal** [S1][S2].
   - Autodesk RealDWG costs **$8,000/yr for up to 10k end users**, is Windows-desktop-only, and **may not be hosted on a server** [S9].
   - LibreDWG is GPL-3.0 and still labelled beta (v0.15, 2026-11-28) [S12]. It is a risky production dependency.
   - **DXF is the MVP substitute.**
4. **Native RVT needs either Autodesk APS Design Automation for Revit or ODA BimRv. Both are paid.**
   - APS bills in Flex tokens. In Dec 2025 Autodesk said Revit Automation pricing would rise, and the current per-hour Revit rate is not published as readable text [S15].
   - BimRv is a $6,250 extension on top of Sustaining. It writes only the latest RVT version, and its wall creation is basic, with more advanced creation in beta [S1][S5].
5. **SKP needs Trimble's approval.** The SketchUp desktop SDK reads and writes SKP, but access is by request [S27]. As of Aug 2026, one developer was still waiting for approval, and forum moderators were relaying that the SDK was being reworked [S29]. The SDK is Windows/macOS only, with no official Linux build [S28][S31].
6. **No public SDK or file specification was found for Chief Architect `.plan`, Archicad `.pln/.pla`, or Vectorworks `.vwx`.** Their SDKs are add-in/plug-in kits that run *inside* the desktop app [S40][S41]. These targets should be served through IFC, DWG/DXF and OBJ/DAE imports.
7. **Licensing traps to avoid in the default stack:**
   - PyMuPDF is AGPL-3.0 unless licensed commercially [S60].
   - plyfile is GPL-3.0 [S60].
   - LibreDWG is GPL-3.0 [S12].
   - Most CGAL algorithm packages are GPL [S48].
   - LAStools' closed-source tools need a license for commercial use [S54].
   - Any GPL code inside the **iOS app** is a red flag: the FSF has said App Store distribution of GPL software was not compliant [S14].

---

## 2. Classification legend

| Classification | Meaning in this document |
|---|---|
| Verified and feasible | A permissively or weak-copyleft licensed generator was confirmed (license and capability verified 2026-12-12). It runs on Linux with no partner gate. Round-trip testing in target apps is still required (§6). |
| Requires commercial licensing | Native generation is possible only with a paid SDK or service. |
| Requires partner approval | The vendor gates SDK or format access behind an application or approval. |
| Requires physical-device testing | Generation is feasible, but acceptance depends on behavior on Apple hardware (e.g., AR Quick Look). |
| Requires professional human assistance | Output needs expert (architect/BIM) review or manual conversion to be usable. |
| Experimental | Only immature or reverse-engineered tooling exists. |
| Not currently feasible | No public SDK, spec or licensable path to write the native file was found. |

---

## 3. Master table

| Format | Target apps | Best generation path | SDK / library + license | Server-side Linux? | Editability in target | Semantics preserved | Cost | Classification |
|---|---|---|---|---|---|---|---|---|
| **DXF** | AutoCAD, AutoCAD LT, ACA, Revit, SketchUp Pro, Archicad, Vectorworks, Chief | Model → 2D plan/elevation linework, layers, DIMENSION entities | ezdxf (MIT), R12–R2018 read/write [S11] | Yes | Native CAD entities, fully editable; no AEC wall objects | Layers/blocks/attributes only | $0 | Verified and feasible |
| **DWG** | AutoCAD family, all BIM tools | ODA Drawings SDK on Linux | ODA (proprietary; Sustaining tier for SaaS) [S1][S2][S4]; RealDWG not server-hostable [S9]; LibreDWG GPL-3 beta [S12] | Yes (ODA) | Native entities; ACA objects would need ODA Architecture SDK [S3] | Layers/blocks; AEC objects only with Architecture SDK | ODA Sustaining $7,500 initial / $4,500 per yr [S1] | Requires commercial licensing |
| **RVT / RFA** | Revit | (a) APS Design Automation for Revit, add-in builds model from our JSON; (b) ODA BimRv; (c) interim: IFC opened or linked in Revit | APS (Flex tokens) [S15]; ODA BimRv extension [S1][S5] | (a) Autodesk cloud, invoked from Linux; (b) Yes, BimRv has Linux x64/ARM64 builds [S6] | (a) Native Revit elements, created by Revit API; (b) basic walls, floors, openings; advanced wall creation in beta [S5] | High, if authored by Revit API | APS: Flex tokens, Revit rate not public as text [S15]; BimRv $6,250 (Sustaining pricing) + Sustaining [S1] | Requires commercial licensing |
| **SKP** | SketchUp | SketchUp C SDK on a Windows/macOS worker | SketchUp SDK (Trimble, by request) [S27][S28] | No official Linux build [S31] | Native SKP groups/components | Tags, components, IFC classification attributes (to verify) | SDK fee not published; access gated [S29] | Requires partner approval |
| **PLAN** | Chief Architect | Ship DXF/DWG (CAD-to-Walls) + 3D symbols (OBJ/DAE/SKP/STL) | No public SDK/spec found [S36] | n/a | DXF linework can be converted with "CAD to Walls" [S36] | Low | n/a | Not currently feasible |
| **PLN / PLA** | Archicad | IFC (primary), DWG/DXF, SKP | No standalone PLN writer; API is in-app add-ons [S40] | n/a | IFC → Archicad elements (degree not verified) | Medium–high via IFC | n/a | Not currently feasible |
| **VWX** | Vectorworks | IFC, DWG/DXF, point cloud | SDK for plug-ins only, license PDF [S41] | n/a | IFC 2x2/2x3/4 import [S42] | Medium–high via IFC | n/a | Not currently feasible |
| **KIT** | 2020 Design | See [2020-design-integration.md](./2020-design-integration.md) | Not researched here | Not researched here | — | — | — | Requires partner approval *(placeholder; the linked doc is authoritative)* |
| **IFC 2x3 / 4 / 4.3** | Revit, Archicad, Vectorworks, SketchUp, ACA, Solibri | IfcOpenShell (Python API) | IfcOpenShell LGPL-3.0; parses 2x3, 4, 4x1, 4x2, 4x3 Add2 [S43]; web-ifc MPL-2.0 [S45] | Yes | Revit: Open IFC creates elements but not 1:1 [S19]; SketchUp: tags per IFC class [S32] | High in file; varies by importer | $0 | Verified and feasible |
| **OBJ** | SketchUp (export-only per one help page [S33]), Chief (3D symbol) [S34], Vectorworks [S42], Blender, etc. | trimesh / three.js OBJExporter / IfcConvert | trimesh MIT [S60]; three.js MIT [S51]; IfcConvert LGPL [S43] | Yes | Mesh only | None (group names only) | $0 | Verified and feasible |
| **glTF / GLB** | Web viewers, Blender, game engines | trimesh / pygltflib / three.js GLTFExporter / IfcConvert `.glb` | MIT [S60][S51]; LGPL [S43] | Yes | Mesh only | `extras` metadata only | $0 | Verified and feasible |
| **USD (usda/usdc)** | Apple tools, Omniverse, DCC tools | OpenUSD `usd-core` | TOST-1.0, Apache-2.0-derived [S57][S60] | Yes | Mesh / prims | Custom prim attributes | $0 | Verified and feasible |
| **USDZ** | iOS/macOS AR Quick Look | OpenUSD package, three.js USDZExporter, or on-device | TOST-1.0 [S57]; MIT [S51] | Yes | View-only (AR) | Minimal | $0 | Requires physical-device testing |
| **STL** | 3D printing, Chief [S34], Archicad [S37] | trimesh / three.js STLExporter | MIT | Yes | Mesh | None | $0 | Verified and feasible |
| **PLY** | CloudCompare, MeshLab, Vectorworks point cloud [S42] | Open3D / trimesh (avoid GPL plyfile) | Open3D MIT [S49]; plyfile GPL-3 [S60] | Yes | Mesh / points | Per-vertex attributes | $0 | Verified and feasible |
| **E57** | Revit (via indexing) [S23], Archicad [S38], Vectorworks [S42], ReCap [S23] | libE57Format / pye57 | BSL-1.0 [S55]; pye57 MIT [S60] | Yes | Point cloud reference | Scan poses, intensity, color | $0 | Verified and feasible |
| **LAS / LAZ** | ReCap → Revit [S23], Vectorworks [S42], GIS | PDAL / laspy + lazrs / LASzip | PDAL BSD [S53]; LASzip & laz-perf Apache-2.0 [S54]; laspy BSD-2, lazrs MIT [S60] | Yes | Point cloud reference | Classification codes | $0 (avoid licensed LAStools tools) | Verified and feasible |
| **XYZ** | Archicad [S38], Vectorworks [S42], CloudCompare | Plain text writer | n/a | Yes | Point cloud | XYZ (+RGB) only | $0 | Verified and feasible |
| **SVG** | Browsers, Illustrator, Vectorworks/Archicad (as image) | svgwrite / IfcConvert `.svg` floor plan | svgwrite MIT [S60]; IfcConvert LGPL [S43] | Yes | Vector graphics | Layer/group IDs | $0 | Verified and feasible |
| **PDF (vector plans)** | Everyone; Chief can import PDF [S36] | ReportLab (BSD) direct, or SVG → PDF via CairoSVG (LGPL-3) | ReportLab BSD; CairoSVG LGPL-3; **avoid PyMuPDF (AGPL)** [S60] | Yes | Markup only | None (optional PDF layers) | $0 | Verified and feasible |
| **CSV** | Excel, estimating tools | stdlib | n/a | Yes | Tabular | Schedules, quantities | $0 | Verified and feasible |
| **XLSX** | Excel, Numbers, Sheets | openpyxl (MIT) / XlsxWriter (BSD-2) | [S60] | Yes | Tabular | Schedules, quantities | $0 | Verified and feasible |
| **JSON / GeoJSON** | Our API, integrators, GIS | Own versioned JSON Schema; GeoJSON for 2D footprints | geojson BSD, shapely BSD-3 [S60] | Yes | n/a | Full (own schema) / 2D only (GeoJSON) | $0 | Verified and feasible |

---

## 4. Per-format details

### 4.1 DXF

- **Specification:** Autodesk publishes a DXF Reference in the AutoCAD/ObjectARX developer help (2026 and 2027 editions) [S10]. The format is openly documented, though Autodesk does not standardize it.
- **Library:** ezdxf (MIT, v1.4.5 on PyPI [S60]):
  - creates, reads, modifies and writes DXF R12, R2000, R2004, R2007, R2010, R2013 and R2018, in ASCII and binary;
  - keeps unknown third-party tags [S11].
- **Server-side Linux:** Yes, pure Python.
- **Supported targets:**
  - AutoCAD and AutoCAD LT. LT is 2D-focused with limited 3D [S25].
  - Chief Architect, which imports DWG/DXF compatible with AutoCAD 2025 and earlier and has a "CAD to Walls" tool [S35][S36].
  - Archicad, which opens DWG/DXF from AutoCAD 2000 onward (AC27 help) [S39].
  - Vectorworks, which imports DXF/DWG R2.5–2026 [S42].
  - SketchUp Pro, which imports DWG/DXF [S33]. That source is weak; confirm in the current Pro help.
- **What we preserve:**
  - 2D plans, with walls as paired polylines or hatched regions, on an AIA-style layer standard (our choice).
  - Doors and windows as named blocks with attributes (type, width, height, ID).
  - Rooms as closed polylines with area text.
  - Dimensions as true `DIMENSION` entities, so AutoCAD treats them as associative-capable dimension objects rather than exploded lines. *(Exact associativity on import: validate.)*
  - 3D can be added as 3DFACE/MESH entities.
- **What we lose:** No AutoCAD Architecture wall, door or space objects. Those are AEC custom objects, which ODA covers only in its separate Architecture SDK [S3].
- **Round-trip validation:** Open in AutoCAD (full) and AutoCAD LT, and check:
  - units (`$INSUNITS`);
  - layer names;
  - block attributes;
  - dimension values against Archisign measurements;
  - Chief "CAD to Walls" conversion;
  - Archicad/Vectorworks scale.
- **Classification:** **Verified and feasible.**

### 4.2 DWG

- **Specification:** Autodesk publishes no DWG specification. The Open Design Specification for .dwg (v5.4.1) is reverse-engineered by the ODA and is freely downloadable [S7].
- **ODA Drawings SDK** (formerly branded "Teigha"; ODA dropped that brand in Sep 2018 [S8]):
  - **Versions:** DWG from AutoCAD R12 (AC1009) to AutoCAD 2025 (AC1032), and can "save to any supported version" [S3].
  - **Platforms:** Windows, and Linux x86/x86_64 with GCC 8.3–13 [S4].
  - **AEC objects:** AutoCAD Architecture objects need the separate Architecture SDK, which is included in Commercial and above [S1][S3].
- **ODA membership tiers** (from the pricing page [S1]; scope details from the compare page and FAQ [S2]):

  | Tier | Initial | Renewal | Scope |
  |---|---|---|---|
  | Commercial | $3,000 | $2,250 | "Limited commercial use", distribution up to 100 seats |
  | Sustaining | $7,500 | $4,500 | Unlimited commercial use, **Web and SaaS use permitted** |
  | Founding | $37,500 | $18,000 | Adds full source code |
  | Non-commercial | $375 | $150 | Development only; must upgrade before commercial distribution |

  - The compare page shows different Commercial figures from the pricing page [S2]. **Confirm with ODA.**
- **Autodesk RealDWG** (licensed through Tech Soft 3D):
  - $8,000 USD (€7,500) per year for up to 10,000 end users, non-perpetual;
  - "a Windows desktop application only," and hosting a RealDWG app on a server is not allowed [S9].
  - **RealDWG does not fit our backend.**
- **LibreDWG:**
  - GPL-3.0-or-later; claims read and write of all DWG versions;
  - still labelled beta (0.15, 2026-11-28) [S12].
  - **SaaS:** GPL-3 does not require releasing source when the program only runs on our servers. The AGPL is the license that covers network use [S13]. Copyleft is therefore not the main blocker for SaaS.
  - **The real blockers** are beta quality, and the fact that any later distribution (on-prem, desktop helper, iOS) would trigger GPL obligations.
  - **iOS:** The FSF has stated that App Store distribution of GPL software was not compliant [S14]. **Do not put it in the iOS app.**
- **Classification:** **Requires commercial licensing** (ODA Sustaining).

### 4.3 RVT / RFA (Revit)

- **Specification:** None public. The Revit API is a .NET API for add-ins that run inside Revit (general knowledge; not re-verified).
- **Path A: APS Design Automation for Revit**
  - **How it works:** Autodesk runs headless Revit in its cloud. We upload an AppBundle (our Revit add-in), define an Activity, and post WorkItems. An add-in can create a new document from a supplied template and return `result.rvt` [S18].
  - **Pricing:** In Dec 2025 APS moved to a free tier with monthly caps on rated APIs (Automation is one) plus paid Flex prepay or pay-as-you-go [S15][S16].
    - Flex tokens: minimum purchase 100, expire 12 months after purchase [S15].
    - Autodesk stated that Revit/AutoCAD/Inventor Automation prices **increase**, and some previously free activities become billable. The per-activity rates are published only as an image [S15].
    - The current Revit token rate and free-tier cap could not be confirmed as text. Treat them as **not public in verifiable form; obtain a quote.**
  - **Limits:** 100 calls/min per app. Processing-time caps can be set by us [S17].
  - **Fidelity:** Highest available. Walls, doors, windows, rooms, floors and ceilings are created by the Revit API as native, hosted, editable elements. Revit versions follow whatever engines APS offers (check at contract time).
- **Path B: ODA BimRv SDK**
  - **Read:** RVT/RFA 2011+.
  - **Write:** Full and incremental save, **latest version only**.
  - **Element creation:**
    - Supported: "simple BIM elements", such as basic walls from a line or arc, floors, openings, views and family geometry.
    - Beta on the roadmap: walls from curve sets plus WallType [S5].
  - **Platforms:** Linux x86_64 and ARM64, macOS, Windows [S6].
  - **Price:** $6,250 extension at Sustaining level ($12,500 Founding), on top of Sustaining membership. Not available to Commercial members [S1].
  - **Caveat:** Whether BimRv files open cleanly in every current Revit release must be validated. The vendor says only that files are "meant to be fully compatible with Revit" [S5].
- **Path C: IFC opened or linked in Revit (interim, $0)**
  - **Open IFC:** Revit creates a new model from the default template. Walls auto-join when Auto-Join is on, and an IFC-to-category mapping file controls categories. Autodesk warns that 1:1 translation is not possible and recommends linking as reference [S19][S20].
  - **Link IFC:** Read-only. Revit 2024.1 introduced a new geometry framework for linked IFC [S22].
  - **Native walls:** Community reports say IFC from Revit itself mostly round-trips walls as walls, but IFC from other tools produces non-parametric DirectShapes that cannot host doors or windows [S21]. Validate with our own IFC.
  - **Expected result:** Categories, properties and geometry are good; native parametric editing is limited.
- **Classification:** **Requires commercial licensing** (APS or ODA BimRv).

### 4.4 SKP (SketchUp)

- **Specification:** Proprietary. The official route is the SketchUp C API / desktop SDK, which "reads and writes SKP" and can create new files [S27][S28].
- **Access:**
  - The Developer Center says "Request Access" [S27].
  - A forum thread from Aug 2026 shows an applicant with no response, and relays that the SDK is being reworked with hope to make it "publicly available again soon" [S29].
  - Forum guidance (Jan 2026, non-staff) says the license is non-transferable. Whether a public, unauthenticated web API is allowed was referred to developer-support [S30].
  - **The full license text was not publicly retrievable. Server/SaaS terms are unknown.**
- **Platforms:** Windows (DLLs) and macOS (framework). No official Linux build; WINE was only an unofficial suggestion [S28][S31]. A Windows or macOS export worker would be required.
- **Alternatives already accepted by SketchUp:**
  - IFC import of IFC2x3 and IFC4 (SketchUp 2026), with tags per IFC class [S32].
  - DWG/DXF, DAE and 3DS import [S33].
- **Classification:** **Requires partner approval.**

### 4.5 PLAN (Chief Architect)

- **Native format:** No public SDK or file specification found. The Chief Architect import/export knowledge base lists no API for `.plan` [S36].
- **What Chief imports:**
  - DWG/DXF compatible with AutoCAD 2025 and earlier. Xrefs and ACIS solids are not imported [S35].
  - "CAD to Walls" from imported DWG/DXF [S36].
  - PDF and images [S36].
  - 3D symbols in 3D `.dwg`, `.dxf`, `.obj`, `.3ds`, `.stl`, `.skp` and `.dae`. These come in as generic fixtures by default [S34].
  - IFC import is **not confirmed** by any official Chief source found.
- **Recommended path:**
  - DXF plan with walls on a dedicated layer, so users can run CAD-to-Walls;
  - OBJ/DAE for cabinets and fixtures.
  - The result needs human conversion work.
- **Classification:** **Not currently feasible** (native). The DXF fallback is feasible but needs manual CAD-to-Walls work by the user.

### 4.6 PLN / PLA (Archicad)

- **Native format:** No public PLN specification found. PRONOM documents only the signature [S40].
- **API:** The Graphisoft API Development Kit builds add-ons that load *inside* Archicad and are version-locked [S40]. A 2019 forum question about reading PLN without Archicad had no documented solution [S40].
- **What Archicad imports:**
  - IFC (`.ifc`, `.ifcxml`, ifcZIP), Rhino `.3dm`, SketchUp `.skp`, KMZ, STL, FBX, and 3DS via Goodies [S37].
  - DWG/DXF [S39].
  - Point clouds in `.e57` and `.xyz`, with "basic" handling and performance issues above 2–4 GB [S38].
- **Recommended path:** IFC4 (or IFC2x3 Coordination View) as primary; DXF for 2D; E57 for scans.
- **Classification:** **Not currently feasible** (native). IFC route is feasible.

### 4.7 VWX (Vectorworks)

- **Native format:** No public VWX specification found.
- **SDK:**
  - The Vectorworks SDK license grants a royalty-free license to develop applications "that work with Vectorworks products" [S41].
  - It is a C++ plug-in SDK (Windows/macOS).
  - Vectorworks 2026 requires a developer credentials file for SDK plug-ins [S41].
  - No standalone VWX writer is documented.
- **What Vectorworks imports** (from the Vectorworks 2026 comparison chart; product-tier columns are unlabelled in the extracted text [S42]):
  - IFC, IFCXML and IFCZIP (2x2, 2x3, 4).
  - DXF/DWG R2.5–2026.
  - SKP 4–2025.
  - OBJ.
  - Point clouds: LAZ, LAS, PTS, E57, XYZ, PLY.
- **Classification:** **Not currently feasible** (native). IFC/DWG/point-cloud routes are feasible.

### 4.8 KIT (2020 Design)

- Covered by another agent: see [2020-design-integration.md](./2020-design-integration.md) and [_raw/twindo-cad-compatibility.md](./_raw/twindo-cad-compatibility.md).
- This document did not research `.KIT`. The classification in §3 is a placeholder until that document is final.

### 4.9 IFC (IFC2x3, IFC4, IFC4.3)

- **Specification:** Open, by buildingSMART.
  - IFC 4.3 is published as **ISO 16739-1:2024** [S44].
  - buildingSMART's IFC4X3_ADD2 documentation states it matches the ISO content [S44].
  - A secondary source notes that the IFC 4.3 changes are mostly for infrastructure, and that few tools were certified for 4.3 at the time [S44]. **For building exchange today, target IFC4 (and offer IFC2x3 for older importers).**
- **Library: IfcOpenShell**
  - LGPL-3.0-or-later.
  - Full parsing of IFC2x3 TC1, IFC4 Add2 TC1, 4x1, 4x2 and 4x3 Add2. Extensive geometry for 2x3 and 4 [S43].
  - Active development: commits and releases on 2026-12-12 [S43].
  - IfcConvert outputs OBJ, DAE, GLB, STEP, IGES, XML, JSON, SVG floor plans, TTL and IFC [S43].
- **Alternatives:**
  - web-ifc (MPL-2.0; reads and writes IFC in JS/WASM) [S45].
  - xBIM (CDDL; .NET). Its geometry engine's build requires the Windows SDK [S46].
- **Semantic mapping from our model:**

  | Our object | IFC entity |
  |---|---|
  | Wall | `IfcWall`, with `IfcMaterialLayerSet` for thickness |
  | Door / window | `IfcDoor` / `IfcWindow` via `IfcOpeningElement` + `IfcRelVoidsElement` / `IfcRelFillsElement` |
  | Room | `IfcSpace` |
  | Floor | `IfcSlab` (FLOOR) |
  | Ceiling | `IfcCovering` (CEILING) |
  | Stair | `IfcStair` |
  | Column | `IfcColumn` |
  | Cabinet | `IfcFurniture` |
  | Fixture | `IfcSanitaryTerminal` / `IfcLightFixture` etc. |
  | Quantities | `Qto_*` sets |

  *(Entity names are from the IFC schema; not re-verified individually.)*
- **Importer fidelity:**
  - **Revit:** see §4.3.
  - **ACA 2026:** certified IFC2x3 import/export; IFC4_ADD1 import "stable" but crashes or missing objects possible, especially RV/DTV [S24].
  - **SketchUp 2026:** imports 2x3 and 4, with tags per class [S32].
  - **Vectorworks:** 2x2, 2x3 and 4 [S42].
  - **Archicad:** "latest and most widely used" IFC versions (AC28 help, via search) [S37].
- **Server/iOS licensing:**
  - **SaaS:** LGPL is fine.
  - **iOS app:** Static linking of LGPL code obliges us to supply object files so users can relink [S13]. Keep IfcOpenShell server-side.
- **Classification:** **Verified and feasible.**

### 4.10 OBJ, STL, PLY, glTF/GLB

- **Specifications:**
  - glTF 2.0 is ISO/IEC 12113:2022, with Khronos keeping control of the spec [S59].
  - OBJ, STL and PLY are de-facto formats without a current standards body (not re-verified).
- **Generators:**
  - trimesh (MIT) and pygltflib (MIT) [S60].
  - three.js exporters (MIT): GLTF, OBJ, PLY, STL, USDZ, DRACO [S51].
  - Open3D (MIT) [S49].
  - Assimp (BSD-3-style) [S52].
  - **Avoid plyfile (GPL-3)** [S60].
- **Semantics:** Mesh only. glTF `extras` and node names can carry our IDs, which is useful for viewers but not read as BIM by CAD tools.
- **Classification:** **Verified and feasible** (all four).

### 4.11 USD / USDZ

- **License:** OpenUSD is under the Tomorrow Open Source Technology License 1.0, which is Apache-2.0 with a different trademark section [S57]. `usd-core` 26.11 is on PyPI [S60].
- **Specification:** AOUSD ratified Core Specification 1.0 in Dec 2025 [S57].
- **On iOS:**
  - Apple's `MDLAsset.export(to:)` picks the format from the file extension. Use `canExportFileExtension` to check support [S58].
  - Developer reports say `.usdz` export via ModelIO returned false in some OS versions. Check this on current iOS (unverified).
  - three.js has a USDZExporter (MIT) [S51].
- **Validation:** USDZ must be checked in AR Quick Look on real iPhone/iPad hardware.
- **Classification:** USD **Verified and feasible**; USDZ **Requires physical-device testing.**

### 4.12 E57

- **Specification:** ASTM E2807 (purchasable; binary + XML) [S55].
- **Library:** libE57Format (BSL-1.0, permissive, iOS-safe) [S55]; pye57 (MIT) [S60].
- **Targets:**
  - Revit indexes raw point cloud formats into RCP/RCS on insert [S23].
  - ReCap imports E57 [S23].
  - Archicad imports E57 and XYZ [S38].
  - Vectorworks imports E57 [S42].
- **Classification:** **Verified and feasible.**

### 4.13 LAS / LAZ

- **Specification:** ASPRS LAS 1.4 R15 (2019). Maintenance moved to GitHub, and LAS 2.0 is suspended [S56].
- **Libraries:**
  - PDAL (BSD) [S53].
  - LASzip and laz-perf (Apache-2.0) [S54].
  - laspy (BSD-2) and lazrs (MIT) [S60].
- **LAStools:** Split licensing. LASzip, LASlib and some tools are open, but most processing tools "require licensing for any commercial, government, or production use" [S54]. **Do not use the closed tools in production without a license.**
- **Targets:** ReCap → Revit [S23]; Vectorworks [S42].
- **Classification:** **Verified and feasible.**

### 4.14 XYZ

- Plain ASCII points, with no formal specification (not re-verified).
- Accepted by Archicad [S38] and Vectorworks [S42].
- **Classification:** **Verified and feasible.**

### 4.15 SVG and vector PDF plans

- **SVG:**
  - Use svgwrite (MIT) [S60], or IfcConvert's SVG floor-plan output [S43].
  - SVG is a W3C Recommendation (not re-verified).
- **PDF:**
  - Use ReportLab (BSD) [S60] directly, or SVG → PDF via CairoSVG (LGPL-3) [S60].
  - **PyMuPDF is AGPL-3.0 or Artifex commercial** [S60]. Exclude it from the SaaS stack unless licensed.
  - PDF is ISO 32000 (not re-verified).
- **Chief Architect** can import PDF for tracing [S36].
- **Classification:** **Verified and feasible.**

### 4.16 CSV, XLSX, JSON, GeoJSON

- **Libraries:** CSV uses the stdlib. XLSX uses openpyxl (MIT) or XlsxWriter (BSD-2) [S60]. GeoJSON uses `geojson` (BSD) and shapely (BSD-3) [S60].
- **Our JSON:** A versioned JSON Schema is the canonical interchange format and the source for every other exporter.
- **GeoJSON:** Use it only for 2D footprints/rooms (RFC 7946, WGS84; not re-verified). It is not suited to local building coordinates unless georeferenced.
- **Classification:** **Verified and feasible.**

---

## 5. Backend geometry stack: licenses and commercial-use implications

| Library | License (verified 2026-12-12) | SaaS on our Linux servers | Shipping inside the iOS app |
|---|---|---|---|
| IfcOpenShell | LGPL-3.0-or-later [S43] | OK | Avoid. Static linking requires providing relinkable object files [S13] |
| Open CASCADE (OCCT) | LGPL-2.1 + Open CASCADE exception for header-derived object code [S47] | OK | Possible but needs counsel. Same LGPL relinking question |
| CGAL | Mix: kernel/support LGPL-3+, most algorithms GPL-3+. Commercial licenses from GeometryFactory, price not public [S48] | GPL parts are OK if never distributed [S13] | GPL packages: no. Buy a commercial license if needed |
| Open3D | MIT [S49] | OK | OK |
| OpenCV | Apache-2.0 [S50] | OK | OK |
| ezdxf | MIT [S11] | OK | OK |
| LibreDWG | GPL-3.0+ (beta) [S12] | Legally OK if never distributed [S13]; quality risk | No [S14] |
| ODA Drawings / IFC / Architecture SDKs | Proprietary membership; Sustaining needed for Web/SaaS [S1][S2] | OK at Sustaining+ | Distribution allowed at Commercial (≤100 seats) or Sustaining (unlimited) [S2]. iOS platform support not confirmed [S4] |
| ODA BimRv | Paid extension, Sustaining+ [S1] | OK (Linux builds) [S6] | Not evaluated |
| Teigha | Former brand of the ODA SDKs (renamed 2018) [S8] | — | — |
| RealDWG | $8,000/yr ≤10k users; Windows desktop only; **no server hosting** [S9] | **Not permitted** | Not supported |
| xBIM | CDDL [S46] | OK (.NET); geometry build needs Windows SDK [S46] | n/a |
| web-ifc | MPL-2.0 [S45] | OK | OK in a web view/JS; file-level copyleft on modified MPL files (not re-verified) |
| That Open Engine components | MIT [S45-b] | OK | OK |
| three.js (+ exporters) | MIT [S51] | OK (Node) | OK |
| PDAL | BSD [S53] | OK | OK |
| LASzip / laz-perf | Apache-2.0 [S54] | OK | OK |
| LAStools (closed tools) | Commercial license required [S54] | Needs license | Needs license |
| libE57Format | BSL-1.0 [S55] | OK | OK |
| OpenUSD | TOST-1.0 (Apache-2.0 variant) [S57] | OK | OK |
| Assimp | BSD-3-style [S52] | OK | OK |
| PyMuPDF | AGPL-3.0 or commercial [S60] | **AGPL triggers on network use [S13]**. Avoid | Avoid |
| plyfile | GPL-3.0+ [S60] | OK if not distributed; prefer Open3D/trimesh | No |

---

## 6. Recommended export strategy by phase

### Phase 0: MVP (open formats only, $0 licensing, all on Linux)

1. **Canonical model:** Versioned Archisign JSON Schema, the source for every other exporter.
2. **IFC4 + IFC2x3** via IfcOpenShell, with full semantic mapping (§4.9), `IfcSpace` rooms and `Qto_*` quantities. This is the primary route into Revit, Archicad, Vectorworks and SketchUp.
3. **DXF R2013/R2018** via ezdxf:
   - 2D floor plan, reflected ceiling plan and elevations;
   - layered, with door/window blocks and real `DIMENSION` entities.
   - This is the primary route into AutoCAD/LT and Chief Architect (CAD-to-Walls).
4. **GLB/glTF, OBJ, STL, USD/USDZ** for visualization and AR.
5. **Point clouds:** E57 (libE57Format), LAS/LAZ (PDAL/laspy+lazrs), PLY (Open3D), XYZ.
6. **Documents:** SVG + vector PDF plans (ReportLab), CSV/XLSX schedules (openpyxl/XlsxWriter), GeoJSON footprints.
7. **License guardrails in CI:** Block AGPL/GPL packages (PyMuPDF, plyfile, LibreDWG, CGAL-GPL) from the server image unless approved, and block all GPL/LGPL from the iOS bundle.

### Phase 1: Validation lab (months 1–3 after MVP)

- Buy or arrange desktop licenses (§8). Build golden-file round-trip tests per target app.
- Tune IFC export per importer (Revit category mapping file, Archicad/Vectorworks translators).
- Document fidelity per app in the product UI ("opens in Revit as reference geometry; walls not natively hosted").

### Phase 2: DWG (when customer demand for DWG over DXF is evidenced)

- Join ODA at **Sustaining** ($7,500 / $4,500 per yr), the lowest tier permitting Web/SaaS [S1][S2]. Start on a Non-commercial membership for prototyping ($375) [S2].
- Sustaining also unlocks the IFC SDK and the Architecture SDK (ACA objects) [S1].

### Phase 3: Native RVT (when Revit-centric customers require native walls/doors)

1. **Pilot APS Design Automation for Revit on the free tier.** Build one Revit add-in that consumes our JSON and creates native walls, doors, windows, rooms, floors and ceilings.
2. **Get a written Autodesk quote** for the Revit Automation token rate before committing [S15].
3. **Compare with ODA BimRv** ($6,250 extension on top of Sustaining [S1]). Consider it only if self-hosting is required, and only after validating its basic and beta wall creation [S5].

### Phase 4: SKP (if SketchUp users are a priority segment)

- Apply for SketchUp SDK access now (lead time is uncertain [S29]). Get written confirmation of server/SaaS use from Trimble [S30].
- Plan a Windows or macOS worker, since there is no Linux build [S31].
- Until then, SketchUp users get IFC (2026 importer) and DWG/DXF/DAE [S32][S33].

### Not pursued (no native path)

- **PLAN, PLN/PLA, VWX:** Serve these through IFC, DXF/DWG, OBJ/DAE and point clouds. Revisit only if Chief Architect, Graphisoft or Vectorworks offer a partner program for third-party file writing. Each vendor would need to be contacted.

---

## 7. Decisions requiring founder approval

| # | Decision | Known cost (public) | When |
|---|---|---|---|
| 1 | ODA Non-commercial membership for DWG/BimRv prototyping (development only; cannot ship) | $375 initial / $150 renewal [S2] | Phase 1 |
| 2 | ODA **Sustaining** membership (DWG/DXF, IFC, Architecture SDKs; Web/SaaS permitted) | $7,500 initial / $4,500 per yr [S1] | Phase 2 |
| 3 | ODA **BimRv** extension (native RVT/RFA) | $6,250 at Sustaining [S1] (billing cadence: confirm in agreement) | Phase 3 (alternative to #4) |
| 4 | **Autodesk APS paid tier** (Flex prepay min 100 tokens, 12-month expiry, or pay-as-you-go) for Revit Design Automation | Revit per-hour token rate **not public as text**; token unit price not verified. Get a quote [S15] | Phase 3 |
| 5 | **SketchUp SDK** application and acceptance of Trimble license terms (full terms not public) | Fee not published [S27][S30] | Apply in Phase 1; use in Phase 4 |
| 6 | Windows/macOS build-and-export worker (for SketchUp SDK; optional for testing) | Infra cost (not researched) | Phase 4 |
| 7 | Desktop software licenses for the validation lab (§8) | Prices not researched in this pass | Phase 1 |
| 8 | Open-source license policy: allow or deny GPL/AGPL on servers (LibreDWG, CGAL GPL, PyMuPDF) | $0 / legal review | Before MVP |
| 9 | Optional CGAL commercial license (GeometryFactory) if GPL CGAL algorithms are needed | Price not public [S48] | Only if needed |
| 10 | Legal review of LGPL compliance if IfcOpenShell/OCCT are ever shipped in the iOS app | Counsel time | Before any on-device IFC |

*Not recommended:* Autodesk RealDWG. Server hosting is prohibited [S9].

---

## 8. Validation requirements (round-trip testing)

**Golden test set:**
- 5–10 scanned spaces, including a multi-room apartment, an L-shaped room, a stair, a kitchen with cabinets, and a column grid.
- Each has a hand-measured reference (tape/laser) for dimension tolerance checks.

| Target app | License needed | Formats to validate | Pass criteria |
|---|---|---|---|
| AutoCAD (full) | AutoCAD subscription | DXF (R2013/R2018), DWG (Phase 2), point cloud attach | Opens without audit errors; units correct; layers and blocks named; `DIMENSION` values match model within tolerance |
| AutoCAD LT | LT subscription | DXF, DWG | Same 2D checks. LT cannot attach point clouds [S25] |
| AutoCAD Architecture toolset | AutoCAD subscription w/ toolsets | IFC2x3/IFC4 import [S24]; DWG with AEC objects (if Architecture SDK used) | IFC objects appear; note crash/missing-object cases [S24] |
| Revit | Revit subscription | IFC Open + Link [S19][S20]; RVT from APS/BimRv (Phase 3); E57/LAS → RCP indexing [S23] | Categories correct; wall join; can doors host? (expected: often no for IFC [S21]); room areas; native RVT opens in all target Revit versions |
| SketchUp Pro (2026) | SketchUp Pro/Studio | IFC2x3/4 [S32], DWG/DXF, DAE; SKP (Phase 4) | Tags per IFC class; components; scale |
| Archicad | Archicad license | IFC, DXF/DWG, SKP, E57/XYZ [S37][S38][S39] | Elements mapped to Archicad tools (degree to be measured); point cloud placement |
| Vectorworks | Vectorworks Architect (tier to confirm [S42]) | IFC, DWG/DXF, OBJ, E57/LAS/LAZ/PLY | Same as Archicad |
| Chief Architect | Chief Architect license | DXF/DWG + CAD-to-Walls [S36]; OBJ/DAE/STL/SKP symbols [S34]; PDF | Walls convertible with CAD-to-Walls; symbols scale correctly |
| 2020 Design | See [2020-design-integration.md](./2020-design-integration.md) | KIT | — |
| ReCap | ReCap (Pro for full use; not re-verified) | E57, LAS/LAZ [S23] | Imports and indexes; coordinates preserved |
| iPhone/iPad (physical) | Apple developer account | USDZ (AR Quick Look), on-device export paths [S58] | Renders at true scale; materials; file size budget |

**Automated pre-checks** (run in CI before any manual test; tools named here were not re-verified this pass):
- IfcOpenShell schema validation of every IFC;
- re-read every DXF with ezdxf and compare entity counts and extents;
- Khronos glTF-Validator;
- OpenUSD `usdchecker` for USDZ;
- PDAL `info` on LAS/LAZ;
- libE57Format read-back on E57.

**Who signs off:**
- An architect or BIM professional reviews Revit/Archicad/Vectorworks results each release.
- IFC fidelity in Revit falls under **Requires professional human assistance** until proven.

---

## 9. Sources (all verified 2026-12-12 unless noted)

- **[S1]** ODA Membership Pricing: tiers, prices, extensions incl. BimRv. https://www.opendesign.com/pricing.md (verified 2026-12-12)
- **[S2]** ODA plan comparison ("Web and SaaS usage permitted" at Sustaining; Commercial ≤100 seats) and FAQ. https://www.opendesign.com/pricing/compare ; https://www.opendesign.com/faq/question/membership-type-cad-program-distributed-free-which-membership-level-do-we-need.md ; https://www.opendesign.com/faq/question/do-you-have-special-type-membership-so-we-could-try-out-cheaper-cost-during.md ; https://www.opendesign.com/pricing/individual.md (verified 2026-12-12 via search extracts)
- **[S3]** ODA Drawings SDK product page (AC1009–AC1032; Architecture SDK for ACA objects). https://www.opendesign.com/products/drawings.md (verified 2026-12-12)
- **[S4]** ODA Drawings supported platforms (Windows, Linux GCC). https://opendesign.com/node/4050 (verified 2026-12-12 via search extract)
- **[S5]** ODA BimRv SDK product page. https://www.opendesign.com/products/bimrv (verified 2026-12-12)
- **[S6]** ODA BimRv supported platforms. https://www.opendesign.com/supported-platforms/bimrv.md (verified 2026-12-12)
- **[S7]** Open Design Specification for .dwg files; Library of Congress DWG format description. https://opendesign.com/files/guestdownloads/OpenDesign_Specification_for_.dwg_files.pdf ; https://loc.gov/preservation/digital/formats/fdd/fdd000445.shtml (verified 2026-12-12)
- **[S8]** ODA rebranding (Teigha brand dropped, Sep 2018). https://www.opendesign.com/blog/2018/september/oda-announces-new-branding.md (verified 2026-12-12)
- **[S9]** Tech Soft 3D RealDWG licensing (price, Windows desktop only, no server hosting). https://www.techsoft3d.com/oem/realdwg (verified 2026-12-12)
- **[S10]** AutoCAD 2026/2027 developer help (DXF Reference); LoC DXF description. https://help.autodesk.com/view/OARX/2026/ENU/ ; https://loc.gov/preservation/digital/formats/fdd/fdd000446.shtml (verified 2026-12-12)
- **[S11]** ezdxf README (MIT; DXF versions). https://github.com/mozman/ezdxf (verified 2026-12-12)
- **[S12]** LibreDWG README, NEWS, COPYING (GPL-3.0+, v0.15 beta 2026-11-28). https://github.com/LibreDWG/libredwg (verified 2026-12-12)
- **[S13]** GNU GPL FAQ (#UnreleasedMods, #UnreleasedModsAGPL, #LGPLStaticVsDynamic). https://www.gnu.org/licenses/gpl-faq.html (verified 2026-12-12)
- **[S14]** FSF, "GPL enforcement in Apple's App Store" (2010-05-25). https://www.fsf.org/news/2010-05-app-store-compliance (verified 2026-12-12)
- **[S15]** APS Business Model Evolution (Dec 2025; Flex tokens; Automation price increase). https://aps.autodesk.com/blog/aps-business-model-evolution (verified 2026-12-12)
- **[S16]** APS free/paid tier post (15 Dec 2025). https://aps.autodesk.com/node/3852 (verified 2026-12-12)
- **[S17]** Design Automation rate limits and quotas. https://aps.autodesk.com/en/docs/design-automation/v3/developers_guide/rate-limits/da-rate-limits (verified 2026-12-12 via search extract)
- **[S18]** APS blog: NewProjectDocument in Design Automation for Revit. https://aps.autodesk.com/blog/when-working-newprojectdocument-design-automation-api (verified 2026-12-12 via search extract)
- **[S19]** Revit help: Open an IFC File (2027). https://help.autodesk.com/cloudhelp/2027/ENU/Revit-Model/files/GUID-21EFC097-96F3-428A-AFA4-BFEA4EDAB3D2.htm (verified 2026-12-12)
- **[S20]** Revit help: Link an IFC File (2026); Revit API IFCImportOptions.AutoJoin. https://help.autodesk.com/cloudhelp/2026/ENU/Revit-Model/files/GUID-DE8B322A-A507-4E03-93EC-AA21F354E43B.htm ; https://help.autodesk.com/cloudhelp/2026/ENU/Revit-API-MainReference/files/html/abf3e142-3f21-9161-e799-7a6b6e3c30b0.htm (verified 2026-12-12)
- **[S21]** Autodesk community: converting IfcWall to native Revit walls (user answers, not official). https://forums.autodesk.com/t5/revit-architecture-forum/converting-ifc-elements-into-native-revit-elements-e-g-ifcwall/m-p/13424573 (verified 2026-12-12 via search extract; page itself returned 403)
- **[S22]** Autodesk blog: Revit 2024 enhancements to IFC geometric fidelity. https://www.autodesk.com/blogs/aec/2023/07/24/revit-2024-enhancements-to-ifc-geometric-fidelity/ (verified 2026-12-12 via search extract)
- **[S23]** Revit help: Insert a Point Cloud File (2025); ReCap supported formats; RCP vs RCS. https://help.autodesk.com/cloudhelp/2025/ENU/Revit-Model/files/GUID-B89AD692-C705-458F-A638-EE7DD83D694C.htm ; https://help.autodesk.com/cloudhelp/ENU/Reality-Capture/files/Getting_Started/supported_file_formats.html (verified 2026-12-12 via search extract)
- **[S24]** AutoCAD Architecture 2026: About Importing and Exporting IFC Files. https://help.autodesk.com/cloudhelp/2026/ENU/AutoCAD-Architecture/files/GUID-39E247EA-AF9E-4BF4-8821-040A405F3778.htm (verified 2026-12-12)
- **[S25]** AutoCAD vs AutoCAD LT; LT 2026 help on AutoCAD drawings. https://www.autodesk.com/blogs/autocad/autocad-vs-autocad-lt/ ; https://help.autodesk.com/cloudhelp/2026/ENU/AutoCAD-LT/files/GUID-97C5344F-CF59-4B02-9EA2-22247820D239.htm (verified 2026-12-12 via search extract)
- **[S26]** Autodesk: What file formats can AutoCAD import? https://autodesk.com/support/technical/article/What-file-formats-can-AutoCAD-import (verified 2026-12-12 via search extract)
- **[S27]** SketchUp Developer Center (desktop SDK reads/writes SKP; Request Access). https://developer.sketchup.com/ (verified 2026-12-12)
- **[S28]** SketchUp C API documentation. https://extensions.sketchup.com/developers/sketchup_c_api/sketchup/index.html (verified 2026-12-12 via search extract)
- **[S29]** SketchUp forum: Pending C++ SDK Access Approval (Aug 2026). https://forums.sketchup.com/t/pending-c-sdk-access-approval-facadeos/349252 (verified 2026-12-12)
- **[S30]** SketchUp forum: SDK usage for Web API (Jan 2026). https://forums.sketchup.com/t/sdk-usage-for-web-api/343898 (verified 2026-12-12)
- **[S31]** SketchUp forum: Linux version of the SketchUp C SDK? https://forums.sketchup.com/t/linux-version-of-the-sketchup-c-sdk/37842 (verified 2026-12-12 via search extract)
- **[S32]** SketchUp help: Importing and Exporting IFC Files. https://help.sketchup.com/en/importing-and-exporting-ifc-files (verified 2026-12-12)
- **[S33]** SketchUp help (Schools/Pro import lists; weak source, confirm in current Pro help). https://help.sketchup.com/ja-jp/sketchup-schools/importing-models-components-and-images (verified 2026-12-12 via search extract)
- **[S34]** Chief Architect KB-00117: Locating and Importing 3D Symbols. https://www.chiefarchitect.com/support/article/KB-00117/locating-and-importing-3d-symbols.html (verified 2026-12-12 via search extract)
- **[S35]** Chief Architect KB-00283: Troubleshooting DWG/DXF File Import Issues. https://www.chiefarchitect.com/support/article/KB-00283/troubleshooting-dwg-dxf-file-import-issues.html (verified 2026-12-12 via search extract)
- **[S36]** Chief Architect support: Import/Export category (CAD to Walls, PDF import, plan → DWG/DXF). https://www.chiefarchitect.com/support/category/270/import-export.html (verified 2026-12-12)
- **[S37]** Graphisoft help: Model/3D Formats Opened by Archicad. https://help.graphisoft.com/AC/28/INT/_AC28_Help/120_Interoperability/120_Interoperability-6.htm (verified 2026-12-12)
- **[S38]** Graphisoft help: Working with Point Clouds; support article on placing point clouds. https://help.graphisoft.com/AC/27/INT/_AC27_Help/120_Interoperability/120_Interoperability-31.htm ; https://support.graphisoft.com/hc/en-us/articles/31780962211729-How-to-place-a-point-cloud-in-Archicad (verified 2026-12-12 via search extract)
- **[S39]** Graphisoft help: CAD Formats Opened by Archicad (AC27). https://help.graphisoft.com/START/27/INT/_AC27_Help/120_Interoperability/120_Interoperability-4.htm (verified 2026-12-12 via search extract)
- **[S40]** Graphisoft community: API to read PLN without Archicad; Archicad API reference; PRONOM fmt/1913. https://community.graphisoft.com/t5/Archicad-C-API/Is-there-any-API-that-can-read-pln-file-also-don-t-open-it-in/td-p/269417 ; https://archicadapi.graphisoft.com/api-reference ; https://www.nationalarchives.gov.uk/PRONOM/fmt/1913 (verified 2026-12-12 via search extract)
- **[S41]** Vectorworks SDK License (2020 PDF); Vectorworks developer-sdk repo. https://download2.vectorworks.net/www_misc/Vectorworks_SDK_License_10_2020.pdf ; https://github.com/Vectorworks/developer-sdk (verified 2026-12-12 via search extract)
- **[S42]** Vectorworks 2026 feature comparison chart (Japanese). https://www.vectorworks.co.jp/download/pdf/vectorworks2026_clg-compare.pdf (verified 2026-12-12 via search extract)
- **[S43]** IfcOpenShell README/COPYING (LGPL-3.0; schemas) and IfcConvert usage (output formats). https://github.com/IfcOpenShell/IfcOpenShell ; https://docs.ifcopenshell.org/ifcconvert/usage.html (verified 2026-12-12)
- **[S44]** ISO 16739-1:2024; buildingSMART IFC 4.3 ADD2 documentation; Nordic BIM IFC 4.3 note. https://www.iso.org/standard/84123.html ; https://ifc43-docs.standards.buildingsmart.org ; https://www.nordicbim.com/knowledge/en/ifc-4.3 (verified 2026-12-12 via search extract)
- **[S45]** web-ifc (MPL-2.0; read/write IFC). https://github.com/ThatOpen/engine_web-ifc (verified 2026-12-12). **[S45-b]** That Open engine_components (MIT). https://github.com/ThatOpen/engine_components (verified 2026-12-12)
- **[S46]** xBIM Essentials (CDDL) and XbimGeometry (Windows SDK build requirement). https://github.com/xBimTeam/XbimEssentials ; https://github.com/xBimTeam/XbimGeometry (verified 2026-12-12)
- **[S47]** Open CASCADE Technology (LGPL-2.1 + OCCT exception). https://github.com/Open-Cascade-SAS/OCCT (verified 2026-12-12)
- **[S48]** CGAL license page; CGAL Installation/LICENSE. https://www.cgal.org/license.html ; https://github.com/CGAL/cgal (verified 2026-12-12)
- **[S49]** Open3D (MIT). https://github.com/isl-org/Open3D (verified 2026-12-12)
- **[S50]** OpenCV (Apache-2.0). https://github.com/opencv/opencv (verified 2026-12-12)
- **[S51]** three.js (MIT); exporters directory (GLTF, OBJ, PLY, STL, USDZ, DRACO, EXR, KTX2). https://github.com/mrdoob/three.js/tree/dev/examples/jsm/exporters (verified 2026-12-12 via GitHub API)
- **[S52]** Assimp (BSD-3-style). https://github.com/assimp/assimp (verified 2026-12-12)
- **[S53]** PDAL (BSD). https://github.com/PDAL/PDAL (verified 2026-12-12)
- **[S54]** LASzip (Apache-2.0); laz-perf (Apache-2.0); LAStools LICENSE.txt (open vs licensed tools). https://github.com/LASzip/LASzip ; https://github.com/hobuinc/laz-perf ; https://github.com/LAStools/LAStools/blob/master/LICENSE.txt (verified 2026-12-12)
- **[S55]** libE57Format (BSL-1.0); ASTM E2807; LoC E57 description. https://github.com/asmaloney/libE57Format ; https://store.astm.org/standards/e2807 ; https://loc.gov/preservation/digital/formats/fdd/fdd000563.shtml (verified 2026-12-12)
- **[S56]** ASPRS LAS Specification page; USGS LAS 1.4 R15 reference. https://www.asprs.org/LAS_Specification ; https://www.usgs.gov/ngp-standards-and-specifications/update-las-reference-r15 (verified 2026-12-12 via search extract)
- **[S57]** OpenUSD LICENSE.txt (TOST-1.0); AOUSD Core Specification 1.0 announcement. https://github.com/PixarAnimationStudios/OpenUSD/blob/release/LICENSE.txt ; https://aousd.org/uncategorized/core-spec-announcement/ (verified 2026-12-12)
- **[S58]** Apple Model I/O `MDLAsset.export(to:)`; developer forum on USD export. https://developer.apple.com/documentation/modelio/mdlasset/export(to:) ; https://developer.apple.com/forums/thread/745233 (verified 2026-12-12 via search extract)
- **[S59]** ISO/IEC 12113:2022 (glTF 2.0); Khronos press release. https://www.iso.org/standard/83990.html ; https://www.khronos.org/news/press/khronos-gltf-2.0-released-as-an-iso-iec-international-Standard (verified 2026-12-12)
- **[S60]** PyPI package metadata (license fields): openpyxl, XlsxWriter, reportlab, CairoSVG, svgwrite, trimesh, pygltflib, plyfile, pye57, laspy, lazrs, usd-core, ifcopenshell, ezdxf, open3d, pdal, shapely, geojson, PyMuPDF. https://pypi.org/project/openpyxl/ (and the same URL pattern for each package) (verified 2026-12-12)
