# Validation plan

Status: **Proposal for founder review** · Last updated: 2026-12-12

This plan defines how every claim Archisign makes gets evidence. Claims cover measurement accuracy, export
compatibility, integration behaviour, security and performance. A claim without a passing record here is not
made in the product, the documentation or marketing.

**Evidence classes.** Every test result is tagged with one of these:

| Tag | Meaning | Can support |
|---|---|---|
| `unit` | Automated test of code in isolation | Correctness of formulas and logic |
| `synthetic` | Pipeline run on rendered or simulated data with known ground truth | Algorithm behaviour, regressions |
| `simulator` | iOS Simulator run | UI, persistence, logic. **Never** scanning, tracking or accuracy |
| `device` | Physical iPhone or iPad run (model + iOS recorded) | Capture, performance, thermal, AR UX |
| `field` | Physical device in a real space against reference instruments | **Accuracy claims** |
| `target-app` | Export opened in the licensed target application (version recorded) | **Compatibility claims** |
| `sandbox` | Integration exercised against the vendor's sandbox or test tenant | Integration claims |

## 1. Measurement accuracy (P0)

The full protocol is in `docs/research/measurement-accuracy.md` §5. In summary:

* **Ground truth.** Primary is a total station or registered TLS. Secondary is a calibrated laser meter and a
  steel tape. Reference uncertainty must be no more than ¼ of the tolerance under test.
* **Sites.** T1 bathroom with mirror and glass, T2 kitchen, T3 large open room, T4 multi-room storey,
  T5 stairs and two storeys, T6 exterior facade, T7 sloped ceiling, T8 curved wall.
* **Devices.** At least a current iPhone Pro, an older (two or more years) iPhone Pro, and a LiDAR iPad Pro. A non-LiDAR device covers the
  "unsupported" behaviour.
* **Design.** 3 operators × 3 captures per site per device. Several capture modes. Controlled variables recorded.
* **Metrics per cell.** Bias, median |e|, RMSE, P95 |e|, max |e|, error vs length fit, repeatability and
  reproducibility, and **coverage of the displayed U95**.
* **Sample size.** At least 60 independent measurements per reported cell.
* **Proposed thresholds** (founder sign-off needed, question Q8):

| Tier | Scope | Pass |
|---|---|---|
| A | Single room, spans ≤ 5 m | median ≤ 10 mm; P95 ≤ max(25 mm, 1 %); \|bias\| ≤ 5 mm; U95 coverage ≥ 90 % |
| B | Multi-room storey | P95 ≤ 1 % L + 20 mm; storey area P95 ≤ 2 %; \|bias\| ≤ 0.3 % |
| C | Exterior / whole-house finished area | Report only. No claim until compared with professional measurements on ≥ 10 houses |

* **On failure.** Widen the displayed uncertainty for that scenario, using measured P95, or block the "engineering"
  label. Never hide the result.
* **Cadence.** A baseline in M1. A rerun whenever the capture engine, the measurement core, the uncertainty model or
  the pipeline changes, and on each major iOS release. Results are stored as versioned JSON records
  (`validation/accuracy/<study-id>/`), per the reporting format in the research doc.

### 1.1 Measurement-core correctness

* Unit tests per formula on analytic fixtures: unit square, 3-4-5 triangle, tilted planes, circle fits, sloped
  ceilings.
* Property-based tests: invariance under rigid transforms, unit round-trip, and area additivity.
* **Golden vectors** in `tests/measure-vectors/*.json`, shared by iOS, web (WASM) and server. Tolerance is 1e-9 m for
  geometry, plus an exact match of formatted display strings per locale.
* Uncertainty propagation checked against Monte Carlo simulation (10⁵ samples) for each measurement kind.
  Analytic U95 must fall within 5 % of the Monte Carlo result, or the case is flagged.

### 1.2 Reconstruction quality

* A synthetic room corpus with known CAD ground truth: rendered depth and photos with LiDAR noise and drift
  models. Metrics are wall-plane position and angle error, thickness error, opening size error, and room area error.
* A frozen regression corpus of consented real bundles. CI runs pipeline stages S2/S5/S6 and diffs metrics against
  stored baselines (`reconstruction-pipeline.md`).
* Registration QA covers residuals, overlap and wall-direction diversity. The existing `SurfaceIndex` check is reused.

## 2. Capture engine

| Area | Tests | Evidence |
|---|---|---|
| Data integrity | Kill the app at random points during capture → the bundle stays readable and at most the in-progress room is lost; atomic-write unit tests | `simulator` + `device` |
| Existing self-tests | `-selftest` suite migrated to XCTest and run in CI | `simulator` |
| Tracking recovery | Scripted interruptions (backgrounding, covering the camera, fast motion) | `device` |
| Thermal/memory | 20-minute capture on each device; record throttling events, memory peaks and frame age | `device` |
| RoomPlan/ARKit coexistence | `-diag` probe on every iOS beta (the configuration mutation is undocumented) | `device` |
| Capability gating | Every feature on a LiDAR device, a non-LiDAR device and an unsupported device | `device` |

## 3. Export compatibility

Each format and target app pair gets a validation record containing the app and version, OS, test file IDs,
a checklist result and screenshots.

| Check | Description |
|---|---|
| Opens | The file opens without errors or repair prompts |
| Geometry | Wall positions and opening sizes are within 1 mm of ASG values, checked with the app's measure tool on 10 sample dimensions |
| Units | Units are declared and interpreted correctly (mm, m, in, ft) |
| Dimensions | Dimension entities are present and associative where the format supports it |
| Semantics | Element types are preserved, e.g. IFC walls, doors, windows and spaces. We note whether they are native, editable or reference-only |
| Layers/levels | Layer and level names follow the template |
| Round-trip | Where supported, export from the target app back to IFC or DXF and compare with the ASG |

Target apps for the MVP formats:
- AutoCAD / AutoCAD LT for DXF
- 2020 Design Flex (Windows) for DXF/DWG import
- Revit, Archicad and Vectorworks for IFC4
- SketchUp for DAE/OBJ/IFC
- Blender and three.js for glTF
- AR Quick Look on device for USDZ
- open IFC viewers, which give quick checks only and do not count for compatibility claims

Licences and machines are a founder decision (Q4). Validation is repeated when the adapter version changes or
the target app ships a major version.

## 4. Backend and web (from M4)

* Tenant isolation: automated tests that attempt cross-org access on every endpoint and through RLS directly.
  These must fail closed.
* Resumable upload chaos tests: network drops, app kills, duplicate parts, out-of-order commits.
* Op-log sync: randomized concurrent edit sequences → converged state, or explicit conflicts. Nothing is lost silently.
* Job system: retries, idempotency, cancellation and checkpoint resume under injected failures.
* Load tests at 10× the expected peak for the API and upload commit paths.
* Web measurement results must equal iOS on the golden vectors.

## 5. Integrations (from M4/M8)

Contract tests against vendor sandboxes cover auth (including refresh), create and update, attachments, webhooks
(signature verification), rate-limit handling and idempotent retries. An integration is listed in the marketplace
only after its sandbox suite and one pilot customer pass.

## 6. Security and privacy

* CI: secret scanning, dependency vulnerability scanning, licence allow-list checks, and `tools/audit-public.py`.
* Pre-launch: an external penetration test of the API, web and admin, plus a mobile app security review.
* Privacy: verify that the app sends no network traffic before consent, account deletion works end to end, data
  export is complete, AI processing honours consent flags, and the Privacy Manifest is accurate.

## 7. Usability and accessibility

* Moderated tests with 5–8 users per primary segment on real jobs: first scan, Quick Measure, editing the plan,
  and exporting.
* VoiceOver reads every measurement with its value, unit, source and uncertainty. Dynamic Type works up to the largest
  accessibility size. Contrast meets WCAG AA in both modes.

## 8. Reporting rules

* Test reports state the evidence class. A `simulator` pass is never reported as device or field validation.
* Failed tests are reported and tracked; they are never skipped or suppressed to make a build green.
* Accuracy and compatibility statements in the UI, docs and marketing cite the validation record ID.

## 9. Traceability

Requirement IDs (`docs/product/feature-matrix.md`) map to acceptance tests here. Each test ID uses the form
`VAL-<area>-<n>`. The traceability matrix in `docs/product/feature-matrix.md` links competitor feature → requirement →
roadmap task → validation test.
