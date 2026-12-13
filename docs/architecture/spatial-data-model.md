# Spatial data model: the Archisign Spatial Graph (ASG)

Status: **Draft for M0 review** · Owner: architecture · Last updated: 2026-12-12

This document defines the canonical, format-independent representation of a captured property.
Every downstream engine (measurement, floor plans, quantity takeoffs, estimates, CAD/BIM exports,
reports, integrations) reads from it. No engine reads a vendor format (RoomPlan JSON, PLY, IFC, DWG)
as its source of truth.

## 1. Design principles

1. **Evidence, reconstruction and engineering are separate layers.** A photoreal mesh is evidence and
   visualization; it is not an editable CAD/BIM model. Engineering geometry is parametric and is
   *derived from* evidence with recorded provenance.
2. **One coordinate system, one unit system.** SI meters, radians, IEEE-754 double precision in the
   canonical model. Imperial units exist only at presentation and export.
3. **Every number is traceable.** Each element and measurement carries provenance (which scan, which
   frames/mesh region, which method), a confidence/uncertainty where estimable, and a verification status.
4. **Edits are operations, not overwrites.** The model is an append-only operation log with periodic
   snapshots. This gives undo/redo, revision history, offline merge and an audit trail from one mechanism.
5. **Stable identity.** Elements keep a UUID across revisions, re-scans and exports so that
   measurements, photos, estimate lines and external integration IDs stay attached.
6. **Format adapters are leaves.** IFC, DXF, glTF, USDZ, SVG/PDF, CSV/XLSX and any proprietary adapters
   are one-way (or validated two-way) mappings from ASG. Adding a format never changes the core model.

## 2. Layers

```
┌──────────────────────────────────────────────────────────────────────────────┐
│ L4 Derived       floor plans, elevations, sections, quantities, estimates,   │
│                  reports, exports (regenerable, cached, versioned by input)   │
├──────────────────────────────────────────────────────────────────────────────┤
│ L3 Annotation    measurements, notes, photos-in-space, issues/punch items,    │
│                  markups — reference L2 elements and/or L1 evidence           │
├──────────────────────────────────────────────────────────────────────────────┤
│ L2 Engineering   ASG: site → building → level → space; walls, openings,       │
│   (canonical)    slabs, ceilings, stairs, columns, beams, objects, MEP items  │
├──────────────────────────────────────────────────────────────────────────────┤
│ L1 Reconstruction meshes, point clouds, textures, splats (visual, lossy,      │
│                  re-computable from L0)                                       │
├──────────────────────────────────────────────────────────────────────────────┤
│ L0 Evidence      capture sessions: RoomPlan CapturedRoom(+Data), LiDAR mesh   │
│   (immutable)    snapshots, posed photos, depth+confidence frames, AR world   │
│                  maps, laser-meter readings, device + calibration metadata    │
└──────────────────────────────────────────────────────────────────────────────┘
```

* **L0 is immutable** once a session finishes. This already holds in the existing capture engine:
  sessions are never rewritten after they finish (see `HouseProject.swift`). We keep that rule.
* **L1 can be deleted and regenerated** (e.g. to save storage or after a better pipeline ships).
* **L2 is the only layer users edit structurally.** L3 is user content. L4 is always regenerable.

## 3. Coordinate frames

| Frame | Definition | Notes |
|---|---|---|
| Session frame | ARKit world of one capture session; meters, +Y up (gravity), right-handed | As today (`house-capture/5`). |
| Zone frame | Shared ARWorldMap frame for a few neighbouring rooms | Existing concept; kept internal. |
| **Site frame** (canonical) | One frame per property. +Y up, right-handed, meters. Origin and yaw chosen at first capture; may be re-based by the user ("set origin at this corner, align X to this wall") | `point_site = zone.toSite × session.toZone × point_session` (existing math, renamed from "house"). |
| Level frame | Site frame translated by the level's elevation | Elements store positions in site frame; level frame is a view. |
| Geo reference (optional) | Site origin lat/long/ellipsoidal height + true-north rotation | Needed for IFC `IfcMapConversion`, GIS and exterior work. Recorded only with user consent (location is personal data). |
| Export frames | Z-up for IFC/DWG/DXF/SketchUp; Y-up for glTF/USD | Applied by adapters only. |

Transforms are stored as column-major 4×4 **double** matrices in ASG. (The existing bundle stores
`Float` 4×4s; the importer widens them. Float32 has ~0.5 mm resolution at 8 km and is adequate for
capture, but cumulative products and plane intersections should run in double.)

## 4. Entity model

### 4.1 Containment hierarchy

```
Organization ─┬─ Portfolio (optional, multi-site customers)
              └─ Project (job / engagement; owns workflows, photos, estimates)
                    └─ Property (site; one Site frame)
                          └─ Building (1..n)
                                └─ Level (storey; elevation, nominal floor-to-floor height)
                                      └─ Space (room/zone; boundary polygon, height(s), function)
```

A Project references one or more Properties (multi-site retail surveys reference many).

### 4.2 Elements (L2)

All elements share a common envelope:

```jsonc
{
  "id": "0193b3c2-7f1e-7a4e-9c1d-…",        // UUIDv7, stable across revisions
  "type": "wall",                             // discriminator
  "levelId": "…", "spaceIds": ["…"],          // containment (spaces for space-bounded elements)
  "geometry": { … },                          // type-specific parametric geometry, site frame, meters
  "attributes": { … },                        // type-specific (material, fire rating, brand, …)
  "classification": { "uniclass": null, "omniclass": null, "ifc": "IfcWall" },
  "provenance": {
    "method": "roomplan" | "plane_fit" | "mesh_segment" | "manual" | "ai_suggested" | "import" | "laser",
    "evidence": [ { "sessionId": "…", "kind": "roomplan_surface", "ref": "rooms/room-2.json#walls[3]" },
                  { "sessionId": "…", "kind": "mesh_region", "ref": "mesh/room-2.ply", "faceSet": "…" } ],
    "createdBy": "user:… | system:pipeline@1.4.0", "createdAt": "2026-…"
  },
  "quality": {
    "confidence": 0.0-1.0 | null,             // classifier/fit confidence, not a measurement error
    "residualRms": 0.006,                     // meters, when fitted to evidence
    "observedFraction": 0.82,                 // share of the element seen by the sensor
    "verification": "unverified" | "user_confirmed" | "field_verified" | "professionally_verified"
  },
  "rev": 14                                    // last revision that touched this element
}
```

| Element | Parametric geometry | Key attributes | Notes |
|---|---|---|---|
| **Wall** | Axis polyline (2D in level plane) or arc; `thickness`; `height` (or top profile for sloped tops); `baseOffset`; `justification` (center/interior/exterior); per-side face refs | material layers, exterior/interior, fire rating (user-entered), finish per side | Thickness is often **not observed** (one side scanned). `thicknessSource` = `observed` (both faces measured) / `assumed_default` / `manual`. |
| **WallJunction** | Point + ordered list of wall ends | join type (L, T, X, butt) | Wall graph enables clean plan drawing and IFC `IfcRelConnectsPathElements`. |
| **Opening** | Host wall id, `offsetAlongAxis`, `width`, `height`, `sillHeight` | kind: door / window / opening / pass-through; door swing (hinge side, direction, angle); window type; frame depth | Hosted: moving the wall moves the opening. |
| **Slab** (floor) | Boundary polygon (with holes) at elevation; `thickness` (assumed unless observed) | finish, material | Floor area derives from this and Space boundaries. |
| **Ceiling** | Polygon + height or plane (sloped/vaulted) or mesh-fitted multi-plane | type (flat, sloped, tray, vault) | Sloped ceilings: list of planes. |
| **Stair** | Run polyline, `riserCount`, `riserHeight`, `treadDepth`, `width`, landings | type (straight, L, U, spiral) | Rise/run feed code-check *aids* (never compliance claims). |
| **Column / Beam** | Profile (rect/circle/custom) + axis segment | material | |
| **Object** | Oriented bounding box (center, rotation, dims) + optional mesh ref + optional catalog ref | category (cabinet, countertop, appliance, fixture, furniture, equipment), subtype, brand/model (user/AI-suggested), install heights | Cabinets/countertops may be grouped into `Run`s (kitchen/bath design). |
| **MEPItem** | Point / polyline / box | system (plumbing, electrical, HVAC, fire), kind (pipe, outlet, panel, sprinkler, extinguisher, exit sign, smoke detector), visibility = "visible_only" | We only record *visible* items; never infer concealed services. |
| **Space** | Boundary polygon (derived from wall faces, editable), floor/ceiling refs | name, function, finish schedule, occupancy notes | Area variants computed (see measurement engine): net floor, gross, per standard. |
| **Zone** | Set of spaces | purpose (fire compartment, unit, tenant) | Multifamily units, retail sales floor etc. |

### 4.3 Annotations (L3)

* **Measurement** — see `measurement-engine.md` for the full record. References L2 elements, L0/L1 evidence
  or both, and stores its own computed value with uncertainty.
* **Media** — photo/video/voice/document with optional `pose` (site-frame camera transform + intrinsics),
  optional `spaceId` / `elementId` / plan position, capture metadata, and `originalAssetId` (originals are
  immutable; edits create derivatives).
* **Issue** — punch item / deficiency / inspection finding pinned to a position, element or photo.
* **Markup** — 2D vector markup on a plan, elevation or photo.

### 4.4 Relationships

Stored as typed edges, so they survive re-ordering and export cleanly:
`hosts(wall→opening)`, `bounds(wall side→space)`, `connects(wall↔wall via junction)`, `contains(level→element)`,
`adjacent(space↔space via opening)`, `supersedes(element→element)` for re-scan replacement, and
`derivedFrom(element→evidence)`.

## 5. Revisions and editing

* **Operation log.** Every change is an operation: `{opId (UUIDv7), parentRev, actor, timestamp, op, payload}`
  where `op ∈ {create, update(path, value), delete, move, regenerate(fromEvidence, pipelineVersion)}`.
* **Revisions.** A revision is a contiguous batch of ops with a message ("Wall 3 thickness corrected to 140 mm
  from laser reading"). Snapshots every N revisions for fast loading. Content hash per snapshot.
* **Concurrency.** Single-writer per property by default (lease held by device or web session) in M2–M4;
  conflict-free merge of non-overlapping element edits; overlapping edits surface a conflict UI. CRDTs are not
  required for v1 (decision log D-007).
* **Re-scan.** A new scan of an existing room creates candidate elements; a matching step proposes
  `supersedes` edges. The user accepts/rejects; nothing user-edited is silently overwritten.
* **Pipeline regeneration.** Pipeline-generated elements record `pipelineVersion`. Re-running a newer pipeline
  produces a *proposal revision*, never an in-place mutation of user-verified elements.

## 6. Serialization

* **Canonical JSON** document `asg/1` (schema in `schemas/asg-1.schema.json`, to be written in M2) with
  deterministic key ordering and numeric formatting (shortest round-trip doubles) so hashes are stable.
* **On device:** a property folder containing `asg/snapshot-<rev>.json`, `asg/oplog.jsonl`, and the existing
  session folders (L0) unchanged. SwiftData indexes projects/properties for the UI; geometry is not stored in
  SwiftData/CloudKit (session data can be hundreds of MB — the existing app already follows this rule).
* **On server:** Postgres stores the op log and current-state element rows (JSONB geometry + indexed columns)
  for querying; snapshots in object storage. See `database-schema.md`.

## 7. Mapping to exchange formats (summary)

| ASG | IFC 4 | DXF/DWG | glTF / USD | Plan SVG/PDF |
|---|---|---|---|---|
| Site/Building/Level | IfcSite / IfcBuilding / IfcBuildingStorey | layers per level / separate files | scene nodes | sheet per level |
| Space | IfcSpace (+ quantities) | closed polyline + area text on A-AREA | node + metadata | hatch + label |
| Wall | IfcWall (+ IfcMaterialLayerSetUsage) | double lines on A-WALL | mesh | poché |
| Opening | IfcOpeningElement + IfcDoor/IfcWindow (IfcRelVoids/IfcRelFills) | blocks on A-DOOR / A-GLAZ | mesh | symbols |
| Object | IfcFurnishingElement / IfcFlowTerminal / … | blocks | mesh | symbols |
| Measurement | IfcPropertySet / annotation | DIMENSION entities on A-ANNO-DIMS | extras | dimension strings |

Details and feasibility per format: `docs/research/cad-format-feasibility.md`.
Layer naming follows the US National CAD Standard / AIA convention by default with company templates as overrides.

## 8. Migration from the existing `house-capture/5` bundle

The existing bundle is a good L0 container and is kept as-is. An importer (`HouseCaptureImporter`) builds L2 from it:

1. RoomPlan `CapturedRoom` walls/doors/windows/openings/objects → candidate L2 elements (`method: roomplan`).
2. LiDAR mesh (`mesh/room-N.ply`, per-face class labels) → plane segmentation → refine wall planes, measure
   ceiling heights and detect sloped ceilings (`method: plane_fit`), with residuals.
3. Wall graph construction (snap endpoints, form junctions, close space boundaries).
4. Multi-room placement via existing `point_house` transforms; unaligned sessions stay as separate
   buildings/levels until aligned.

## 9. Open questions

* Floor detection for multi-level: barometer + user confirmation vs. purely geometric (see scanning research).
* Whether to adopt an existing open schema (IFC 4.3 as an internal model, or the Open Spatial / "OSM-like"
  building schemas) instead of ASG. Current recommendation: **ASG internally, IFC as the primary semantic export**,
  because IFC is too heavy for on-device editing and mixes representation concerns (decision D-004).
