# Measurement engine

Status: **Draft for M0 review** · Priority: **P0** · Last updated: 2026-12-12

Measurement is the product's foundation. This document specifies how every number shown to a user
is produced, stored, displayed, verified and traced. Data model context: `spatial-data-model.md`.
Accuracy evidence and validation protocol: `docs/research/measurement-accuracy.md`,
`docs/testing/validation-plan.md`.

## 1. Non-negotiable rules

1. **Deterministic math only.** Every value is computed by documented geometric formulas from stored
   inputs. Same inputs + same engine version ⇒ bit-identical output on every platform.
2. **AI never produces a number.** ML may *classify* (this is a door), *propose* geometry (snap the wall
   here) or *suggest* which measurement to take. The value is always computed by the engine from geometry,
   and AI-proposed geometry is labelled `ai_suggested` until a user accepts it.
3. **SI internally.** Meters, square meters, cubic meters, radians, IEEE-754 double. Units are applied only
   at display/export. Conversion constants are exact (1 in = 0.0254 m exactly; 1 ft = 0.3048 m exactly).
4. **No silent precision.** Display precision is never finer than the uncertainty supports
   (e.g. ±12 mm ⇒ do not show 1/32"). Users can override display precision; the stored value is unchanged.
5. **Never claim more than validated.** UI and exports state the source class and uncertainty; no
   "millimeter-accurate" or standards-compliance claims until `validation-plan.md` results exist.

## 2. Measurement record

```jsonc
{
  "id": "UUIDv7",
  "propertyId": "…", "projectId": "…",
  "kind": "distance_3d",                       // see §4
  "label": "Kitchen island clearance (north)",
  "notes": "",
  "inputs": [                                  // geometric primitives, site frame, meters
    { "role": "a", "primitive": "point", "xyz": [1.2341, 0.0, -3.0122],
      "source": { "type": "mesh_raycast", "sessionId": "…", "faceId": 18233, "frameId": 811 },
      "snap": { "kind": "corner", "elementIds": ["wall-3", "wall-4", "slab-1"] },
      "sigma": [0.004, 0.004, 0.006] },
    { "role": "b", "primitive": "plane", "elementId": "wall-7", "n": [0,0,1], "d": 4.118, "rms": 0.005 }
  ],
  "constraint": "horizontal" | "vertical" | "along_axis:x" | null,
  "result": {
    "value": 1.0712,                           // SI
    "quantity": "length",                      // length | area | volume | angle | ratio
    "u95": 0.011,                              // expanded uncertainty (k=2), SI, or null if not estimable
    "components": { "dx": …, "dy": …, "dz": … },  // kind-specific extras
    "warnings": ["planes_not_parallel:2.1deg"]
  },
  "sourceClass": "sensor_derived" | "geometry_derived" | "ai_inferred" | "manual_entry" | "external_device" | "professionally_verified",
  "engine": { "version": "measure-core 0.1.0", "platform": "ios", "modelRev": 42 },
  "device": { "model": "iPhone17,1", "os": "iOS 27.2", "lidar": true, "calibrationProfile": "default" },
  "verification": {
    "status": "unverified" | "user_confirmed" | "field_verified" | "professionally_verified",
    "reference": { "value": 1.068, "instrument": "Leica DISTO D2 (BLE)", "by": "user:…", "at": "…" },
    "delta": -0.0032
  },
  "history": [ { "rev": 3, "at": "…", "by": "user:…", "change": "moved point b", "previousValue": 1.0688 } ],
  "display": { "unitSystem": "imperial_fractional", "precision": "1/8in", "visibleIn": ["ar","plan","3d"] }
}
```

`sourceClass` definitions:

| Class | Meaning | Example |
|---|---|---|
| `sensor_derived` | Inputs come directly from depth/mesh hits | Tap-to-tap distance on the LiDAR mesh |
| `geometry_derived` | Inputs are fitted/parametric geometry derived from sensor data | Room width between two fitted wall planes |
| `ai_inferred` | Some input geometry was proposed by ML and **not yet accepted** | Cabinet box from an ML detector |
| `manual_entry` | User typed the value | "Ceiling 2438 mm per drawings" |
| `external_device` | Value read from a paired laser meter | DISTO reading attached to wall-7 length |
| `professionally_verified` | Confirmed by a qualified person with an instrument; reference stored | QA technician sign-off |

A measurement whose inputs change (e.g. the wall it references is edited) is **recomputed** and its history
records the old value; it never silently keeps a stale number.

## 3. Geometric primitives and input sources

| Primitive | Sources | Uncertainty source |
|---|---|---|
| Point | AR raycast (existing plane / estimated plane / mesh), depth-frame unprojection, mesh vertex/face hit, ASG corner (intersection of 2–3 planes), ASG vertex, manual coordinate | depth σ(range, angle, confidence), plane σ, raycast jitter (temporal) |
| Line / edge | Two points; plane–plane intersection; ASG wall axis or face edge | endpoint σ; plane fit covariance |
| Plane | Least-squares/RANSAC fit to mesh region or depth points; ASG wall/slab/ceiling face | fit covariance from residuals and point count |
| Polygon | Ordered points on a plane; ASG space boundary; slab/face outline | vertex σ |
| Circle/arc | Algebraic fit (Pratt/Taubin) refined by geometric least squares on points on a plane | fit residual |
| Solid | Closed mesh; ASG space prism (polygon × height) | component σ |

## 4. Measurement kinds and formulas

All vectors in site frame; **up = +Y** (gravity-aligned by ARKit). Horizontal plane = XZ.

| Kind | Formula / method | Notes |
|---|---|---|
| Point-to-point (3D) | ‖b − a‖ | |
| Horizontal distance | ‖(b − a) ⊙ (1,0,1)‖ | Projection onto XZ |
| Vertical distance / height | \|b_y − a_y\| | |
| Diagonal | 3D distance labelled diagonal when both horizontal and vertical components exceed tolerance | |
| Length / width / depth | Extents of an element along its own axes (wall axis, object OBB axes) | Object dims from OBB; wall length per-side (interior/exterior/axis) is explicit |
| Thickness | Distance between two opposing, near-parallel fitted planes | Only `observed` when both faces were captured; else flagged `assumed` |
| Point-to-plane | \|n·p − d\| with unit n | |
| Plane-to-plane | If angle(n1,n2) ≤ τ (default 1°): mean distance of plane-1 inlier hull samples to plane-2; else report angle + min/max distance and warn | Never report a single "distance" between non-parallel planes without the warning |
| Perimeter | Σ‖v(i+1) − v(i)‖ over a closed polygon | |
| Area (planar polygon) | ½‖Σ v(i) × v(i+1)‖ (Newell) | Holes subtracted |
| Floor area | Space boundary polygon area (net) | Variants: net, gross (to wall axes/exterior), per-standard rules applied in reporting layer |
| Wall area | Gross = length × height (or face polygon); net = gross − Σ hosted openings | Per side |
| Ceiling area | Planar area of ceiling polygon(s); sloped = true surface area, plus projected area | |
| Surface area (mesh) | Σ triangle areas in selected region | Sensitive to mesh noise; flagged `visual` |
| Volume (space) | Prism: floor area × height; sloped ceilings: integrate per ceiling plane over floor polygon | |
| Volume (closed mesh) | Σ signed tetrahedra (divergence theorem); requires watertight check | Warn if not watertight |
| Angle | acos(clamp(û·v̂)) between lines; between planes via normals | |
| Inclination / slope | Angle from horizontal: atan2(\|Δy\|, ‖Δxz‖); also % = 100·rise/run; ratio rise:run | |
| Elevation | p_y − level.elevation (or − site datum) | Datum configurable |
| Clearance | Minimum distance between two element sets (BVH nearest-pair); optional direction-constrained ray clearance | e.g. door swing clearance, appliance clearance |
| Offset | Perpendicular distance from point/line to a reference line or plane, signed | |
| Circumference / diameter / radius | From circle fit; circumference = 2πr | Residual reported |

Composite **auto-measurements** generated after a scan (configurable per workflow template): room
L×W (bounding along principal axes), net floor area, perimeter, ceiling height (min/max/mean over ceiling
plane samples, not a single tap), wall lengths per side, opening widths/heights/sill heights, door swing,
stair rise/run, object W×D×H.

## 5. Uncertainty model

Uncertainty is reported as expanded uncertainty **U95 (k = 2)** when estimable, else `null` with reason.

1. **Point σ from depth.** σ_depth(r, θ, c) = (a + b·r²) / cos θ · f(c), where r = range, θ = incidence angle,
   c = ARKit confidence (0–2). Coefficients **a, b, f(c) are placeholders until calibrated per device class**
   by the validation plan; until then the UI labels uncertainty "estimated (uncalibrated model)".
2. **Temporal averaging.** Live AR points use a robust median of the last N raycasts (default N = 15 frames) and
   report the spread (MAD) as an additional σ component; the reticle shows "stable" only below a threshold.
3. **Plane fits.** Covariance from the least-squares normal equations; σ of a point on the plane combines
   σ_n and σ_d. Planes with insufficient inliers or residual RMS above threshold cannot be used as snap targets
   for `geometry_derived` results.
4. **Propagation.** First-order (Jacobian) propagation: σ_f² = J Σ Jᵀ. Distance: σ_L² ≈ û·(Σ_a + Σ_b)·û.
   Polygon area: Jacobian of Newell area w.r.t. vertices. Volume: area and height terms.
5. **Systematic error.** Scale bias and drift are not captured by per-point σ. They are measured empirically
   per device class (validation plan) and, if significant, added as a length-proportional term:
   U95_total = √(U95_random² + (k_s · L)²).
6. **Laser verification.** When a laser reading exists, `delta = reference − value` is stored and shown;
   the user may choose to *adopt* the reference value (sourceClass becomes `external_device`, original kept in history).

## 6. Snapping

Candidate generation within a screen-space radius (default 24 pt) and world radius (default 5 cm), ranked:

1. ASG corners (plane–plane–plane intersections) and wall junctions
2. ASG edges (plane–plane intersections, wall axes, opening jambs/heads/sills)
3. Mesh feature edges (dihedral angle > 30°) and mesh vertices
4. ASG planes / mesh surfaces (point-on-surface)
5. Axis constraints: lock to site X/Z, vertical (gravity), perpendicular/parallel to a picked edge, wall normal

Haptic + visual feedback per snap kind; holding a modifier (or toolbar toggle) disables snapping. Snaps are
recorded in the measurement input (`snap.kind`, `elementIds`) so the measurement follows the element when it
is edited.

## 7. Modes

| Mode | Input | Live? | Output |
|---|---|---|---|
| **Live during Smart Scan** | ARKit/RoomPlan updates | Yes; throttled to 10 Hz label updates | Auto-dimensions on walls/openings/objects as overlays; persisted on finish |
| **Quick Measure** | AR raycasts; no RoomPlan; no full scan required | Yes | Point/line/polyline/area/angle/height measurements saved to a project or "Inbox"; optional photo snapshot with overlay |
| **Measure in 3D (post-scan)** | Stored mesh + ASG + depth frames | n/a | Any kind in §4; works offline on iPhone/iPad and in the web 3D viewer |
| **Plan / elevation / section** | ASG 2D projections | n/a | Dimension strings; associative to elements |
| **Point cloud viewer** | Fused depth points | n/a | Point-to-point, point-to-plane (plane fitted on the fly from a lasso selection) |
| **External device** | BLE laser meter reading | Yes | Attach to a selected measurement/element as verification or as the value |

Users can toggle which auto-measurement kinds are displayed (per workflow template and per view).

## 8. Units and formatting

Supported display units: mm, cm, m, in, decimal ft, ft-in with fractional inches (1/2…1/64), m², ft², yd²,
m³, ft³, yd³, degrees, % slope, rise:run (e.g. 4:12). Formatting rules:

* Fractions reduce (6/16 → 3/8) and round to the user's denominator **but never finer than U95 supports**
  unless overridden.
* Area/volume in imperial derive from SI values (no compounding of rounded linear values).
* Locale-aware decimal separators; architectural ft-in format `12' 4 3/8"`.
* Exports carry SI values plus a unit declaration; imperial exports convert once at write time.

## 9. Implementation plan and cross-platform consistency

The same math must run on iOS (live + offline), on the web dashboard (remote measurement) and on the
server (auto-dimensions, reports, takeoffs, exports). Three independent implementations would drift.

**Recommendation (decision D-005, pending review):** a single **measurement & geometry core** written in a
portable language with deterministic floating-point behaviour, compiled to:

* iOS/iPadOS: XCFramework (Swift bindings)
* Web: WebAssembly (TypeScript bindings)
* Server: native library with Python bindings

Rust is the leading candidate (UniFFI/Swift, wasm-bindgen, PyO3; MIT/Apache-licensed ecosystem). A time-boxed
spike in M1 must confirm build size, Swift interop ergonomics and bit-identical results across targets.
**Fallback:** Swift core + TypeScript port, both validated by a shared **golden test vector suite**
(`tests/measure-vectors/*.json`: inputs → expected value and U95, tolerance 1e-9 m). The golden suite is
required in either case.

Live AR raycasting, rendering and gesture handling stay native (Swift/RealityKit; Three.js on web); only the
math is shared.

## 10. Testing

* Unit tests per formula with analytic cases (unit square, 3-4-5 triangle, known circle, tilted planes).
* Property-based tests (random rigid transforms must not change lengths/areas/angles; unit round-trips).
* Golden vectors shared across platforms (§9).
* Synthetic scans: rendered depth of known CAD rooms with modelled noise → expected dimensions.
* **Physical validation** (devices × rooms × instruments) — the only source for accuracy claims; see
  `docs/testing/validation-plan.md`. Simulator results are never reported as accuracy evidence.

## 11. Existing code to reuse

* Bundle poses, intrinsics, depth + confidence frames and per-face mesh classes (`house-capture/5`) already
  provide everything needed for post-scan measurement and uncertainty.
* `.agents/skills/scan-to-threejs/scripts/measure_scan.mjs`, `mesh_probe.py`, `ortho.py` are agent-workflow
  helpers; useful as references for parsing but not part of the production engine.
