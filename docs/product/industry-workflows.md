# Industry workflows: configurable templates and segment fit

Status: **Draft for M0 review** · Owner: product · Last updated: 2026-12-12
Inputs: `docs/research/scanning-technologies.md`, `hardware-compatibility.md`, `cad-format-feasibility.md`,
`2020-design-integration.md`, `legal-and-licensing.md`, `_raw/integrations-vertical.md`, `_raw/*-competitors.md`
(all verified 2026-12-12). UI behavior: `docs/design/design-system.md`. Measurement rules: `docs/architecture/measurement-engine.md`.

Classifications use exactly: `Verified and feasible` · `Requires commercial licensing` · `Requires partner approval` ·
`Requires physical-device testing` · `Requires professional human assistance` · `Experimental` · `Not currently feasible`.
"Verified and feasible" means the API, framework or open library was confirmed in research. It does **not** mean
Archisign has built or accuracy-validated it. Every accuracy-dependent need is also gated by physical-device validation.

## 1. Template model

A **workflow template** configures the same product for a segment. It never changes measurement math or evidence.
Templates are versioned. A project pins the template version it started with, and upgrading it is an explicit choice.
Organizations clone a base template and edit it, but they cannot remove locked disclaimers (§3).

```jsonc
{
  "id": "tpl.remodeler", "version": "1.0.0", "basedOn": "tpl.base-residential",
  "name": "Remodeler", "segment": "remodelers", "locale": "en-US",
  "enabledModes": ["smart_scan","quick_measure","measure_3d","floor_plans","material_takeoff",
                   "site_docs","estimates","cad_export"],          // "projects" is always on; order = section order
  "primaryCapture": "smart_scan",
  "units": { "length": "ft_in_frac", "precision": "1/8in", "area": "ft2", "volume": "ft3",
             "slope": "rise_run_12", "override": "user" },          // display only; storage stays SI
  "tolerance": { "targetU95": 0.013, "onExceed": "caution_badge" }, // drives the uncertainty badge state
  "autoMeasurements": ["room_lxw","net_floor_area","perimeter","ceiling_height_min_max","wall_lengths",
                       "wall_area_net","opening_sizes","sill_heights"],
  "terminology": { "space": "Room" },                                // e.g. "Unit", "Suite", "Guest room"
  "checklists": [ { "id": "existing-conditions", "items": [
      { "text": "Photo of electrical panel", "evidence": "photo", "required": true },
      { "text": "Ceiling height at lowest point", "evidence": "measurement", "required": true } ] } ],
  "requiredFields": [ { "entity": "project", "field": "client.name", "when": "before_share" },
                      { "entity": "space", "field": "floorFinish", "when": "before_takeoff" } ],
  "reportTemplates": ["existing-conditions-pdf","scope-photo-report"],
  "estimateAssemblies": [ { "id": "drywall-patch", "driver": "wall_area_net", "unit": "ft2",
                            "waste": 0.12, "priceSource": "org_price_list" } ],
  "exportPresets": [ { "format": "pdf_plan", "units": "imperial" },
                     { "format": "dxf", "layers": "aia_ncs", "units": "in" } ],
  "integrations": ["jobtread","companycam","quickbooks"],            // only ones that work end-to-end are listed
  "captureDefaults": { "highResPhotos": true, "promptLaserFor": ["ceiling_height"] },
  "lockedDisclaimers": ["measurement.estimate","estimate.not_quote"]
}
```

Rules: (1) a template may only list integrations and export presets that work end-to-end (AGENTS rule 4);
(2) auto-measurements are drawn from the engine's catalog, never ML values; (3) `requiredFields` block a share or
export, never block saving a scan; (4) prices come from the organization's own price list. Archisign ships no
price database.

## 2. Shared feasibility facts (apply to every segment)

| Capability | Classification | Source |
|---|---|---|
| Residential interior scan (single floor, about 9 × 9 m per room, about 186 m² per structure, ≥ 50 lux) | Verified and feasible | scanning-technologies §2–3 |
| Ceilings from ARKit mesh (RoomPlan has no ceiling type) | Verified and feasible | scanning §4 |
| Any numeric accuracy claim | Requires physical-device testing | scanning §5, measurement-engine §10 |
| Multi-floor, commercial open plan, high bays (> ~5 m LiDAR range) | Experimental | scanning §3 |
| Bluetooth laser meters (Leica, Bosch, STABILA, Hilti…) | Requires partner approval | hardware §5 |
| Ricoh THETA 360° capture / Insta360 | Verified and feasible / Requires partner approval | hardware §6 |
| PDF, SVG, DXF, IFC, OBJ, glTF, USD, E57, CSV/XLSX exports | Verified and feasible | cad-format §3 |
| DWG / RVT native | Requires commercial licensing | cad-format §1 |
| SKP native | Requires partner approval | cad-format §1 |
| Columns, beams, countertops, pipes, MEP detection | Experimental | scanning §4 |
| Concealed services (in-wall pipes, wiring, ducts) | Not currently feasible | spatial-data-model (visible only) |

## 3. Disclaimer rules (locked in every template)

| ID | Rule | Where it shows |
|---|---|---|
| `measurement.estimate` | Measurements are estimates with displayed uncertainty. Not a survey. Not for legal boundary, appraisal or permit use unless a qualified professional verifies them. | Reports, exports, share links |
| `estimate.not_quote` | Estimates and takeoffs are not a bid, quote or authoritative cost. Check quantities and prices before use. | Estimates, takeoff exports |
| `fire.observation` | Fire-safety notes are **observations only**. They are not a certified inspection and not a code-compliance determination. Never use "inspection", "certified", "compliant" or "passes". | Fire template, any report with fire items |
| `standards.no_claim` | No conformance to ANSI Z765, IPMS, RICS, NFPA, IICRC, ACCA, ADA or any code or standard is claimed unless validation and counsel review are recorded. Use "method based on", only after the standard is licensed and implemented. | Area reports, all templates |
| `ai.suggested` | AI-proposed items are labeled "Suggested" until a person accepts them. | Everywhere |
| `human.cad` | Human-assisted deliverables state scope, tolerances, level of development and turnaround. | Service orders |

Disclaimer text is drafted for counsel review (legal-and-licensing §7.1). Templates may add disclaimers but never remove these.

## 4. Segment templates

Format per segment: jobs-to-be-done, key measurements, outputs, integrations, then the segment-specific feasibility table.

### 4.1 Architects
- **JTBD:** document existing conditions for design; avoid return site visits; hand a model to CAD/BIM.
- **Measurements:** wall lengths per side, thickness (flagged `assumed` if only one face was seen), openings with sill/head, ceiling heights min/max, levels, stair rise/run.
- **Outputs:** IFC, DXF plans/elevations, E57/LAS point cloud, PDF sheets. **Units:** locale default; metric mm or ft-in 1/8".
- **Integrations:** file-based (Revit, Archicad, Vectorworks via IFC/DXF/E57).

| Need | Classification |
|---|---|
| IFC as a coordinated reference model | Verified and feasible |
| Native editable Revit walls (RVT) | Requires commercial licensing |
| DWG native | Requires commercial licensing |
| IFC-in-Revit fidelity sign-off | Requires professional human assistance |
| Wall thickness when only one face is scanned | Experimental (inferred; flagged `assumed`) |

### 4.2 Interior designers
- **JTBD:** fast, reliable room dimensions for space planning, window treatments and FF&E; client presentations and sign-off.
- **Measurements:** room L×W, ceiling height, window W×H and sill/head, wall areas (paint/wallcovering), door swings, furniture W×D×H.
- **Outputs:** dimensioned plan PDF, elevations, mood board + client sign-off (existing app features), SketchUp-ready OBJ/DXF. **Units:** ft-in 1/16" or mm.
- **Integrations:** Houzz Pro has no back-office API (Zapier in only).

| Need | Classification |
|---|---|
| Room plan, elevations and wall areas | Verified and feasible |
| Furniture boxes (bed, sofa, chair, table, storage, TV) | Verified and feasible |
| Native SKP export | Requires partner approval |
| Houzz Pro project sync | Not currently feasible |
| Fabric/finish identification from photos | Experimental |

### 4.3 Exterior designers (facades, landscape, outdoor living)
- **JTBD:** measure facades, decks, patios and yards for design proposals.
- **Measurements:** facade widths and opening sizes near ground level, deck and patio areas, step heights, slopes.
- **Outputs:** elevation PDFs, site sketch, textured model. **Honest limit:** LiDAR range is about 5 m, so full facades and roofs are out of reach for LiDAR alone.

| Need | Classification |
|---|---|
| Ground-level patio, deck and step measurement within ~5 m | Requires physical-device testing |
| Facade capture by photogrammetry (Object Capture area mode, Mac/server processing) | Experimental |
| Georeferencing (ARKit geotracking, listed cities only) | Requires physical-device testing |
| Survey-grade site plan or boundary | Requires professional human assistance |

### 4.4 General contractors
- **JTBD:** existing conditions for bids, progress and punch documentation, closeout records.
- **Measurements:** room areas, wall areas, openings, ceiling heights; punch items pinned in 3D/plan.
- **Outputs:** photo reports pinned to plan, punch lists, plan PDF, IFC. **Units:** ft-in.
- **Integrations:** Procore (Marketplace: partner agreement, review questionnaire, a beta customer), Fieldwire (API enabled via custom contracts), CompanyCam (public OAuth API).

| Need | Classification |
|---|---|
| Plan-pinned photos and punch items | Verified and feasible |
| Procore Photos/Drawings/Observations push | Requires partner approval |
| CompanyCam project and photo push | Verified and feasible |
| Whole-building or commercial-scale capture | Experimental |
| Scan-vs-design deviation checks | Experimental |

### 4.5 Multifamily residential
- **JTBD:** unit turns, renovation scopes across many similar units, leasing plans.
- **Measurements:** unit net area, room dims, flooring areas, cabinet runs, fixture counts.
- **Outputs:** per-unit plan PDF, unit comparison sheet (CSV/XLSX), turn scope. **Terminology:** Space → "Unit/Room".

| Need | Classification |
|---|---|
| Unit plans and quantities | Verified and feasible |
| Building-wide model across floors | Experimental |
| Auto-match "same unit type" across scans | Experimental |
| Marketable area per a named standard | Requires commercial licensing (standard must be bought and implemented) |

### 4.6 Multi-site retail
- **JTBD:** consistent site surveys across many stores for rollouts and refreshes.
- **Measurements:** sales floor area, storefront width, ceiling heights, fixture positions, back-of-house rooms.
- **Outputs:** standardized survey report, DXF/IFC per site, portfolio dashboard (ASG `Portfolio`).

| Need | Classification |
|---|---|
| Portfolio of sites with a common checklist | Verified and feasible |
| Open sales floors > 9 × 9 m, high ceilings | Experimental |
| Store surveys over ~186 m² stitched from several structures | Requires physical-device testing |
| Fixture/gondola detection | Experimental |

### 4.7 Quick service restaurants
- **JTBD:** remodel and equipment-replacement surveys of kitchens and dining rooms.
- **Measurements:** equipment W×D×H, aisle clearances, hood length and height, ceiling heights, door widths.
- **Outputs:** kitchen equipment plan, clearance report, photo log.

| Need | Classification |
|---|---|
| Clearance measurements (engine `clearance` kind) | Verified and feasible |
| Stainless and reflective surfaces (known LiDAR failure mode) | Requires physical-device testing |
| Commercial equipment recognition (fryers, hoods) | Experimental |
| Code clearance judgments | Requires professional human assistance |

### 4.8 Hospitality (FF&E)
- **JTBD:** inventory and replace FF&E across guest room types; renovation planning.
- **Measurements:** room dims, furniture boxes, window treatments, wall areas, artwork positions.
- **Outputs:** FF&E schedule (CSV/XLSX) per room type, tagged photos, plan PDF. **Terminology:** "Guest room", "Room type".

| Need | Classification |
|---|---|
| FF&E boxes and schedule for RoomPlan's furniture categories | Verified and feasible |
| Brand/model identification | Experimental |
| Room-type templating (scan one, compare others) | Experimental |

### 4.9 Fire safety
- **JTBD:** record the locations of visible equipment (extinguishers, exit signs, detectors) and observations for a qualified inspector or owner.
- **Measurements:** mounting heights, travel distances along a drawn path, door widths, equipment positions.
- **Outputs:** observation report with plan pins and photos, **with `fire.observation` locked at the top of every page**.

| Need | Classification |
|---|---|
| Manual pinning of visible equipment with photos (`MEPItem`, visible only) | Verified and feasible |
| Automatic detection of extinguishers, exit signs, detectors | Experimental |
| Inspection sign-off or code-compliance determination | Requires professional human assistance (never automated) |
| Concealed systems (sprinkler piping in walls) | Not currently feasible |

### 4.10 Home builders
- **JTBD:** document as-built stages (pre-drywall), verify against plans, handle warranty and punch.
- **Measurements:** room dims vs plan, openings, ceiling heights; pre-drywall photo sets pinned to plan.
- **Outputs:** stage photo reports, punch lists, as-built plan. **Integrations:** Buildertrend (partner-gated).

| Need | Classification |
|---|---|
| Pre-drywall photo record pinned in 3D | Verified and feasible |
| Buildertrend sync | Requires partner approval |
| Automatic plan-vs-built deviation report | Experimental |

### 4.11 Remodelers
- **JTBD:** measure once on the first visit, then produce a scope, an estimate and a proposal the same day.
- **Measurements:** all residential auto-measurements; wall area net (paint/drywall), floor area, trim LF, opening sizes.
- **Outputs:** plan PDF, takeoff, estimate (from org price list), photo report. **Integrations:** JobTread (public API), CompanyCam (public API), QuickBooks Online (app assessment).

| Need | Classification |
|---|---|
| Takeoff from plan with org-defined assemblies | Verified and feasible |
| JobTread documents/estimates push | Verified and feasible |
| QuickBooks Online estimate/invoice push | Requires partner approval |
| Laser verification of critical dims | Requires partner approval (manual entry meanwhile) |

### 4.12 Kitchen and bath designers
- **JTBD:** design-ready room shells in 2020 Design (now Design Flex v14.x), without hand tape-measuring.
- **Measurements:** wall lengths ±1/4" target (to validate), ceiling height, soffits, openings and offsets, plumbing fixture positions, appliance boxes.
- **Outputs:** "2020 Design-ready" DXF/DWG (R2013, inches, clean layers), plan PDF. **Never** a renamed `.kit`.
- **Path** (`2020-design-integration.md` §6): DXF now → validate in a licensed Design Flex seat on a native Windows PC → ask Cyncly about a magicplan-style cloud import.

| Need | Classification |
|---|---|
| 2020-tuned DXF/DWG validated in Design Flex | Requires commercial licensing |
| "From Archisign" cloud import in Design Flex | Requires partner approval |
| Native `.kit` writer | Requires partner approval |
| Human-assisted `.kit` service (Twindo-style) | Requires professional human assistance |
| Cabinet and countertop detection | Experimental |

### 4.13 Property managers
- **JTBD:** move-in/move-out condition records, maintenance documentation, quick plans for listings.
- **Measurements:** room dims and areas; damage extents (area of a stain, length of a crack).
- **Outputs:** timestamped condition report (photos pinned to rooms), before/after comparison, plan PDF.

| Need | Classification |
|---|---|
| Condition reports with pinned, timestamped photos | Verified and feasible |
| Visit-to-visit comparison of the same unit | Requires physical-device testing (relocalization) |
| Automatic damage detection | Experimental |

### 4.14 Facility managers
- **JTBD:** space inventory, visible-asset register, move/add/change planning.
- **Measurements:** space areas, ceiling heights, asset positions and tags.
- **Outputs:** IFC with spaces, space/asset CSV, plan PDFs. CAFM/IWMS connectors were not researched.

| Need | Classification |
|---|---|
| Space inventory with IFC export | Verified and feasible |
| Commercial floors, high ceilings, open offices | Experimental |
| CAFM/IWMS integrations | Requires partner approval (unresearched; assume gated) |

### 4.15 Real estate
- **JTBD:** marketing floor plans and a 3D link, fast and cheap.
- **Measurements:** room dims, total finished area.
- **Outputs:** branded plan PNG/PDF, web 3D viewer link. **ANSI Z765 caveat:** the standard's text was not verified in M0. Show "Total area (Archisign method)" until the standard is purchased, implemented, tested and the wording is approved by counsel. Never imply appraisal acceptance.

| Need | Classification |
|---|---|
| Marketing plan and 3D link | Verified and feasible |
| Area "method based on ANSI Z765" | Requires commercial licensing |
| Appraisal/GSE-accepted GLA | Not currently feasible |

### 4.16 Insurance adjusters
- **JTBD:** document a loss quickly, sketch affected rooms, feed the carrier's estimating system.
- **Measurements:** room dims, wall/ceiling/floor areas, LF of baseboard, opening deductions, affected-area polygons.
- **Outputs:** claim photo report, sketch PDF. **Xactimate ESX status:** ESX spec and API are gated behind Verisk's PRS Partner Program (2-year agreement, minimum annual commitment, SOC 2 Type II, cyber/E&O insurance, setup fee). Until then: PDF/CSV only, and no ESX button (AGENTS rule 4).

| Need | Classification |
|---|---|
| Claim sketch and areas, PDF/CSV | Verified and feasible |
| Xactimate ESX export | Requires partner approval |
| Cotality (Symbility) FML/claims integration | Requires partner approval |
| Damage scope or cause determination | Requires professional human assistance |

### 4.17 Restoration
- **JTBD:** document water, fire and mold losses; map moisture; justify drying and scope to carriers.
- **Measurements:** affected floor and wall areas to a flood-cut height, room volumes (drying equipment sizing inputs), LF.
- **Outputs:** moisture map pinned to plan, daily photo log, scope sheet. **Integrations:** Encircle (public REST: write claims, rooms, media) and the same ESX gate as §4.16.

| Need | Classification |
|---|---|
| Plan-pinned moisture readings (manual entry) | Verified and feasible |
| Encircle claim/room/media push | Verified and feasible |
| Bluetooth moisture meters | Requires partner approval (unresearched; assume gated like laser meters) |
| Xactimate ESX | Requires partner approval |
| Equipment-count recommendations per a standard | Requires professional human assistance |

### 4.18 Flooring
- **JTBD:** measure for an accurate material order and an install quote on the first visit.
- **Measurements:** net floor area per room, perimeter, transitions/thresholds, closets, stair treads and risers.
- **Outputs:** area takeoff (ft²/yd²), waste-factored order quantity, install quote, seam/cut diagram.

| Need | Classification |
|---|---|
| Net floor area and perimeter per room | Verified and feasible |
| Order quantities with template waste factors | Verified and feasible |
| Stair tread/riser geometry | Experimental |
| Seam and roll-cut optimization | Experimental |
| Accuracy good enough to order without a tape check | Requires physical-device testing |

### 4.19 Roofing
- **JTBD:** measure roof area, pitch and edges for a quote without guesswork.
- **Honest assessment:** phone LiDAR has about 5 m range and no roof view from the ground. **Archisign should not market roof measurement from LiDAR.** Roofers need aerial reports (EagleView, HOVER) or photogrammetry; we can take interior attic and ground-level measurements and documentation.
- **Outputs:** photo documentation, attic measurements, ordered third-party roof report attached to the project.

| Need | Classification |
|---|---|
| Roof area/pitch from phone LiDAR | Not currently feasible |
| Roof measurement from ground photos (photogrammetry) | Experimental |
| Ordering EagleView reports via API (OAuth, go-live request) | Requires partner approval |
| HOVER job creation via API (marketplace submission) | Requires partner approval |

The app never prompts anyone to climb onto a roof to scan it, because of the fall risk.

### 4.20 Electricians
- **JTBD:** survey existing conditions for a quote; document panels and device locations.
- **Measurements:** run lengths along walls/ceilings (polyline), mounting heights, working space in front of panels, room dims.
- **Outputs:** device layout on plan, panel photo set, material list (wire LF from drawn runs).

| Need | Classification |
|---|---|
| Manual device pins and polyline runs on the plan | Verified and feasible |
| Outlet/switch/panel detection | Experimental |
| Panel label OCR into a schedule | Experimental |
| Concealed wiring routes | Not currently feasible |
| Code working-space judgment | Requires professional human assistance |

### 4.21 Plumbers
- **JTBD:** quote fixture swaps and repipes; document exposed lines.
- **Measurements:** fixture positions (sink, toilet, bathtub are native RoomPlan objects), rough-in offsets from walls, exposed pipe runs and slope.
- **Outputs:** fixture plan, photo log, material list.

| Need | Classification |
|---|---|
| Native fixture positions (sink, toilet, bathtub) | Verified and feasible |
| Showers, vanities, water heaters | Experimental |
| Exposed pipe detection | Experimental |
| Slope of exposed drain lines (`inclination`) | Requires physical-device testing |
| Concealed piping | Not currently feasible |

### 4.22 HVAC
- **JTBD:** capture room-by-room inputs for load calculations and equipment and duct quotes.
- **Measurements:** room areas and volumes, ceiling heights, window and door areas per wall, wall orientation.
- **Outputs:** load-calc input sheet (CSV/XLSX), plan with registers, equipment photos. **Integrations:** ServiceTitan (App Marketplace: dues and tenant approval), Housecall Pro (partner contract).

| Need | Classification |
|---|---|
| Room areas, volumes and window areas per wall | Verified and feasible |
| Wall orientation from device heading | Requires physical-device testing |
| Load calculation per ACCA Manual J (licensed software) | Requires commercial licensing |
| ServiceTitan / Housecall Pro push | Requires partner approval |
| Duct and register detection | Experimental |

## 5. MVP segment ranking

Score = **Feasibility × Demand × Competition openness**, each 1–5 (5 = most feasible / highest demand / least
entrenched). Feasibility reflects the classifications above. Demand and openness are **engineering judgment** from
the competitor notes, not market data. Validate them with customer interviews before committing.

| # | Segment | F | D | C | Score | Reasoning |
|---|---|---|---|---|---|---|
| 1 | Interior designers | 5 | 4 | 4 | **80** | Residential interiors sit in RoomPlan's sweet spot. The app already has mood boards, sketches and client sign-off. Few strong spatial tools; Houzz Pro has no API, which leaves room |
| 2 | Remodelers | 5 | 5 | 3 | **75** | Highest-frequency first-visit measure → estimate loop. Open APIs exist (JobTread, CompanyCam). Crowded (magicplan, SimplyWise, Biltum, ArcSite, HOVER interiors), but their complaints (uneditable plans, drift, awkward edits) are our differentiators |
| 3 | Flooring | 5 | 4 | 3 | **60** | One measurement (net floor area) drives the sale. Takeoff and waste factors are simple. Needs validated accuracy before "order without a tape check" |
| 4 | Property managers | 5 | 3 | 4 | 60 | Feasible condition reports; lower willingness to pay |
| 5 | Kitchen & bath | 4 | 4 | 3 | 48 | Strong pull, but the 2020 path needs a paid Design Flex seat to validate; Twindo and magicplan are entrenched |
| 6 | Architects | 4 | 4 | 3 | 48 | IFC/DXF feasible; the buyer expects validated accuracy and DWG/RVT, which cost money |
| 7 | Multifamily | 4 | 4 | 3 | 48 | Good fast-follow from remodelers (unit turns) |
| 8 | HVAC | 4 | 3 | 3 | 36 | Room volumes are easy; distribution runs through gated FSM marketplaces |
| 9 | Hospitality FF&E | 3 | 3 | 4 | 36 | Furniture boxes work; brand ID is experimental |
| 10 | Real estate | 4 | 4 | 2 | 32 | Feasible, but CubiCasa, Matterport and Roomio compete on price, and the ANSI Z765 claim is blocked |
| 11 | Home builders | 3 | 3 | 3 | 27 | Buildertrend is gated; deviation checks are experimental |
| 12 | Electricians / Plumbers | 3 | 3 | 3 | 27 | Geometry yes; MEP detection experimental |
| 13 | General contractors | 3 | 4 | 2 | 24 | Procore/OpenSpace/CompanyCam ecosystem; commercial scale is experimental |
| 14 | Fire safety | 2 | 3 | 4 | 24 | Liability-heavy; detection experimental |
| 15 | Multi-site retail / Facility managers | 2 | 3 | 3 | 18 | Commercial open plan and high ceilings are experimental |
| 16 | Quick service restaurants | 2 | 2 | 4 | 16 | Reflective kitchens; niche |
| 17 | Insurance adjusters / Restoration | 2 | 5 | 1 | 10 | Value depends on ESX (PRS partnership); magicplan, DocuSketch and HOVER are entrenched |
| 18 | Exterior designers | 1 | 3 | 2 | 6 | LiDAR range limit; photogrammetry experimental |
| 19 | Roofing | 1 | 5 | 1 | 5 | Not feasible with phone LiDAR; HOVER and EagleView own it |

**Recommendation:** launch with **interior designers, remodelers and flooring**. All three run on one base
template (`tpl.base-residential`) inside the validated envelope: single-floor residential interiors, PDF/DXF/CSV
outputs, open-API integrations. Kitchen & bath is the first fast-follow, once a Design Flex validation seat is
approved (founder decision). Multifamily and property managers reuse the same template with new terminology.
Insurance and restoration wait for a founder decision on the Verisk PRS partnership. Roofing stays out of scope
for capture.
