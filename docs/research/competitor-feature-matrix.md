# Competitor feature matrix and requirement traceability seed

- **Status:** M0 research synthesis, for founder review
- **Date:** 2026-12-12
- **Inputs:** the "Feature rows" tables in [_raw/direct-competitors.md](./_raw/direct-competitors.md#feature-rows) and [_raw/additional-competitors.md](./_raw/additional-competitors.md#feature-rows), plus per-competitor sections in those files, [_raw/twindo-cad-compatibility.md](./_raw/twindo-cad-compatibility.md), [2020-design-integration.md](./2020-design-integration.md) and [cad-format-feasibility.md](./cad-format-feasibility.md). No new web research.
- **Companions:** [competitor-analysis.md](./competitor-analysis.md), [competitor-pricing.md](./competitor-pricing.md), [integration-matrix.md](./integration-matrix.md)

**Legend.** Yes / No / Partial / Unverified, as in the raw files. "Unverified" means not confirmed in research on 2026-12-12; it does **not** mean absent. "n/f" (not found) means the raw files do not mention the capability at all. All cells derive from sources read on 2026-12-12 (verified 2026-12-12) unless marked Unverified. Requirement IDs (`REQ-*`) are defined in [Appendix A](#appendix-a-requirement-ids).

---

## 1. Merged feature matrix

Columns are the ones used in both raw "Feature rows" tables. Where the two raw files disagreed for the same product (magicplan, Twindo), the deeper primary-sourced row from `direct-competitors.md` is used; see the notes. The "CAD export formats" column lists formats where the raw sections give them (the additional-competitors table had Yes/No only).

| Competitor | Scanning | Live AR measure | Quick measure | Post-scan measure | Floor plan editor | 3D model | CAD export formats | BIM/IFC | Estimating | Takeoffs | Photo docs | Tasks/checklists | Reports | Collaboration | Integrations count | Public API | Human-assisted CAD | Web app | Offline |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| magicplan | Yes | Partial | Unverified | Partial | Yes | Yes | DXF (no dimensions), IFC, OBJ, USDZ, SVG, PDF, JPG/PNG, ESX; FML via Cotality export | Yes | Yes | Partial | Yes | Yes | Yes | Yes | 36 listed (+Zapier, MCP) | Yes | No | Yes | Unverified |
| Twindo (formerly Canvas) | Yes | Unverified | Unverified | Yes | No | Yes | Service-delivered: RVT, PLN/PLA, SKP, PLAN, VWX, KIT, DWG (2D/3D), IFC, DAE, PDF, XLSX report | Yes | No | Partial | Partial | Unverified | Yes | Yes | 7 CAD targets; 0 other named | Unverified | Yes | Yes | Unverified |
| Roomio | Yes | No | Unverified | Unverified | Partial | Partial | None (PNG, JPG, SVG, PDF only) | No | No | No | No | No | Partial | Partial | 0 named (API + webhooks) | Yes | Partial | Yes | Yes |
| Biltum | Yes | Unverified | Unverified | Yes | Yes | Partial | DXF (+XML, PDF, SVG, USDZ) | No | Yes | Partial | Partial | Unverified | Unverified | Partial | 7 (JobTread, Claude, ChatGPT, Plaud, Granola, Otter, Pocket) | Unverified | No | Partial | Unverified |
| SimplyWise | Yes | Unverified | Unverified | Unverified | No | Unverified | None (PDF estimates) | No | Yes | Partial | Partial | Partial | Partial | Partial | 0 named | Unverified | No | Partial | Unverified |
| CompanyCam | Partial | Unverified | Yes | Yes | No | No | None | No | Partial | No | Yes | Yes | Yes | Yes | 94 (+Zapier, Chrome extension) | Yes | No | Yes | Yes |
| Matterport | Yes | Unverified | Unverified | Yes | Partial | Yes | Paid add-ons: DWG, RVT (LOD 200), MatterPak (OBJ, XYZ), E57; Xactimate-compatible sketch | Partial | Partial | No | Partial | Unverified | Yes | Yes | Unverified | Yes | Yes | Yes | Unverified |
| Polycam | Yes | Unverified | Unverified | Yes | Partial | Yes | DXF, OBJ, FBX, DAE, USDZ, STL, PLY, LAS, PTS, XYZ, glTF, PDF/PNG/SVG/CSV; ESX per App Store | Unverified | No | No | Partial | No | Partial | Yes | Unverified | Partial | Unverified | Yes | Unverified |
| CubiCasa | Yes | No | No | Partial | Partial | Partial | DWG, DAE, OBJ, FBX (PLUS only); PNG/JPG/SVG | Unverified | No | No | Partial | No | Yes | Partial | Unverified | Yes | Unverified | Yes | Unverified |
| RoomScan Pro | Yes | Unverified | Unverified | Yes | Yes | Partial | DXF, IFC, FML, ESX, OBJ, PLY, XYZ, PDF, PNG, Sweet Home 3D, RapidSketch, Metropix | Yes | No | No | Unverified | No | Partial | Unverified | Unverified | Unverified | No | Unverified | Unverified |
| SiteScape (FARO/AMETEK) | Yes | No | Unverified | Unverified | No | Yes | Point cloud only: E57, PLY (RCP reported) | Partial | No | No | No | No | No | Partial | Unverified | No | No | Partial | Unverified |
| RENDR | Yes | Unverified | Unverified | Yes | Yes | Unverified | Scaled PDF + CAD exports (formats not itemized); routes to Cabinet Vision, Chief, 2020 Design Flex, ProKitchen | Unverified | No | No | Yes | Unverified | Partial | Yes | Unverified | Partial | Unverified | Yes | Yes |
| HOVER | Yes | No | No | Yes | Unverified | Yes | PDF, ESX (Starter); "full export formats" on Pro unspecified | No | Yes | Partial | Yes | Unverified | Yes | Yes | 42 listed | Yes | Unverified | Yes | Unverified |
| OpenSpace | Yes | No | Unverified | Yes | No | Yes | None | Partial | No | No | Yes | Yes | Unverified | Yes | 10 listed | Partial | No | Yes | Unverified |
| Cupix | Yes | Partial | Unverified | Yes | No | Yes | Unverified | Partial | No | No | Yes | Unverified | Yes | Yes | Unverified | No (MCP only) | No | Yes | Unverified |
| ArcSite | Partial | Unverified | Yes | Partial | Yes | No | DXF, DWG, PDF, PNG | No | Yes | Yes | Yes | Partial | Yes | Yes | 19 listed | Yes | No | Unverified | Unverified |
| Fieldwire (Hilti) | No | No | No | No | No | No | None | Partial (viewer) | No | No | Yes | Yes | Yes | Yes | Unverified | Partial | No | Yes | Unverified |
| Houzz Pro | Partial | Unverified | Unverified | Unverified | Yes | Yes | Unverified | Unverified | Yes | Partial | Unverified | Unverified | Unverified | Yes | Unverified | Unverified | No | Yes | Unverified |
| Procore | No | No | No | No | No | Partial (viewer) | None | Partial | Yes | Yes | Yes | Yes | Yes | Yes | 500+ (vendor claim) | Yes | No | Yes | Partial |
| Autodesk Forma (ex-ACC) | No | No | No | No | No | Partial | Unverified | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Unverified | Yes | No | Yes | Unverified |
| DocuSketch | Yes | No | No | Unverified | No | Partial | Partial: ESX, FML sketches | No | Partial | No | Yes | Unverified | Unverified | Unverified | Partial | Unverified | Yes | Unverified | Unverified |
| iGUIDE (Planitar) | Yes | No | No | Yes | No | Partial | DWG floor plan (+point cloud in DXF), elevations/RCP, 3D model, ESX | Unverified | No | No | Partial | No | Partial | Partial | Unverified | Unverified | Yes | Yes | Partial |
| Bluebeam | No | No | Partial | No | No | Partial | Unverified | Unverified | Partial | Yes | Partial | Partial | Yes | Yes | Unverified | Unverified | No | Yes | Unverified |
| Chief Architect As-Built (supplementary row) | Yes | Unverified | Unverified | Unverified | No (edit in Premier) | Unverified | Native transfer into Chief Premier X18+ via Chief Cloud only | Unverified | No | Unverified | Unverified | Unverified | Unverified | Unverified | 1 (Chief Premier) | No (no third-party access documented) | No | Unverified | Unverified |

**Notes on reconciled and selected cells**

- **magicplan:** the additional-competitors row (CAD export Unverified, BIM Unverified, 3D Partial, Web Unverified) is superseded by the direct-competitors row, which read magicplan's export-format and IFC help pages. Live AR is Partial (no standalone AR ruler confirmed); post-scan is Partial (dimensions edited on the sketch); takeoffs are Partial (quantities from the sketch).
- **Twindo:** the additional-competitors row marked Scanning, Post-scan, Collaboration and Web "Unverified". Two raw files (direct-competitors and twindo-cad-compatibility) verified the LiDAR capture app and the web viewer with measuring and annotation, so those are Yes. Native files are produced by a human-in-the-loop service, not exported by the app. Public API: "SDK + API" claimed, no public docs.
- **HOVER:** integration count 42 comes from [_raw/integrations-vertical.md](./_raw/integrations-vertical.md#221-hover-competitor-and-possible-partner) (verified 2026-12-12). `business-model.md` lists more Pro export formats; the raw competitor file does not confirm them, so the cell keeps the raw wording.
- **Cupix:** no REST API documented; Cupix MCP is its agent interface.
- **Chief Architect As-Built:** derived from [_raw/twindo-cad-compatibility.md §4.2](./_raw/twindo-cad-compatibility.md#42-chief-architect-premier-and-interiors); most cells are Unverified because that file focused on the import pipeline. App is free.
- **Roomio:** human drafting produces marketing plans, not CAD (Partial). **CompanyCam:** scanning is Partial (LiDAR depth photos only). **Procore / Fieldwire:** 3D and BIM are viewers only.

---

## 2. Capability matrix (grouped by Archisign's required capabilities)

### 2.1 Scanning modes and measurement types

| Competitor | LiDAR scan | Non-LiDAR capture | Photogrammetry / splats | 360 camera | Exterior capture | Import point cloud / plans | Invite-to-capture | Live AR | Quick (photo) measure | Post-scan measure | Laser meters | Published accuracy claim (vendor) | Independent validation |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| magicplan | Yes | Yes (AR camera) | n/f | Yes (Insta360, Ricoh) | n/f | n/f | n/f | Partial | Unverified | Partial | Yes (Leica, Bosch, DeWalt, Stanley, Stabila, MILESEEY) | None numeric | 2020 test: ~50 mm simple, ~170 mm complex rooms (old, single trial) |
| Twindo | Yes | No (view/order only) | n/f | n/f | Yes (single and most two-story) | Yes (E57, RCP/RCS, LAS/LAZ, PTS/PTX; DWG/DXF/PDF plans; beta) | Yes | Unverified | Unverified | Yes (web viewer) | n/f (field-measurement override: Yes) | "Up to 99%"; "typically within 1–2%" | None |
| Roomio | Yes | Yes (lower precision; Android) | n/f | n/f | Yes (one scan in and out) | n/f | n/f | No | Unverified | Unverified | n/f | "Within 1 to 2cm" on LiDAR Pro | None |
| Biltum | Yes (RoomPlan) | No | n/f | n/f | n/f | n/f | n/f | Unverified | Unverified | Yes (web Measure) | n/f | Candid guide: ~½–1 in walls; ceilings can be 1–2 ft+ off | None |
| SimplyWise | Yes | No (photos not measured) | n/f | n/f | n/f | Plans as estimate input | n/f | Unverified | Unverified | Unverified | n/f | None | None |
| CompanyCam | Partial (LiDAR depth photos) | n/f | n/f | n/f | n/f | n/f | n/f | Unverified | Yes | Yes | n/f | "Accurate enough for job planning" | None |
| Matterport | Yes (Pro3/Pro2, iPhone) | Yes (smartphone) | n/f | Yes | Partial (tours) | Enterprise only | n/f | Unverified | Unverified | Yes | n/f | Pro3 ±20 mm at 10 m; smartphone LiDAR ±100–200 mm (vendor's own figure) | No |
| Polycam | Yes | Yes | Yes | Yes | Yes (drone) | n/f | n/f | Unverified | Unverified | Yes (advanced on Business) | n/f | ±½ in interiors; "up to 98%" | No |
| CubiCasa | Yes | Yes (video scan, any phone) | n/f | n/f | n/f | n/f | Yes (GoToScan) | No | No | Partial | n/f | 95–97% (internal 2021) | Partial (GSE review, vendor-sourced) |
| RoomScan Pro | Yes | Yes (Classic tap-walls) | n/f | n/f | n/f | n/f | n/f | Unverified | Unverified | Yes | n/f | None (third-party ~1 in) | No |
| SiteScape | Yes (point cloud) | n/f | n/f | n/f | n/f | n/f | n/f | No | Unverified | Unverified | n/f | "Accurate to the inch" | No |
| RENDR | Yes | n/f | n/f | n/f | n/f | n/f | Yes (remote homeowner scan) | Unverified | Unverified | Yes | n/f | None (anecdote: ½ in) | No |
| HOVER | Yes (interior) | Yes ("Universal") | Yes (exterior photos) | n/f | Yes | n/f | Yes | No | No | Yes | n/f | Carrier study "within 2-5%" | No (no public method) |
| OpenSpace | Yes | Yes (phone photos) | n/f | Yes | Yes (drone) | Yes (laser scans) | n/f | No | Unverified | Yes | n/f | "Two-inch accuracy" | No |
| Cupix | n/f | Yes (360 video) | n/f | Yes | Yes (drone) | Yes (laser scans) | n/f | Partial (AR overlay) | Unverified | Yes | n/f | None | n/a |
| ArcSite | Partial (AR Room Scanner) | n/f | n/f | n/f | Partial (satellite map) | n/f | n/f | Unverified | Yes | Partial | Yes (Bosch, Leica, Moasure) | None | n/a |
| Fieldwire | No | No | No | Yes (360 photos, Business) | No | Plans (sheets) | No | No | No | No | n/f | n/a | n/a |
| Houzz Pro | Partial ("Mobile Room Scan"; LiDAR Unverified) | Unverified | n/f | n/f | n/f | n/f | n/f | Unverified | Unverified | Unverified | n/f | None | n/a |
| Procore | No | No | No | Yes (360 room views) | No | Drawings | No | No | No | No | n/f | n/a | n/a |
| Autodesk Forma | No | No | No | n/f | No | Yes (ReCap Pro point clouds) | No | No | No | No | n/f | n/a | n/a |
| DocuSketch | n/f | Yes (360 capture) | n/f | Yes | n/f | n/f | n/f | No | No | Unverified | n/f | "99% accuracy" | No |
| iGUIDE | Yes (PLANIX camera) | n/f | n/f | Yes | n/f | n/f | n/f | No | No | Yes | n/f | None | n/a |
| Bluebeam | No | No | No | No | No | PDF drawings | No | No | Partial (PDF) | No | n/f | n/a | n/a |
| Chief As-Built | Yes | Unverified | n/f | n/f | n/f | n/f | n/f | Unverified | Unverified | Unverified | n/f | None found | n/a |

### 2.2 Floor plan editor and CAD/BIM formats, including native-app support

| Competitor | Geometry editor | Wall thickness / semantic walls | 3D model | IFC | DWG | DXF | RVT | SKP | Chief PLAN | Archicad PLN | Vectorworks VWX | 2020 KIT | ESX / FML | Point cloud export |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| magicplan | Yes (awkward dimension edits) | Partial (thickness not editable, 2022 review) | Yes (objects 2D-only per 2022 review) | Yes | No | Yes (no dimensions) | No | No | No | No | No | No (Cyncly imports from magicplan cloud instead) | Yes / Yes | n/f |
| Twindo | No (markup only) | Yes (human-built, LOD 200) | Yes | Yes | Yes | n/f | Yes (2026) | Yes (2023) | Yes (X17) | Yes (28) | Yes (24) | Yes (Live v13 → Flex v14) | n/f | n/f (accepts as input) |
| Roomio | Partial (text only) | No | Partial (render) | No | No | No | No | No | No | No | No | No | No | No |
| Biltum | Yes (with version history) | Partial (RoomPlan) | Partial | No | No | Yes (CAD-to-Walls layers) | No | No | Via DXF | No | No | Via DXF | No | n/f |
| SimplyWise | No | n/f | Unverified | No | No | No | No | No | No | No | No | No | No | No |
| CompanyCam | No | No | No | No | No | No | No | No | No | No | No | No | No | No |
| Matterport | Partial (wall/opening edits update measurements) | Partial | Yes | Partial (IFC not confirmed) | Yes (add-on) | n/f | Yes (add-on, LOD 200) | n/f | No | No | No | No | Xactimate sketch | Yes (E57, XYZ) |
| Polycam | Partial (extent Unverified) | Unverified | Yes | Unverified | No | Yes | Unverified | No | No | No | No | No | ESX (App Store) | Yes (LAS, PTS, XYZ, PLY) |
| CubiCasa | Partial (Quick Edit API) | Unverified | Partial | Unverified | Yes (PLUS) | n/f | No | No | No | No | No | No | No | No |
| RoomScan Pro | Yes | Unverified | Partial | Yes | No | Yes | No | No | No | No | No | No | Yes / Yes | Yes (PLY, XYZ) |
| SiteScape | No | No | Yes (point cloud) | Partial | No | No | No | No | No | No | No | No | No | Yes (E57, PLY) |
| RENDR | Yes (single version) | Unverified | Unverified | Unverified | Unverified | Unverified | No | No | Via export | No | No | Via export (Design Flex) | No | n/f |
| HOVER | Unverified | n/f | Yes | No | Unverified | Unverified | No | Unverified | No | No | No | No | ESX | n/f |
| ArcSite | Yes (mobile CAD) | Partial | No | No | Yes | Yes | No | No | No | No | No | No | No | No |
| DocuSketch | No | n/f | Partial | No | No | No | No | No | No | No | No | No | Yes / Yes | n/f |
| iGUIDE | No | n/f | Partial | Unverified | Yes | Yes (point cloud) | No | No | No | No | No | No | ESX | Partial |
| OpenSpace, Cupix, Fieldwire, Procore, Autodesk Forma, Bluebeam, Houzz Pro | No authoring of scan-derived plans (Houzz has a 3D floor planner) | — | Viewers / BIM coordination | Forma: native Revit/IFC ecosystem | — | — | — | — | — | — | — | — | — | Forma: ReCap |
| Chief As-Built | No | Yes (into Chief) | Unverified | No | No | No | No | No | Yes (native, first-party) | No | No | No | No | No |

**Which target apps each competitor reaches, and Archisign's path**

| Target app | Competitors delivering a native file | Competitors delivering import-ready neutral files | Archisign path (from CAD research) | Classification (raw/companion file) | Requirement |
|---|---|---|---|---|---|
| Revit | Twindo (RVT 2026, human); Matterport (RVT LOD 200 add-on) | Twindo IFC/3D DWG; magicplan IFC; RoomScan IFC | IFC4 now; native RVT later via APS Design Automation or ODA BimRv | IFC: Verified and feasible (Revit fidelity = reference model). RVT: Requires commercial licensing | REQ-CAD-01, REQ-CAD-04 |
| Archicad | Twindo (PLN/PLA, human) | Twindo IFC; magicplan IFC | IFC primary; Add-On later | IFC: Verified and feasible. Native: Experimental (Add-On) / Not currently feasible (file writer) | REQ-CAD-01, REQ-CAD-09 |
| AutoCAD / LT | Twindo (2D DWG 2013 + 3D DWG); Matterport DWG; CubiCasa DWG; iGUIDE DWG; ArcSite DWG | magicplan DXF (no dims), Polycam DXF, RoomScan DXF, Biltum DXF, ArcSite DXF | Dimensioned DXF now; DWG via ODA Sustaining later | DXF: Verified and feasible. DWG: Requires commercial licensing | REQ-CAD-02, REQ-CAD-03 |
| SketchUp | Twindo (SKP 2023, human) | Twindo DAE/DWG; Polycam DAE/OBJ | IFC (SketchUp 2026 importer), DAE/OBJ/DXF; SKP via SDK | SKP: Requires partner approval | REQ-CAD-05, REQ-CAD-06 |
| Chief Architect Premier | Twindo (PLAN X17, human); Chief As-Built (first-party) | Biltum DXF (CAD-to-Walls); RENDR export | DXF with CAD-to-Walls layers + OBJ/DAE/SKP 3D symbols | Requires commercial licensing (to validate). Native PLAN: Not currently feasible | REQ-CAD-09 |
| Home Designer | Twindo (indirect: "Optimize for Home Designer") | — | 2D DXF underlay + 3D symbols | Requires commercial licensing | REQ-CAD-09 |
| Vectorworks | Twindo (VWX 24, human) | IFC/DWG from several apps | IFC + DWG | Experimental until a licensed round-trip | REQ-CAD-01, REQ-CAD-09 |
| 2020 Design Live / Flex | Twindo (KIT, human) | magicplan (cloud import inside Design Flex); Biltum DXF; RENDR export | 2020-tuned DWG/DXF (R2013, inches); partner cloud import or KIT SDK; optional human KIT tier | DWG: Requires commercial licensing. Cloud import / KIT: Requires partner approval. Human KIT: Requires professional human assistance | REQ-CAD-10, REQ-CAD-11, REQ-CAD-15 |
| Cabinet Vision, ProKitchen, CabBuilder | — | RENDR (Cabinet Vision, ProKitchen); Biltum DXF (ProKitchen, CabBuilder) | Not researched in the CAD documents | n/a (not researched) | REQ-CAD-09 |
| Xactimate | — (ESX files are the native exchange) | magicplan, RoomScan, Polycam, HOVER, DocuSketch, iGUIDE, Matterport (ESX) | ESX via Verisk PRS partnership | Requires commercial licensing | REQ-CAD-12, REQ-INT-11 |
| Cotality Claims (Symbility) | — | magicplan, RoomScan, DocuSketch (FML) | FML export (spec access not researched); partner API gated | Requires partner approval | REQ-CAD-12, REQ-INT-11 |
| Point-cloud tools (ReCap, CloudCompare) | — | SiteScape, Polycam, Matterport, iGUIDE | E57, LAS/LAZ, PLY, XYZ | Verified and feasible | REQ-CAD-07 |

### 2.3 Workflow: estimating, site documentation, integrations, API/MCP, services, web, offline

| Competitor | Estimating / takeoffs | Site documentation | Photos pinned to plan/3D | Integrations | Public API | MCP / agents | Human services | Web app | Offline |
|---|---|---|---|---|---|---|---|---|---|
| magicplan | Yes: price lists, versions, markups, e-sign; quantities from sketch | Yes: photos, 360, forms, moisture | Partial (linked to rooms and items) | 36 + Zapier | Yes (Report/PRO) | Yes (MCP, 7 skills) | No | Yes (Cloud) | Unverified |
| Twindo | No; measurement-report quantity schedules | Partial (uploads, markup) | No | 7 CAD targets | Unverified (no docs) | "LLM JSON API" is a company profile, not an API | Yes (core model) | Yes (viewer) | Unverified |
| Roomio | No | No | No | 0 named | Yes (+webhooks) | No | Yes (drafting, amendments) | Yes (portal) | Yes (scan offline) |
| Biltum | Yes: JobTread budgets from scan + conversation | Partial (photos/video in Job Scan) | No | JobTread + LLMs + note takers | Unverified | Customer's own Claude/ChatGPT | Setup and training only | Partial (view-only) | Unverified |
| SimplyWise | Yes: AI line items; no change orders | Partial (project folders) | No | 0 named | Unverified | AI estimates, renders | No | Partial (estimates only) | Unverified |
| CompanyCam | Partial: proposals, price book, invoicing | Yes (category leader) | No (flat feed) | 94 + Zapier + Chrome | Yes (OAuth, OpenAPI, webhooks) | Yes (MCP server) | No (enterprise onboarding only) | Yes | Yes |
| Matterport | Partial (Cotality Claims sketch) | Partial (auto galleries, tags) | Yes (tags in 3D tour) | Forma, Procore, Revit plug-in, Cotality | Yes (SDK; OAuth for Enterprise/partners) | n/f | Yes (plans, BIM, capture techs) | Yes | Unverified |
| Polycam | No | Partial (360 tours) | n/f | Unverified | Partial (Enterprise, beta) | AI captures/reports | Unverified | Yes | Unverified |
| CubiCasa | No | Partial (Snapshots, tour) | n/f | Aryeo, MLS partners | Yes (partner APIs, SDKs) | n/f | Unverified (human share not stated) | Yes | Unverified |
| RoomScan Pro | No (exports to estimators) | Unverified | n/f | Export targets only | Unverified | n/f | No | Unverified | Unverified |
| SiteScape | No | No | No | Via Sphere XG | No | n/f | No | Partial (Sphere XG) | Unverified |
| RENDR | No | Yes (photos, notes, markups) | Unverified | 6 (Cabinet Vision, Chief, 2020, ProKitchen, Buildxact, JobTread) | Partial (by sales) | n/f | Unverified ("Flex" add-on) | Yes | Yes |
| HOVER | Yes: estimates, proposals, ordering | Yes (photo markups, inspections) | Unverified | 42 | Yes (all plans) | Hover MCP (per vertical raw) | Unverified | Yes | Unverified |
| OpenSpace | No | Yes (360, issues, RFIs) | Yes | 10 (Procore, Autodesk…) | Partial (Enterprise) | "OpenSpace Agents" (details Unverified) | Yes ("Walk & Pilot") | Yes | Unverified |
| Cupix | No (progress tracking) | Yes | Yes | Autodesk, Procore, Revizto, P6, MS Project | No | Yes (Cupix MCP) | No | Yes | Unverified |
| ArcSite | Yes: takeoff, estimates, change orders, payments | Yes | Partial (on drawings) | 19 | Yes (Estimates tier) | n/f | No | Unverified | Unverified |
| Fieldwire | Partial (change orders, budget on Business Plus) | Yes | Yes (on sheets) | Unverified | Partial ($5K+ contracts) | Submittal extractor (AI-assisted per name; Unverified) | No | Yes | Unverified |
| Houzz Pro | Yes (estimates; takeoffs on Teams+) | Unverified | Unverified | QuickBooks, Zapier (inbound only) | No (Unverified) | n/f | No | Yes | Unverified |
| Procore | Yes (Takeoff with AI symbols, estimating) | Yes | Yes (photos on drawings) | 500+ | Yes (OAuth, sandbox) | Helix agents; agentic APIs (consumption) | No | Yes | Partial |
| Autodesk Forma | Yes (Takeoff, Estimate) | Yes | Yes | Unverified | Yes (APS) | n/f | No | Yes | Unverified |
| DocuSketch | Partial (estimating service) | Yes (360) | Partial | Partial | Unverified | n/f | Yes (sketches, estimates) | Unverified | Unverified |
| iGUIDE | No | Partial | Partial (tour) | Unverified | Unverified | n/f | Yes (processing) | Yes | Partial |
| Bluebeam | Yes (2D takeoff, Quantity Link) | Partial | Partial | Unverified | Unverified | Yes ("AI integration via MCP", Max) | No | Yes | Unverified |

---

## 3. Traceability seed: competitor feature → Archisign requirement → target

"Parity" means match the best competitor's capability. "Beat" means a measurable improvement over the best competitor. Targets are proposals for founder review, not commitments, and every accuracy or compatibility claim is subject to the validation rules in `AGENTS.md`.

| # | Competitor feature (evidence) | Requirement | Target |
|---|---|---|---|
| 1 | magicplan, RoomScan, Biltum, Polycam: LiDAR room scan to plan | REQ-SCAN-01 | Parity: semantic rooms, walls, openings, objects from RoomPlan |
| 2 | RoomScan crashes and distorted joins in multi-room scans | REQ-SCAN-02 | Beat: multi-room capture with zero data loss in test suite; join residuals reported |
| 3 | Biltum: RoomPlan flattens geometry, one height per wall | REQ-SCAN-03, REQ-PLAN-03 | Beat: per-wall heights, sloped ceilings and soffits from retained mesh |
| 4 | Roomio, CubiCasa, HOVER "Universal", magicplan AR: non-LiDAR capture | REQ-SCAN-04 | Parity, with explicit lower-accuracy labeling |
| 5 | Polycam scans lost mid-capture; Matterport library deleted | REQ-SCAN-06, REQ-SEC-05 | Beat: crash-safe autosave; finished evidence never rewritten |
| 6 | Twindo Invite to Capture, HOVER invite, RENDR remote homeowner scan, CubiCasa GoToScan | REQ-SCAN-07 | Parity: secure link, no account needed |
| 7 | Twindo accepts E57/RCP/LAS/PTS and DWG/PDF plans | REQ-SCAN-08 | Parity (later phase) |
| 8 | magicplan Partial live AR; no standalone AR ruler confirmed anywhere | REQ-MEAS-01 | Beat: live AR measure with snapping and uncertainty shown |
| 9 | CompanyCam LiDAR Mode: depth photo, measure later (Scale plan only) | REQ-MEAS-02 | Parity, included in base tier |
| 10 | Matterport Showcase, Biltum web Measure, Twindo viewer: post-scan measure | REQ-MEAS-03 | Parity on iOS and web with identical values (golden vectors) |
| 11 | Roomio and CubiCasa: ANSI Z765 / RICS area standards (vendor claims) | REQ-MEAS-04 | Parity, claimed only after validation |
| 12 | No competitor exposes per-value source or uncertainty | REQ-MEAS-06 | Beat: every value carries source, device, time, U95 band |
| 13 | magicplan (6 brands), ArcSite (Bosch, Leica, Moasure): Bluetooth laser meters | REQ-MEAS-07 | Parity: Leica and Bosch first (partner approval needed) |
| 14 | Twindo: user field measurements override scan data | REQ-MEAS-08 | Beat: override propagates to plan, exports and estimate with provenance |
| 15 | No independent accuracy validation anywhere (G1) | REQ-MEAS-09, REQ-BIZ-09 | Beat: published method and third-party benchmark per device class |
| 16 | Twindo "Draft", RENDR, magicplan sketch: semantic model | REQ-PLAN-01 | Parity: versioned canonical model (ASG) feeding every export |
| 17 | magicplan objects 2D-only; Twindo includes cabinets, counters, outlets, vents | REQ-PLAN-02 | Beat magicplan: 3D objects; approach Twindo's object list without human labor |
| 18 | magicplan wall thickness not editable; awkward dimension edits; Roomio text-only editor | REQ-PLAN-03, REQ-PLAN-04 | Beat: dimension-driven geometry edits, editable thickness |
| 19 | RENDR Flex Core overwrites the original; Biltum has version history | REQ-PLAN-05 | Beat RENDR, parity Biltum: non-destructive history |
| 20 | Roomio branded 2D/3D templates; Matterport schematic plans | REQ-PLAN-06 | Parity, instant (vs 12–24 h human drafting) |
| 21 | Twindo elevations and ceiling details; iGUIDE elevations/RCP add-on | REQ-PLAN-07 | Parity, included |
| 22 | magicplan IFC; RoomScan IFC; Twindo IFC alongside native files | REQ-CAD-01 | Parity format; beat on semantics (Qto quantities, IfcSpace) |
| 23 | magicplan DXF without dimensions; Biltum DXF; ArcSite DXF | REQ-CAD-02 | Beat: true DIMENSION entities, standard layers, door/window blocks |
| 24 | Twindo, Matterport, CubiCasa, iGUIDE, ArcSite: DWG | REQ-CAD-03 | Parity (Phase 2, ODA Sustaining) |
| 25 | Twindo RVT (human); Matterport RVT LOD 200 add-on | REQ-CAD-04 | Parity on LOD 200 via APS/BimRv; beat on turnaround |
| 26 | Twindo SKP 2023 (human) | REQ-CAD-05 | Parity if SketchUp SDK approved; interim IFC/DAE |
| 27 | Polycam mesh breadth (OBJ, FBX, DAE, USDZ, STL, PLY, glTF) | REQ-CAD-06 | Parity on OBJ, glTF/GLB, STL, PLY, USDZ |
| 28 | SiteScape E57/PLY; Polycam LAS/PTS/XYZ; Matterport E57 add-on | REQ-CAD-07 | Parity, included (vs paid add-on) |
| 29 | Everyone exports PDF; Bluebeam scaled PDF as takeoff input | REQ-CAD-08 | Beat: vector PDF to true scale |
| 30 | Biltum DXF "CAD-to-Walls" layers for Chief; Twindo "Optimize for Home Designer" | REQ-CAD-09 | Parity: per-app export profiles validated in licensed seats |
| 31 | Twindo 2020 KIT + 3D DWG at premium tier; magicplan Design Flex cloud import | REQ-CAD-10, REQ-CAD-11 | Parity via DWG now; partner route later; never a renamed `.kit` |
| 32 | magicplan, RoomScan, HOVER, DocuSketch, iGUIDE: ESX; magicplan/RoomScan/DocuSketch: FML | REQ-CAD-12 | Parity only after Verisk/Cotality agreements (founder decision) |
| 33 | No competitor states per-app fidelity in-product | REQ-CAD-13 | Beat: fidelity label per target app and version |
| 34 | Twindo days × number of formats; rush not guaranteed | REQ-CAD-14 | Beat: all open formats in minutes, no per-format fee |
| 35 | Twindo $0.14–$0.55/sq ft human Scan-to-CAD; Matterport BIM add-on | REQ-CAD-15, REQ-BIZ-05 | Beat on price and SLA, no per-format multiplier |
| 36 | Twindo measurement report quantity schedules; magicplan quantities from sketch | REQ-EST-01 | Beat: takeoff traced to geometry IDs |
| 37 | magicplan custom price lists; ArcSite price book; SimplyWise national DB + Home Depot | REQ-EST-02 | Parity: own price book + CSV; no unsourced prices |
| 38 | SimplyWise lacks tax jurisdiction and O&P for subcontracted work | REQ-EST-03 | Beat SimplyWise; parity magicplan (markups, discounts, taxes) |
| 39 | magicplan versions + e-sign; ArcSite change orders, payments, financing; SimplyWise has no change orders | REQ-EST-04 | Parity with ArcSite |
| 40 | Biltum AI budgets from conversations (BYO LLM); SimplyWise AI line items | REQ-EST-05, REQ-BIZ-08 | Beat: AI drafts included, quantities only from measured geometry |
| 41 | magicplan: editing a sketch dimension updates scope quantities | REQ-EST-06 | Parity, with traceable line-to-geometry links |
| 42 | Twindo PDF/XLSX measurement report | REQ-EST-07 | Parity, instant |
| 43 | CompanyCam stamped photos, tags, AI captions, voice | REQ-DOC-01 | Parity on core capture |
| 44 | OpenSpace/Cupix pin photos to plans (ACV priced); CompanyCam flat feed | REQ-DOC-02 | Beat for SMB: pinned photos in base tier |
| 45 | CompanyCam annotations; CompanyCam LiDAR line measures on photos | REQ-DOC-03 | Parity plus measurement overlays with provenance |
| 46 | CompanyCam checklists; Fieldwire tasks/punch; OpenSpace issues/RFIs | REQ-DOC-04 | Parity, pinned to plan |
| 47 | magicplan reports (plan + photos + moisture + scope); CompanyCam reports | REQ-DOC-05 | Parity |
| 48 | magicplan, Matterport, DocuSketch, OpenSpace: 360 | REQ-DOC-06 | Parity (Insta360/Ricoh; physical-device testing) |
| 49 | CompanyCam guest/sub access and customer galleries | REQ-DOC-07 | Parity |
| 50 | magicplan moisture mapping, Tramex meters, equipment placement | REQ-DOC-08 | Parity (later; restoration is a founder segment decision) |
| 51 | Twindo targets multi-site retail, QSR, hospitality, fire safety via service only | REQ-DOC-09, REQ-WEB-06 | Beat: self-serve portfolio survey templates |
| 52 | Roomio/CubiCasa real-estate plans; ArcSite/HOVER trade workflows; RENDR K&B | REQ-DOC-10 | Parity per prioritized segment |
| 53 | magicplan REST API (Report/PRO); CompanyCam OAuth API; HOVER API on all plans | REQ-INT-01 | Parity with CompanyCam (OAuth, OpenAPI); beat on availability (all paid tiers) |
| 54 | CompanyCam webhooks; Roomio webhooks; magicplan single project-updated webhook | REQ-INT-02 | Beat magicplan: full event catalog, Standard Webhooks signing |
| 55 | magicplan MCP + 7 skills; CompanyCam MCP; Cupix MCP; Bluebeam MCP | REQ-INT-03 | Parity (read-first), spec 2026-07-28 |
| 56 | CompanyCam and magicplan reach the CRM long tail via Zapier | REQ-INT-04 | Parity |
| 57 | Integration reliability not visible in competitors (analyst inference) | REQ-INT-05 | Beat: per-connection health shown to tenants |
| 58 | magicplan: Drive, OneDrive, Dropbox, Box, Slack, Sheets | REQ-INT-06 | Parity |
| 59 | CompanyCam and magicplan: QuickBooks; ArcSite: payments, Wisetack | REQ-INT-07, REQ-EST-04 | Parity (QBO); beat magicplan (payments) |
| 60 | CompanyCam: Procore, JobTread; RENDR: JobTread, Buildxact; Matterport/OpenSpace: Forma | REQ-INT-08 | Parity on Procore, JobTread, Forma |
| 61 | CompanyCam: Jobber, Housecall Pro, JobNimbus, AccuLynx, ServiceTitan | REQ-INT-09 | Parity on P0/P1 set |
| 62 | magicplan integrates CompanyCam; CompanyCam lacks plans | REQ-INT-10 | Beat: push plans, measurements and 3D links into CompanyCam projects |
| 63 | magicplan ESX/FML; CompanyCam DASH, Xcelerate; PSA lists Encircle | REQ-INT-11 | Parity on Encircle first; ESX founder-gated |
| 64 | CubiCasa partner API and scanning SDKs; Roomio order API | REQ-INT-12 | Parity (later) |
| 65 | magicplan Cloud, CompanyCam web, Twindo web viewer | REQ-WEB-01, REQ-WEB-02 | Parity, with web measurement equal to iOS |
| 66 | Biltum web viewer is view-only; Roomio text-only editor | REQ-WEB-03 | Beat: web geometry editing |
| 67 | SimplyWise web limited to estimates | REQ-WEB-04 | Beat: estimates, reports and forms on web |
| 68 | magicplan user roles, assignees, activity feed | REQ-WEB-05, REQ-SEC-03 | Parity |
| 69 | Roomio portal for orders and amendments; Twindo order flow | REQ-WEB-07 | Parity for the human service tier |
| 70 | Polycam, CompanyCam, Matterport: SSO on Enterprise | REQ-SEC-02, REQ-BIZ-06 | Parity |
| 71 | ArcSite SOC 2 Type II, ISO 27001; Polycam SOC 2 as paid add-on; Verisk PRS requires SOC 2 Type II | REQ-SEC-04 | Parity (SOC 2 Type II) |
| 72 | CompanyCam background-location complaint; HOVER extensive tracking label | REQ-SEC-05 | Beat: minimal location use and minimal privacy label |
| 73 | Polycam regional storage add-on; Matterport Enterprise | REQ-SEC-01 | Parity (regional storage option) |
| 74 | magicplan 2-project sampler; Polycam glTF-only free tier; Fieldwire free tier (5 users) | REQ-BIZ-01 | Beat: useful free tier plus read-only forever (vs ArcSite lock-out) |
| 75 | magicplan prices not rendered; Houzz Pro prices hidden; Twindo transparent | REQ-BIZ-02 | Parity with Twindo's transparency |
| 76 | CompanyCam 3-seat minimum on Crew/Scale; SimplyWise $20–$30/mo anchor | REQ-BIZ-03 | Beat: no seat minimum |
| 77 | magicplan 10 projects/month minimum and 50% early-termination fee; HOVER pay-per-project | REQ-BIZ-04 | Beat: no minimum, no exit fee |
| 78 | Biltum makes customers buy their own LLM | REQ-BIZ-08 | Beat: AI included |

---

## Appendix A. Requirement IDs

Ninety requirements covering the master scope. One-line definitions; acceptance criteria belong in `docs/product/`. "Claims" in any requirement are subject to the validation rules in `AGENTS.md` (no accuracy, standards or CAD-compatibility claim without recorded evidence).

### Scanning (REQ-SCAN)

| ID | Definition |
|---|---|
| REQ-SCAN-01 | LiDAR room capture on iPhone/iPad Pro producing a semantic model of rooms, walls, openings and objects (RoomPlan baseline). |
| REQ-SCAN-02 | Multi-room and multi-level capture with robust room joining, alignment residuals and no data loss. |
| REQ-SCAN-03 | Retain raw evidence (posed images, depth, mesh, point cloud) with every scan to refine geometry beyond RoomPlan's simplifications. |
| REQ-SCAN-04 | Non-LiDAR capture mode (AR planes, corner taps, laser input) with explicit lower-accuracy labeling. |
| REQ-SCAN-05 | Real-time coverage and quality coaching with targeted re-scan prompts. |
| REQ-SCAN-06 | Offline capture with crash-safe autosave, recovery and deferred sync. |
| REQ-SCAN-07 | Invite-to-capture: secure link that lets a client, homeowner or partner scan without an account. |
| REQ-SCAN-08 | Import external captures (E57, LAS/LAZ, RCP point clouds; PDF/DWG plans) into a project. |

### Measurement (REQ-MEAS), P0

| ID | Definition |
|---|---|
| REQ-MEAS-01 | Live AR measurement (point-to-point, height, perpendicular, snapping) with uncertainty shown in the camera view. |
| REQ-MEAS-02 | Quick Measure: capture a depth-enabled photo now and measure it later on any device. |
| REQ-MEAS-03 | Post-scan measurement on the plan, 3D model and point cloud, with identical results on iOS and web. |
| REQ-MEAS-04 | Derived quantities (net wall, floor and ceiling areas, perimeters, volumes) and standards-aligned area calculations (ANSI Z765, RICS), claimed only after validation. |
| REQ-MEAS-05 | Units and precision: imperial fractional and decimal, metric; per project and per export; SI internally with lossless conversion. |
| REQ-MEAS-06 | Measurement provenance: every value records source (LiDAR, AR, laser, manual), device, user, time and an uncertainty band. |
| REQ-MEAS-07 | Bluetooth laser meter input (Leica DISTO and Bosch first) to set or verify dimensions. |
| REQ-MEAS-08 | Field-measurement override with constraint locking, propagated through plan, exports and estimates. |
| REQ-MEAS-09 | Published accuracy methodology and independent benchmark per device class against laser, total-station or TLS references. |

### Semantic model and floor plans (REQ-PLAN)

| ID | Definition |
|---|---|
| REQ-PLAN-01 | Canonical, versioned semantic building model (ASG) that is the single source for every view and export. |
| REQ-PLAN-02 | 3D object detection and editable library objects (cabinets, counters, appliances, fixtures, outlets, switches, vents), labelled `ai_suggested` until confirmed. |
| REQ-PLAN-03 | Wall thickness, per-wall and variable heights, sloped and vaulted ceilings, soffits and non-orthogonal walls. |
| REQ-PLAN-04 | 2D plan editor for geometry (walls, openings, angles) with dimension-driven edits, snapping, room labels, annotations and layers. |
| REQ-PLAN-05 | Non-destructive version history with undo/redo; edits are operations with provenance. |
| REQ-PLAN-06 | Branded marketing plan templates (2D/3D renders, area tables, disclaimers). |
| REQ-PLAN-07 | Elevations, reflected ceiling plans and sections, plus a 3D viewer with cutaway/dollhouse. |

### CAD/BIM export and Scan-to-CAD (REQ-CAD)

| ID | Definition |
|---|---|
| REQ-CAD-01 | IFC4 and IFC2x3 export with semantic mapping (walls, openings, spaces, slabs, coverings) and Qto quantities. |
| REQ-CAD-02 | DXF export (R2013/R2018) with standard layers, door/window blocks and true DIMENSION entities. |
| REQ-CAD-03 | DWG export through a licensed SDK (ODA Sustaining), when approved. |
| REQ-CAD-04 | Native RVT through APS Design Automation for Revit or ODA BimRv, when approved. |
| REQ-CAD-05 | SKP through the SketchUp SDK if Trimble approves; IFC/DAE/DXF for SketchUp meanwhile. |
| REQ-CAD-06 | Mesh and AR formats: OBJ, glTF/GLB, STL, PLY, USD/USDZ. |
| REQ-CAD-07 | Point-cloud exports: E57, LAS/LAZ, PLY, XYZ. |
| REQ-CAD-08 | Vector PDF and SVG plans at true scale. |
| REQ-CAD-09 | App-tuned export profiles (Chief Architect CAD-to-Walls DXF + 3D symbols, Home Designer underlay, Archicad/Vectorworks/SketchUp IFC presets). |
| REQ-CAD-10 | 2020 Design-ready DWG/DXF (R2013, inches, mapped layers) validated in Design Flex v14. |
| REQ-CAD-11 | Native 2020 Design route (cloud import or `.kit` SDK) only through a Cyncly partnership. |
| REQ-CAD-12 | Insurance sketch formats: Xactimate ESX (Verisk PRS) and Cotality FML, when agreements exist. |
| REQ-CAD-13 | Per-target fidelity disclosure, golden-file round-trip validation lab, and a ban on renamed-format files. |
| REQ-CAD-14 | Instant, self-serve generation of all open formats from one scan, with no per-format fee or turnaround. |
| REQ-CAD-15 | Optional human-assisted Scan-to-CAD service (native RVT/PLN/PLAN/VWX/SKP/KIT, QA, LOD target, SLA, amendments). |

### Estimating and takeoffs (REQ-EST)

| ID | Definition |
|---|---|
| REQ-EST-01 | Quantity takeoff from the model (floor, net wall, ceiling, perimeter/trim, opening and fixture counts) traced to geometry IDs. |
| REQ-EST-02 | Price book: own items, CSV import, assemblies, waste factors, regional or supplier prices; no unsourced prices. |
| REQ-EST-03 | Estimate builder: per-room line items, job templates, markups, overhead and profit, tax jurisdictions, discounts. |
| REQ-EST-04 | Estimate versions, change orders, customer view, e-signature and deposit/payment collection (Stripe Connect). |
| REQ-EST-05 | AI-drafted estimates from scan, photos and conversation notes using the company's history; AI proposes lines, quantities come only from the measurement core. |
| REQ-EST-06 | Live linkage: geometry edits update quantities, with a visible trace from each line to its measurements. |
| REQ-EST-07 | Quantity and measurement report deliverables (PDF, XLSX, CSV) and push to accounting or PM tools. |

### Site documentation and industry workflows (REQ-DOC)

| ID | Definition |
|---|---|
| REQ-DOC-01 | Photo, video and voice-note capture with GPS, time and direction stamps, tags and AI captions. |
| REQ-DOC-02 | Photos and notes pinned to plan locations and 3D poses. |
| REQ-DOC-03 | Photo markup with measurement overlays that keep provenance. |
| REQ-DOC-04 | Checklists, forms, tasks, issues and punch items pinned to the plan. |
| REQ-DOC-05 | Branded reports combining plan, photos, measurements, notes and forms. |
| REQ-DOC-06 | 360 photos and tours linked to the plan (Insta360, Ricoh). |
| REQ-DOC-07 | Share links, client galleries, and guest or subcontractor access. |
| REQ-DOC-08 | Restoration and insurance pack: moisture mapping (Tramex), affected areas, equipment placement, drying logs. |
| REQ-DOC-09 | Multi-site, facility and fire-safety pack: standardized survey templates for retail, QSR, hospitality and multifamily; device and egress annotation; asset inventory. |
| REQ-DOC-10 | Trade, kitchen-and-bath and real-estate packs (flooring, roofing, electrical, plumbing, HVAC, K&B, marketing plans). |

### Integrations, API and agents (REQ-INT)

| ID | Definition |
|---|---|
| REQ-INT-01 | Public REST API: OpenAPI 3.1, OAuth 2.0 + PKCE, personal access tokens, scopes, idempotency keys, RFC 9457 errors, sandbox. |
| REQ-INT-02 | Outbound webhooks following the Standard Webhooks specification. |
| REQ-INT-03 | Remote MCP server (spec 2026-07-28, OAuth 2.1 resource server) reusing API scopes. |
| REQ-INT-04 | Automation platforms: Zapier first, then Make and an n8n community node. |
| REQ-INT-05 | Integration adapter framework: provider interface, encrypted token vault, retries, idempotency, sync log and health monitoring. |
| REQ-INT-06 | File and notification destinations: Google Drive (`drive.file`), OneDrive/SharePoint, Dropbox, Box, Google Sheets, Slack, Teams. |
| REQ-INT-07 | Accounting and payments: QuickBooks Online, Xero, Stripe Connect. |
| REQ-INT-08 | Construction PM: Procore, JobTread, Autodesk Forma (APS), Fieldwire; Buildertrend through business development. |
| REQ-INT-09 | Field service and CRM: Jobber, Housecall Pro, JobNimbus, AccuLynx, ServiceTitan, ServiceM8; horizontal CRMs through Zapier. |
| REQ-INT-10 | CompanyCam integration: push plans, measurements and 3D links; pull projects and photos. |
| REQ-INT-11 | Insurance, restoration and exterior partners: Xactimate/XactAnalysis, Encircle, Cotality, EagleView, Hover. |
| REQ-INT-12 | White-label capture SDK and partner order API. |

### Web dashboard and admin (REQ-WEB)

| ID | Definition |
|---|---|
| REQ-WEB-01 | Web dashboard for projects, plans, files and search. |
| REQ-WEB-02 | Web 3D and plan viewer with measurement and markup, numerically identical to iOS. |
| REQ-WEB-03 | Web plan editor. |
| REQ-WEB-04 | Web editing of estimates, reports and forms. |
| REQ-WEB-05 | Admin console: users, roles, seats, billing, usage and integration health. |
| REQ-WEB-06 | Portfolio and multi-site views (map, compare sites, standardized templates). |
| REQ-WEB-07 | Order management for human services (status, amendments, delivery). |

### Security and privacy (REQ-SEC)

| ID | Definition |
|---|---|
| REQ-SEC-01 | Tenant isolation (row-level security), encryption in transit and at rest, envelope-encrypted integration tokens, regional storage option. |
| REQ-SEC-02 | Enterprise SSO (SAML/OIDC) and SCIM provisioning. |
| REQ-SEC-03 | Role-based permissions, guest and subcontractor controls, audit logs. |
| REQ-SEC-04 | SOC 2 Type II and third-party security assessments required by partners (Verisk, Intuit, Google, Microsoft, marketplaces). |
| REQ-SEC-05 | Privacy and data lifecycle: minimal location use, export, deletion, retention, and immutable evidence that is never lost through plan or ownership changes. |
| REQ-SEC-06 | Open-source licence guardrails: no GPL/AGPL in the iOS app; copyleft on servers only by decision-log entry. |

### Business model (REQ-BIZ)

| ID | Definition |
|---|---|
| REQ-BIZ-01 | Free tier with real capture, plan and basic exports, plus read-only access forever after a subscription lapses. |
| REQ-BIZ-02 | Transparent, published pricing. |
| REQ-BIZ-03 | Solo and seat plans without seat minimums, priced against the $20–$40/month anchors. |
| REQ-BIZ-04 | Usage or per-project option without monthly minimums or early-termination penalties. |
| REQ-BIZ-05 | Human-service pricing per sq ft below Twindo, with SLA and rush options and no per-format multiplier. |
| REQ-BIZ-06 | Enterprise plan: SSO, API, audit, multi-location, SLAs, data residency. |
| REQ-BIZ-07 | App Store in-app purchase compliance and web purchase routing. |
| REQ-BIZ-08 | AI included in plan pricing (no customer-supplied LLM subscription). |
| REQ-BIZ-09 | Claims policy: accuracy, standards and "native format" marketing only after recorded validation. |

**Count:** SCAN 8, MEAS 9, PLAN 7, CAD 15, EST 7, DOC 10, INT 12, WEB 7, SEC 6, BIZ 9 = **90 requirements**.
