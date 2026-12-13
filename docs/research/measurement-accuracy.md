# Measurement accuracy: evidence, standards, validation and uncertainty

Status: **Research input for M0** · Priority: **P0** · Compiled 2026-12-12
Related: `../architecture/measurement-engine.md`, `../architecture/spatial-data-model.md`, `3d-reconstruction.md`

> **Rule for this document.** Every factual claim carries a source ID `[Sn]`. The source table (§9) gives
> the URL/DOI, what we actually read (full text, abstract only, or a secondary summary) and the date
> verified (2026-12-12). Formulas in §7 are standard first-order error propagation; they are derived
> here, not quoted. Proposed thresholds in §6 are **our proposals**, not results from the literature.

---

## 1. Summary (read this first)

- **Short-range, single-room work with careful capture:** peer-reviewed tests of Apple LiDAR
  (iPad Pro 2020/2021, iPhone 12 Pro) report roughly **1–2.5 cm** absolute error on room-scale
  dimensions and control points, often **under 1 %** of length. Examples: room dimensions in a
  4.8 × 3.3 × 3.0 m room were within 0–25 mm (all < 1 %) [S3]; RMS on checkpoints was below 2 cm [S4];
  objects larger than 10 cm were within about ±1 cm [S1].
- **Multi-room, corridors and long trajectories:** error is dominated by **pose drift**, not by the
  depth sensor. Reported results include check lines off by 0.6–6.3 % and **1.7 m over ~60 m** [S3];
  a 10 cm partition wall that appeared as two surfaces ~40 cm apart when the loop was not closed
  globally [S2]; cross-wall distance RMSE of 92–255 mm for four of five apps in an 11 × 11 m room [S7].
- **App and pipeline matter as much as the sensor.** The same iPhone 12 Pro produced target RMSE from
  49.8 mm to 216.2 mm depending on the app [S7]. Apps with loop closure (and markers) did best on
  medium-sized areas [S6].
- **RoomPlan:** we found **no peer-reviewed study of RoomPlan's dimensional accuracy** against a total
  station or TLS. Apple publishes detection precision and recall but no dimensional tolerance [S16].
  One 2026 conference paper compares a RoomPlan-based app with TLS scan-to-BIM. Its abstract reports a
  space 3D-IoU of up to 0.93 and names wall-thickness and drift limitations, but gives no centimetre
  figures [S12].
- **Newest hardware:** we found no peer-reviewed accuracy data for LiDAR devices newer than the iPhone
  14 Pro [S9]. Most studies use 2020–2021 devices [S1–S8]. Accuracy on current devices therefore
  **Requires physical-device testing**.
- **Standards:** ANSI Z765-2021 requires the measurement resolution to be the nearest inch or 0.1 ft
  (0.01 m in SI), with totals reported to the nearest whole ft² (0.1 m²) [S23]. A resolution rule is
  not an accuracy guarantee. For detached houses, ANSI measures to the **exterior** finished surface
  [S23]. An interior-only LiDAR scan cannot observe that surface, so wall thickness must be inferred
  and the method declared. **We must not claim compliance with ANSI, IPMS, BOMA or RICS** until a
  validation study (§5) and a professional review support it.

---

## 2. Independent and peer-reviewed evidence

### 2.1 Study table

| # | Study | Device / app | Ground truth | Scene and sample | Reported error (as published) | Range, drift and conditions |
|---|---|---|---|---|---|---|
| S1 | Luetzenburg, Kroon & Bjørk 2021, *Sci Rep* | iPad Pro 2020, iPhone 12 Pro; 3d Scanner App, EveryPoint | Measuring stick for boxes; UAV RTK SfM-MVS with 20 GCPs for the cliff; M3C2 | 14 boxes (5 scanned 5–7×); coastal cliff ~130 × 15 × 10 m | Objects > 10 cm: about ±1 cm; precision falls below 10 cm. Cliff: M3C2 mean −0.11 m, SD 0.68, RMS 0.69; 80 % of points < 15 cm, 92 % < 30 cm | Range up to 5 m; density 7,225 pts/m² at 25 cm vs 150 pts/m² at 250 cm; the exported points are sampled from the ARKit mesh, not raw LiDAR |
| S2 | Díaz-Vilariño et al. 2022, ISPRS Archives | iPad Pro (4th gen), 3D Scanner App | FARO Focus X330 TLS; Revit model | 2 rooms plus corridor (indoor); building entrances (outdoor) | Plane-fit RMSE 0.53 cm over 737,008 pts on 6 planes (TLS 0.28 cm). Room 2 walls distorted: a 10 cm wall appeared as surfaces ~40 cm apart | No global loop closure, so Room 2 (scanned last) had larger errors than Room 1 |
| S3 | Teo & Yang 2023, *Dev. Built Env.* 14:100169 | iPad Pro; 3D Scanner App, RTAB-Map; static and handheld | Leica DISTO D810 (1 mm), Leica RTC360 TLS (1.9 mm @ 10 m), GeoSLAM ZEB Horizon | Flat targets at 0.5–5 m; 7 target colours; meeting room 4.8 × 3.3 × 3.0 m (11 check lines); large area ~61 × 9.5 × 4.5 m (21 horizontal, 20 vertical lines) | Static: about 90 % of points within 1 mm of the fitted plane at < 1.5 m, 60 % at 4 m, 13 % at 5 m; plane SD < 2 mm before 4.5 m. Dynamic: mean C2C to GeoSLAM 3.9 cm (SD 5.5 cm); to RTC360 2.4 cm (SD 3.1 cm). Meeting room: errors 0–25 mm, all < 1 % (partly met GSA Level 2, ±13 mm). Large area: 0.6–6.3 % per line, 1.7 m on ~60 m lines | Error grows with range (sharply after 4.5 m) and with pose change; colour had no clear effect; recommends 1–1.5 m stand-off |
| S4 | Spreafico et al. 2021, ISPRS Archives | iPad Pro (2020) | FARO Focus3D X330; total-station GCP/CP (mean RMS < 1 cm) | Outdoor emergency stair; 5 GCPs, 4 CPs | iPad RMS on GCP/CP 1.4–1.9 cm (SD 0.6–0.8 cm); FARO 0.2–0.3 cm. ICP to TLS: RMS ~2 cm ± 3 cm | Judged suitable for 1:200 architectural rapid mapping (authors' conclusion) |
| S5 | Teppati Losè et al. 2022, *Remote Sens.* 14:4157 | iPad Pro, iPhone 12 Pro; SiteScape, EveryPoint, 3D Scanner App | FARO Focus3D X330 | Heritage objects and rooms; 5 check distances on Case A | SiteScape: > 80 % of points within 2 cm; check-distance residuals ≤ 2.4 cm. Other apps: up to 12 cm, worst on the longer distances | Systematic drift from scan start to end; iPad and iPhone sensors behaved the same (both emit 576 points) |
| S6 | Treccani, Adami & Fregonese 2024, ISPRS Archives | 11″ iPad Pro (2nd gen); Dot3D, Polycam, 3D Scanner App, RTAB-Map, Scaniverse | Leica RTC360 TLS | Indoor corridor with rooms; outdoor street; closed-loop vs zigzag paths | Best cases: C2C mean 0.04–0.07 m (SD 0.04–0.08 m). Errors ranged from a few cm to several tens of cm; local deviations up to about 4× the mean | Apps with loop closure (plus markers) were best on medium areas; largest errors on curved or flat, featureless geometry |
| S7 | Abdelghany, Lichti, Dawson & Jabari 2026, ISPRS Archives | iPhone 12 Pro; Polycam, PIX4Dcatch, KIRI Engine, Modelar, UC3D (research prototype) | Trimble X9 TLS (253 coded targets, < 1 mm); GeoSLAM ZEB Horizon outdoors | 11.0 × 11.25 m calibration room, 3 scans per app; 2 log cabins | Target RMSE₃D 49.8 mm (UC3D), 96.7 (Polycam), 103.4 (PIX4Dcatch), 194.2 (KIRI), 216.2 (Modelar); P95 93–322 mm. Within-surface distance RMSE 33.5–55.5 mm; cross-wall 36.8–254.5 mm; negative mean bias (shrinkage) of up to −207.8 mm for some apps | Local surfaces are preserved better than inter-surface spacing, which the authors attribute to SLAM drift. Repeatability differs by app |
| S8 | Łabędź et al. 2022, *Sensors* 22:8504 | iPad Pro 12.9″, Scaniverse | Konica-Minolta / Creaform scanners; CAD from rangefinder and tape (1 cm); facade FLS | Figurine, bust, hallway 6.9 × 5.25 × 2.75 m, facade | Hallway: median 4.2 cm (Q1 2.0, Q3 6.6). Facade: median 2.9 cm. Unsuitable for fine detail (figurine median 1.68 mm vs 0.16 mm for photogrammetry) | 5 m range limited facade coverage; the paper's IQR values are internally inconsistent (noted by us) |
| S9 | Hou et al. 2024, *Sensors* 24:1062 | iPhone 14 Pro (PIX4Dcatch, 3D Scanner) vs HoloLens 2 | Z+F Imager 5016 TLS | ~30 m corridor; 5 runs × 4 strategies | C2C Gaussian mean 3.0–5.2 cm (SD 3.2–4.9 cm) for the iPhone | Round trips sometimes drifted badly with no loop closure. **Newest device with peer-reviewed data that we found** |
| S10 | Kuçak, Yakar & Bilgi 2026, ISPRS Archives | iPad Pro, SiteScape | Leica P40 TLS | Mosque (heritage) | The authors could not do a robust iPad accuracy study because of low point-cloud resolution; they report TLS 0.029 m RMS and ICP fusion RMSE 0.007–0.025 m | Positions the iPad as a completeness supplement to TLS |
| S11 | Nuha et al. 2026, *Geodesy & Cartography* 52(S1) | iPhone (model not stated in abstract) | Leica BLK360 TLS | Indoor rooms (sample size not in abstract) | Paired dimensional RMSE 0.182 m; ICP residuals 0.025–0.043 m; Wilcoxon test showed no significant difference at 95 % | **Abstract only** |
| S12 | Ersöz & Bosché 2026, ISARC | Mobile LiDAR app built on **RoomPlan** | TLS-based scan-to-BIM | Residential and office buildings | Space 3D-IoU "reaching 0.93" (maximum only); time 0.1 vs 3.5 min/m²; limits in wall thickness and positional drift | **Abstract only**: no cm-level numbers |
| S13 | Abdel-Majeed et al. 2024, *HBRC Journal* | iPad Pro 2021 (per search snippet) | Trimble TX8 (per search snippet) | Indoor | A search snippet said accuracy fell to about ±30 cm for features longer than 4 m and that static capture beat moving capture. **Not verified**: the publisher returned 403 | Treat as unverified |
| S14 | Vogt, Rips & Emmelmann 2021, *Technologies* 9:25 | iPad Pro 2020 LiDAR and TrueDepth | Artec Space Spider; GOM Inspect | Lego bricks | Industrial scanner more accurate; LiDAR impractical for very small objects (secondary summary in S2) | Full text not read |
| S15 | Tavani et al. 2022, *Earth-Sci. Rev.* 227:103969 | iPhone 12 Pro | Field tools | Geology | No figures retrieved; describes LiDAR as useful for casual outcrop sharing | Full text not read |

### 2.2 Patterns across studies

1. **Range.** Per-point noise is small at 1–1.5 m and rises sharply past about 4.5 m. The sensor's
   practical maximum is about 5 m [S1][S3][S8].
2. **Drift dominates at room-to-house scale.** Within-surface error is smaller than cross-surface
   error [S7]. Error grows with check-line length and pose change [S3]. Missing loop closure produced
   decimetre wall errors [S2][S9]. Loop closure with markers was the best mitigation [S6].
3. **Bias is common, not just noise.** Several apps showed systematic shrinkage of up to about −0.2 m
   on cross-wall distances [S7]. A validation must therefore report the mean signed error, not only
   RMSE.
4. **Software changes results by 2–4×** on identical hardware [S6][S7]. Our own pipeline must be
   validated; vendor or third-party app results do not transfer to it.
5. **Colour of the target** had no clear effect in the static test [S3]. Reflective or absorbing
   surfaces, mirrors, glass and high ceilings are named by Apple as hard cases [S17][S19].

### 2.3 What is NOT known (gaps)

- No peer-reviewed RoomPlan dimensional-accuracy study with published error statistics (cm, %, P95)
  [S12][S16].
- No independent accuracy data for iPhone 15/16/17 Pro or for 2024+ iPad Pro LiDAR. The newest
  device in our evidence is the iPhone 14 Pro [S9]. Apple publishes no LiDAR accuracy specification;
  its Measure-app support page describes measurements only as approximate (secondary summary) [S21].
- No peer-reviewed study of the **Apple Measure app** against calibrated references. Only press and
  forum tests exist [S21].
- No study reports **whole-house area (ft²/m²) error** from Apple LiDAR against an ANSI- or
  IPMS-conformant manual survey.
- No study isolates the error from **RoomPlan's parametric simplification** (straight or polygon walls,
  wall thickness inference) separately from sensor and drift error.
- Stairs, exterior facades beyond 5 m, and ceilings above about 3.6 m are under-studied. RoomPlan's
  network was designed for rooms up to 15 × 15 m and 3.6 m high [S16].

---

## 3. Vendor accuracy claims (not independent validation)

None of the claims below states the test method, sample size, statistic (mean, typical or worst
case) or an independent tester. Treat them as marketing until they are replicated.

| Vendor | Claim (paraphrased; short quotes) | Basis disclosed | Source |
|---|---|---|---|
| Polycam (floor plans, LiDAR iPhone/iPad Pro 2021+) | "about 0.5 in" on standard interiors; advises checking dimensions on site | None | [S29a] |
| Twindo (formerly Canvas) | Most CAD measurements within 1–2 % of manual checks; "up to 99% accurate"; dimensions under 1 ft can exceed 2 %; wall thickness is inferred | Field case studies, no data | [S29b] |
| CubiCasa | Average accuracy "tested to be 95-97%"; GLA plans said to follow ANSI Z765 | No tester or method named | [S29c] |
| magicplan | No numeric accuracy claim on its homepage | — | [S29d] |
| RoomScan Pro (Locometric) | No numeric claim on its homepage ("simple & accurate") | — | [S29e] |
| Matterport Pro3 (dedicated LiDAR camera, not an iPhone) | "+/- 20mm @ 10m" spec-sheet figure | Spec sheet | [S29f] |
| Appraiser-chapter slide (third-party, unsourced) | About 5 % average single-measurement error for Matterport, Hover and MagicPlan; about 2.5 % for CubiCasa | No source cited in the slide | [S23] |

**Implication for Archisign:** we must not quote vendor figures as evidence for our own pipeline. Any
public accuracy claim must come from our own validation (§5) and state the device, conditions,
statistic and sample size.

---

## 4. Error sources and how each enters our pipeline

| Source | Mechanism | Evidence | Mitigation and measurement hook |
|---|---|---|---|
| Range | Noise rises with distance; sharp degradation past ~4.5 m; max ~5 m | [S1][S3] | Drop depth beyond a cutoff (proposed 3.5–4 m for engineering geometry); store range per observation; coach the user toward 1–1.5 m stand-off |
| Sparse emitter, densified depth | The sensor emits a 576-point (24 × 24) pattern [S5][S6]. The ARKit depth map (256 × 192 in our capture format [S22]) is produced by fusing LiDAR with RGB using ML [S19] | [S5][S19][S22] | Treat neighbouring depth pixels as **correlated**; do not divide by √N for every pixel (§7.2). Keep the per-pixel confidence map (low/medium/high) [S20] and weight or filter by it |
| Incidence angle, reflectivity, glass and mirrors | Grazing angles and specular or absorbing surfaces reduce accuracy; mirrors and glass are named failure cases | [S17][S19] | Filter low-confidence pixels; flag glazed walls; require manual confirmation for openings with glass |
| Pose drift over long trajectories | VIO drift accumulates; inter-surface spacing degrades; decimetre-to-metre errors on long paths | [S2][S3][S6][S7][S9] | Loop closure, per-room capture, relocalization, server-side pose-graph refinement; propagate a drift term (§7.4) |
| Loop closure absent or wrong | Unclosed loops leave walls doubled or offset; a wrong closure can bend geometry | [S2][S6][S9] | Detect duplicate parallel surfaces; validate closures by ICP fitness and inlier RMSE (see `3d-reconstruction.md`) |
| RoomPlan wall fitting | Walls are predicted as 2D lines in plan, lifted to 3D by an estimated height; 3 cm × 3 cm × 30 cm voxel grid; polygons and curves added in iOS 17; wall thickness is inferred | [S16][S18][S12] | Treat RoomPlan walls as **proposals**; re-fit planes to raw depth points and report residuals; never treat RoomPlan's `confidence` as dimensional uncertainty (it is a classification certainty [S20]) |
| Mesh smoothing and decimation | ARKit meshes, and TSDF fusion as a weighted average, smooth corners and thin features | [S1][S8] (exported points sampled from mesh; fine detail lost) | Measure engineering values from fitted primitives, not mesh vertices; tag mesh raycasts as `visual` class |
| Depth resolution and point density | 256 × 192 depth; density falls with range (7,225 → 150 pts/m² from 25 → 250 cm) | [S1][S22] | Edge and corner locations come from plane intersections, not single-pixel edges |
| Scale or bias | Systematic shrinkage observed in several apps | [S7] | Validation must estimate bias per device and app version; do not apply corrections until they are characterised |
| User technique | Paths, speed and stand-off change results by large factors | [S6][S7][S3] | In-app guidance; record trajectory length, speed and tracking-state metadata as QA inputs |

---

## 5. Physical validation protocol (proposal)

Goal: produce defensible, versioned accuracy statements for **our** pipeline (device × OS × app
version × capture mode × geometry method). Until this exists, every capability that depends on
absolute accuracy is classed **Requires physical-device testing**.

### 5.1 Ground truth

- **Primary:** a total station or a survey-grade TLS registered to targets. For reference, the
  instruments used in the literature include the Leica RTC360 (1.9 mm @ 10 m) [S3], Trimble X9
  (2.5 mm @ 50 m, < 1 mm target precision) [S7] and FARO Focus X330 [S2][S4].
- **Secondary (point-to-point checks):** a calibrated laser distance meter such as the Leica DISTO
  D810 (1 mm range accuracy, as used in [S3]) and a calibrated steel tape for short spans.
- **Rule of thumb (ours):** reference uncertainty at most 1/4 of the tolerance being tested. For a
  ±10 mm tolerance, the reference must be within ±2.5 mm.
- **Targets:** coded or checkerboard targets on every wall at 2–3 heights, plus floor and ceiling
  targets, as in the 253-target design of [S7]. Targets must be removable or masked so they do not
  help our pipeline unless "marker-assisted mode" is the thing being tested [S6].

### 5.2 Test-site set

| ID | Space | Why |
|---|---|---|
| T1 | Small bathroom (< 6 m²) with mirror and glass shower | Short range; specular failure cases [S17] |
| T2 | Kitchen with cabinets, appliances and recessed elements | Clutter and occlusion; RoomPlan recessed-element support [S18] |
| T3 | Large open room (> 8 m span, ceiling > 3 m) | Range > 5 m; ceiling-height limits [S16][S17] |
| T4 | Multi-room single floor (3–6 rooms with a corridor) | Drift, loop closure, wall-thickness inference [S2][S12] |
| T5 | Stairs plus a two-storey connection | ANSI stair and opening rules [S23]; multi-floor merging |
| T6 | Exterior facade (detached house) | ANSI exterior-dimension method [S23]; range > 5 m |
| T7 | Sloped or attic ceiling | ANSI 5 ft / 7 ft rules [S23] |
| T8 | Curved or non-orthogonal wall | RoomPlan curve and polygon support [S18] |

### 5.3 Device matrix

At least one device per LiDAR generation available to the team. Minimum: one iPhone Pro (current
generation), one iPhone Pro from two or more years earlier, and one LiDAR iPad Pro. Record the model,
iOS version, app build, thermal state and battery. A non-LiDAR device is included only for
"unsupported" behaviour tests.

### 5.4 Capture design

- 3 operators (expert, trained, novice) × 3 independent captures per site per device. This follows
  the three-repeat design of [S7] and adds reproducibility across operators.
- Capture modes: RoomPlan-guided; free-scan (depth plus mesh); marker-assisted; closed-loop vs open path [S6].
- Controlled variables recorded: lighting (lux), path length, duration, max range used, tracking-state
  interruptions and relocalizations.

### 5.5 Measurands

Wall-to-wall distances (parallel faces), wall lengths, ceiling heights (several points per room),
opening widths and heights, sill heights, room areas, floor area per storey, perimeter, room volume,
inter-wall angles, stair rise and run, and the 3D positions of targets.

### 5.6 Metrics (per cell = device × site × mode × measurand class)

- Signed error e = measured − reference; absolute |e|; relative e / reference.
- Mean signed error (**bias**), median |e|, RMSE, **P95 |e|**, max |e|, SD.
- Error vs reference length (fit e = a + b·L, to separate a constant term from a scale or drift term).
- Repeatability (within operator) and reproducibility (across operators), as SDs.
- **Uncertainty calibration:** the fraction of cases where |e| ≤ U (U is the expanded uncertainty the
  app displayed). The target is 95 % ± sampling error for k = 2 (see §7).

### 5.7 Sample size

- To claim, at about 95 % confidence, that at least 95 % of errors fall below a threshold, with a
  zero-failure (success-run) design, needs n ≥ 59 independent measurements, because 0.95⁵⁹ ≈ 0.048.
  With failures allowed, use the binomial bound. Our proposal is **≥ 60 independent measurements per
  reported cell**, drawn from at least 3 captures and at least 2 operators.
- Measurements of the same wall within one capture are not independent. Count captures as the unit
  for drift-dominated quantities, such as whole-floor area.

### 5.8 Proposed acceptance thresholds (our proposal, to be confirmed by data)

The evidence in §2 suggests that a careful single-room capture can approach about 1–2.5 cm [S3][S4],
while multi-room capture without strong loop closure can exceed 10 cm [S2][S7].

| Tier | Scope | Proposed pass criteria |
|---|---|---|
| A: single room ≤ 5 m spans | Wall-to-wall, heights, openings | median \|e\| ≤ 10 mm; P95 \|e\| ≤ 25 mm or 1 % (whichever is larger); \|bias\| ≤ 5 mm; coverage of displayed U ≥ 90 % |
| B: multi-room storey | Cross-room distances, storey area | P95 \|e\| ≤ 1 % of L + 20 mm; storey area P95 ≤ 2 %; \|bias\| ≤ 0.3 % |
| C: exterior and whole-house area | ANSI-style finished area | Report results only; **no claim** until compared against a professional ANSI measurement on ≥ 10 houses |
| Fail handling | Any cell that fails | The UI must show a wider U (from measured P95) or block "engineering" class for that scenario |

### 5.9 Reporting format

One machine-readable record per measurement, plus a summary per cell. Example:

```jsonc
{
  "studyId": "VAL-2027-01", "site": "T4", "device": "iPhone <model>", "ios": "<ver>",
  "appBuild": "<git sha>", "engineVersion": "<semver>", "mode": "roomplan_guided",
  "operator": "op2", "captureIdx": 3, "measurand": "wall_to_wall",
  "reference": { "value_m": 4.7651, "instrument": "total_station", "u_m": 0.0015 },
  "measured":  { "value_m": 4.7512, "U_m": 0.022, "k": 2, "method": "plane_fit_v1" },
  "error_m": -0.0139, "within_U": true,
  "context": { "pathLength_m": 38.2, "maxRange_m": 4.1, "relocalizations": 0, "loopClosed": true }
}
```

The summary table gives n, bias, median, RMSE, P95, max and coverage per cell. It is published with
raw data under `docs/testing/` (the validation plan) and versioned with the engine.

---

## 6. Measurement standards and what "compliance" would require

| Standard | What it covers | Key rules relevant to us | Source |
|---|---|---|---|
| **ANSI Z765-2021** (single-family square footage) | Detached and attached single-family houses | Measure to the nearest inch or 0.1 ft (0.01 m in SI); report finished area to the nearest whole ft² (0.1 m²). Detached houses are measured at the **exterior finished surface**. Ceilings must be ≥ 7 ft (2.13 m), or ≥ 6 ft 4 in (1.93 m) under beams and ducts. In sloped rooms, at least half the area must be ≥ 7 ft and areas < 5 ft (1.52 m) are excluded. Above-grade and below-grade must be reported separately. Garages and unfinished areas are excluded. Stair and opening rules apply. Methods other than direct measurement must be declared | [S23] (secondary: appraiser-chapter presentation quoting the standard; the standard itself is a paid document we have not read) |
| Fannie Mae appraisal requirement | Use of ANSI Z765-2021 for GLA | Required for appraisals with effective dates on or after 1 April 2022; Selling Guide B4-1.3-05 | [S24] (search summary only) |
| **IPMS** (International Property Measurement Standards) | Offices, residential; now "IPMS: All Buildings" (Jan 2023) | Residential IPMS 1 (external), IPMS 2 (internal dominant face), IPMS 3A/3B/3C (exclusive occupation) | [S25][S26] |
| **RICS** | UK and international practice | RICS Property Measurement 2nd ed. (2018) adopted IPMS for offices and residential. It is reported as archived in June 2025, with a new Code in development | [S25] (secondary) |
| **BOMA** | Office (ANSI/BOMA Z65.1, 2024 edition) and other building types | Rentable and usable area for commercial leasing; separate standards per building type; not a residential GLA standard | [S27] (search summary) |
| **USIBD LOA** | Level of Accuracy for building documentation | Tiered accuracy bands (v3.1, 2025, adds standard-deviation tolerances); full values need a free account, not retrieved | [S28] |
| **GSA BIM Guide tolerances** (as cited in [S3]) | Scan-vs-BIM levels | Level 1 ±51 mm; Level 2 ±13 mm | [S3] |

**What claiming compliance would require (our analysis):**

1. **Method conformance:** our app must implement the standard's rules: which faces to measure to,
   inclusions and exclusions, ceiling-height logic, and grade classification. This needs a licensed
   copy of the standard and expert review: **Requires professional human assistance**.
2. **Physical access:** an ANSI detached-house measurement uses exterior faces. An interior-only scan
   must infer wall thickness, and the method must be declared [S23].
3. **Classification inputs we cannot measure:** finished vs unfinished and above vs below grade need
   human judgement or input.
4. **Accuracy evidence:** the standard sets resolution, not an accuracy tolerance. A credible claim
   still needs the validation in §5 against professional measurements. For ceiling-height
   thresholds, values within ±U of 2.13 m, 1.93 m or 1.52 m must be shown as **indeterminate**,
   not silently classified.
5. **Language:** until then, UI and exports say "Measured with Archisign (method: …). Not certified
   to ANSI Z765/IPMS/BOMA." Saying "aligned with" or "follows" is also a claim. CubiCasa uses such
   wording [S29c]; we should avoid it without evidence.

---

## 7. Uncertainty model and propagation

Notation: u(x) = standard uncertainty (1σ); U = k·u is the expanded uncertainty (k = 2 for about 95 %
if errors are approximately normal). All values are in SI. These are first-order (linearised)
propagation formulas, the standard approach in metrology. Everything is computed deterministically
by the engine.

### 7.1 Components for a primitive measured from the scan

For any primitive (plane, line, point), the engine stores:

u²_total = u²_fit + u²_sensor(range, angle, confidence) + u²_drift(trajectory) + u²_model + u²_align

- **u_fit:** statistical uncertainty from the geometric fit (§7.2).
- **u_sensor:** a range-dependent floor from the validation study (§5). Until then, use a conservative
  prior built from the literature: about 2 mm SD at ≤ 4.5 m on flat targets in static capture
  [S3], growing past 4.5 m.
- **u_drift:** the pose-error term (§7.4). Usually dominant beyond a single room.
- **u_model:** extra uncertainty when the geometry was simplified (RoomPlan line walls, an assumed
  wall thickness or verticality). For an **inferred** wall thickness, use a wide prior until validated.
- **u_align:** for cross-session measurements, the registration uncertainty from ICP or pose-graph
  residuals.

### 7.2 Plane fit from depth points

Fit the plane n·x = d with a confidence-weighted least squares or RANSAC + refit (see
`3d-reconstruction.md`). Let r_i be point-to-plane residuals, σ_r their weighted RMS, N the inlier
count, and ρ the RMS in-plane distance of the inliers from their centroid.

- Offset (at the centroid): u(d) ≈ σ_r / √N_eff
- Normal (tilt, radians): u(θ_n) ≈ σ_r / (ρ · √N_eff)
- **N_eff, not N.** Depth pixels are densified from a 576-point emitter pattern and ML fusion
  [S5][S19], and errors within one frame and one pose are correlated. Proposed rule: N_eff = min(N,
  number of distinct frames × emitter-limited points per frame in the patch), and never let u(d)
  fall below u_sensor. Calibrate the rule in §5.
- An offset at a point p away from the centroid c adds the tilt term:
  u²(d_p) = u²(d) + (|p − c|·u(θ_n))².

### 7.3 Derived quantities

**Distance between two (near-)parallel planes,** L = d₂ − d₁ (normals aligned):

u²(L) = u²(d₁) + u²(d₂) − 2·cov(d₁, d₂) + u²_drift(1→2)

If both faces were observed in the same frames, the errors are positively correlated and the
covariance term reduces u(L). If they came from distant parts of the trajectory, the drift term
dominates. This is consistent with [S3]: distances within one frame were better.

**Point-to-point distance,** L = |p₂ − p₁|, with unit vector ê = (p₂ − p₁)/L:

u²(L) = êᵀ(Σ₁ + Σ₂ − Σ₁₂ − Σ₂₁)ê

**Rectangle area,** A = L·W:

u²(A) = W²u²(L) + L²u²(W) + 2LW·cov(L, W)

In relative terms (independent): (u(A)/A)² = (u(L)/L)² + (u(W)/W)². A 1 % error in each side gives
about 1.4 % in area if independent, and up to 2 % if fully correlated (for example, a global scale bias).

**Polygon area (shoelace),** A = ½ Σᵢ (xᵢ yᵢ₊₁ − xᵢ₊₁ yᵢ):

∂A/∂xᵢ = ½(yᵢ₊₁ − yᵢ₋₁), ∂A/∂yᵢ = ½(xᵢ₋₁ − xᵢ₊₁), and u²(A) = J Σ Jᵀ

Here J is the 1 × 2n gradient and Σ the 2n × 2n vertex covariance. Vertices come from wall-plane
intersections, so Σ is built from the plane covariances. Do not treat vertices as independent.

**Perimeter,** P = Σ ℓᵢ with ℓᵢ = |vᵢ₊₁ − vᵢ|: u²(P) = J_P Σ J_Pᵀ, where ∂ℓᵢ/∂vᵢ₊₁ = êᵢ and
∂ℓᵢ/∂vᵢ = −êᵢ.

**Volume (prismatic room),** V = A·h:

(u(V)/V)² = (u(A)/A)² + (u(h)/h)² + 2·cov(A, h)/(A·h)

For a non-flat ceiling, integrate per ceiling facet and sum, using J Σ Jᵀ.

**Angle between two planes,** θ = arccos(n₁·n₂):

u²(θ) ≈ u²(θ_n₁) + u²(θ_n₂) (normal tilt uncertainties in the plane spanned by the two normals)

For the wall angle in plan view, use the 2D line directions. A plan-line direction from a wall of
length ℓ with lateral endpoint uncertainties u_a and u_b gives u(φ) ≈ √(u_a² + u_b²)/ℓ.

**Threshold classification** (for example, ceiling height ≥ 2.13 m): report "meets", "fails" or
"indeterminate", with indeterminate when |h − 2.13| < U(h).

### 7.4 Drift term (empirical)

The literature shows error growing with path length and pose change [S3][S7]. Proposed model, with
parameters fitted from the validation data (§5.6 regression):

u_drift(1→2) = a + b·s₁₂, where s₁₂ is the trajectory length between the last observations of the
two primitives, reset at verified loop closures or relocalization.

Until it is calibrated, use conservative values, and show cross-room measurements as
**"provisional"** with a visibly wider U. The Teo & Yang large-area result (0.6–6.3 % per line,
~3 % on 60 m) [S3] shows that a slope of several percent is plausible without loop closure.

### 7.5 Manual and external measurements

A DISTO or tape reading entered by the user is stored as source `manual` with the instrument's stated
uncertainty (for example, 1 mm for the D810 class [S3]) plus a user-pointing term. When combined
with a scan value of the same measurand, use the inverse-variance weighted mean only if the two agree
within their combined U. Otherwise, flag a conflict and keep both. A silent merge is never allowed.

---

## 8. Capability classification

| Capability | Class | Basis |
|---|---|---|
| Room dimensions in a single room (≤ 5 m spans), shown with an uncertainty | **Requires physical-device testing** | Literature suggests about 1–2.5 cm is achievable [S3][S4], but our pipeline and devices are unvalidated |
| Live point-to-point measurement (Measure-app style) | **Requires physical-device testing** | No peer-reviewed Measure-app data [S21] |
| Multi-room or whole-floor dimensions | **Requires physical-device testing** (high risk) | Decimetre drift is documented [S2][S3][S7] |
| Per-measurement uncertainty from fit residuals, confidence and drift (§7) | **Verified and feasible** (computation); its **calibration** Requires physical-device testing | Deterministic math; depth confidence is available [S20]; calibration needs §5 |
| Ceiling-height classification against ANSI thresholds | **Requires physical-device testing** | Heights were within 0–6 mm in a small room [S3]; needs validation per site type |
| ANSI Z765 / IPMS / BOMA / RICS **compliance claims** | **Requires professional human assistance** (plus validation) | Method rules, exterior faces and grade classification [S23][S25] |
| Finished vs unfinished and above vs below grade classification | **Requires professional human assistance** | Human judgement; ML may only suggest |
| Wall thickness from an interior-only scan | **Experimental** | Inferred; vendors acknowledge this [S29b]; RoomPlan limitation [S12] |
| RoomPlan walls used directly as engineering geometry without re-fit | **Not currently feasible** (to claim accuracy) | No published dimensional accuracy [S16] |
| Measurements beyond ~5 m range in a single observation | **Not currently feasible** at engineering grade | Sensor limit [S1][S3] |
| Fine detail (< 10 cm features, mouldings) | **Not currently feasible** with LiDAR alone | [S1][S8]; photogrammetry may help (see `3d-reconstruction.md`) |
| Using ARKitScenes (iPad + FARO) as a pre-validation dataset | **Requires partner approval** (license review) | See `3d-reconstruction.md` licensing notes |

---

## 9. Sources (all verified 2026-12-12 unless stated)

"Access" says what we actually read. "Search summary" means we saw only a search-engine digest of
the page. Such items are flagged in the text and must be re-checked before external use.

| ID | Source | URL / DOI | Access |
|---|---|---|---|
| S1 | Luetzenburg, Kroon, Bjørk (2021). Evaluation of the Apple iPhone 12 Pro LiDAR for an application in geosciences. *Sci Rep* (2021) | https://doi.org/10.1038/s41598-021-01763-9 · https://pmc.ncbi.nlm.nih.gov/articles/PMC8593014 | Full text (PMC) |
| S2 | Díaz-Vilariño, Tran, Frías, Balado, Khoshelham (2022). 3D mapping of indoor and outdoor environments using Apple smart devices. ISPRS Arch. XLIII-B4-2022 | https://doi.org/10.5194/isprs-archives-XLIII-B4-2022-303-2022 | Full text (PDF) |
| S3 | Teo, Yang (2023). Evaluating the accuracy and quality of an iPad Pro's built-in lidar for 3D indoor mapping. *Dev. Built Env.* 14:100169 | https://doi.org/10.1016/j.dibe.2023.100169 | Full text (author-hosted PDF) |
| S4 | Spreafico, Chiabrando, Teppati Losè, Giulio Tonolo (2021). The iPad Pro built-in LiDAR sensor: 3D rapid mapping tests and quality assessment. ISPRS Arch. XLIII-B1-2021 | https://doi.org/10.5194/isprs-archives-XLIII-B1-2021-63-2021 | Full text (PDF) |
| S5 | Teppati Losè, Spreafico, Chiabrando, Giulio Tonolo (2022). Apple LiDAR sensor for 3D surveying: tests and results in the cultural heritage domain. *Remote Sens.* 14:4157 | https://www.mdpi.com/2072-4292/14/17/4157 | Full text (PDF) |
| S6 | Treccani, Adami, Fregonese (2024). Assessing the effectiveness of LiDAR-based apps on Apple devices to survey indoor and outdoor medium sized areas. ISPRS Arch. XLVIII-2/W8-2024 | https://doi.org/10.5194/isprs-archives-XLVIII-2-W8-2024-431-2024 | Full text (PDF) |
| S7 | Abdelghany, Lichti, Dawson, Jabari (2026). Evaluating iPhone-based 3D scanning applications for heritage documentation. ISPRS Arch. XLIX-M-1-2026 | https://doi.org/10.5194/isprs-archives-XLIX-M-1-2026-1-2026 | Full text (PDF) |
| S8 | Łabędź et al. (2022). Accuracy verification of surface models of architectural objects from the iPad LiDAR in the context of photogrammetry methods. *Sensors* 22:8504 | https://doi.org/10.3390/s22218504 | Full text (PMC) |
| S9 | Hou, Hübner, Schmidt, Iwaszczuk (2024). Indoor mapping with entertainment devices… HoloLens 2 and iPhone 14 Pro. *Sensors* 24:1062 | https://doi.org/10.3390/s24041062 | Full text (PMC) |
| S10 | Kuçak, Yakar, Bilgi (2026). 3D documentation of cultural heritage obtained by the use of point clouds: Molla Hüsrev Mosque. ISPRS Arch. XLVIII-2/W12-2026 | https://isprs-archives.copernicus.org/articles/XLVIII-2-W12-2026/223/2026/ | Full text (PDF) |
| S11 | Nuha et al. (2026). Performance evaluation of smartphone-based LiDAR for indoor 3D modelling applications. *Geodesy and Cartography* 52(S1) | https://doi.org/10.3846/gac.2026.25678 | Abstract only |
| S12 | Ersöz, Bosché (2026). A comparative study of mobile device and terrestrial laser scanning-based scan-to-BIM workflows. ISARC 2026 | https://doi.org/10.22260/isarc2026/0286 | Abstract only |
| S13 | Abdel-Majeed et al. (2024). Indoor mapping accuracy comparison between the Apple devices' LiDAR sensor and terrestrial laser scanner. *HBRC Journal* 20(1) | https://doi.org/10.1080/16874048.2024.2408839 | **Not read** (HTTP 403); search snippets only, unverified |
| S14 | Vogt, Rips, Emmelmann (2021). Comparison of iPad Pro's LiDAR and TrueDepth capabilities with an industrial 3D scanning solution. *Technologies* 9:25 | https://mdpi.com/2227-7080/9/2/25 | Search summary + secondary summary in S2 |
| S15 | Tavani et al. (2022). Smartphone assisted fieldwork… *Earth-Science Reviews* 227:103969 | https://iris.uniroma1.it/handle/11573/1638124 | Search summary only |
| S16 | Apple Machine Learning Research. 3D parametric room representation with RoomPlan | https://machinelearning.apple.com/research/roomplan | Full page |
| S17 | Apple WWDC22 session 10127, Create parametric 3D room scans with RoomPlan | https://developer.apple.com/videos/play/wwdc2022/10127/ | Transcript |
| S18 | Apple WWDC23 session 10192, What's new in RoomPlan | https://developer.apple.com/videos/play/wwdc2023/10192/ | Transcript |
| S19 | Apple WWDC20 session 10611, Explore ARKit 4 | https://developer.apple.com/videos/play/wwdc2020/10611/ | Transcript (summarised by fetch tool) |
| S20 | Apple developer documentation: ARDepthData; ARConfidenceLevel; CapturedRoom.Confidence; StructureBuilder; Surface.polygonCorners; RoomPlan (iOS 16+) | https://developer.apple.com/documentation/arkit/ardepthdata · https://developer.apple.com/documentation/roomplan/capturedroom/confidence · https://developer.apple.com/documentation/roomplan | Doc JSON |
| S21 | Apple Support, Use the Measure app; press and forum tests | https://support.apple.com/en-asia/102468 | Search summary only |
| S22 | Archisign capture format: `apps/house-capture/README.md` (256 × 192 Float16 depth plus UInt8 confidence, as recorded by our app) | Repository file | Read |
| S23 | NorCal Appraisal Institute chapter presentation on ANSI Z765-2021 (quotes the standard; includes unsourced vendor error figures) | https://norcal-ai.org/wp-content/uploads/2022/07/PP-ANSI-Standards.pdf | Full text. The ANSI standard itself (Home Innovation Research Labs) was **not read** |
| S24 | Fannie Mae Selling Guide B4-1.3-05 and ANSI fact sheet | https://selling-guide.fanniemae.com/1032992541 | Search summary only |
| S25 | Black Acre Surveyors (2025). RICS Code of Measuring Practice: GEA, GIA, NIA & IPMS | https://blackacresurveyors.com/2025/11/19/why-international-property-measurement-standards-ipms/ | Full page (secondary) |
| S26 | IPMS Coalition (IPMS: All Buildings; Residential 2016 PDF) | https://ipmsc.org/ · https://ipmsc.org/wp-content/uploads/2016/09/ipms-residential-buildings-sept-2016.pdf | Homepage read; residential PDF via search summary |
| S27 | BOMA standards; ANSI/BOMA Z65.1-2024 | https://standards.boma.org/ · https://webstore.ansi.org/standards/ansi/ansibomaz652024 | Search summary only |
| S28 | USIBD Level of Accuracy (LOA) Specification v3.1 | https://usibd.org/level-of-accuracy/ | Page read; specification values not retrieved |
| S29a | Polycam floor-plan page | https://poly.cam/floor-plan-creator | Page read |
| S29b | Twindo (formerly Canvas) support and blog | https://www.twindo.com/support/what-kind-of-accuracy-can-i-expect-from-canvas/ · https://www.twindo.com/blog/how-accurate-is-lidar-scanning/ | Pages read |
| S29c | CubiCasa homepage | https://www.cubi.casa/ | Page read |
| S29d | magicplan homepage | https://www.magicplan.app/ | Page read |
| S29e | Locometric (RoomScan) homepage | https://www.locometric.com/ | Page read |
| S29f | Matterport Pro3 page | https://matterport.com/pro3 | Page read |

**Research limits:** the web-search budget ran out during this pass, so these were not checked:
Matterport smartphone-capture accuracy, magicplan help-centre figures, the HBRC 2024 full text and the
ANSI Z765-2021 primary text. Re-check them before any external publication.
