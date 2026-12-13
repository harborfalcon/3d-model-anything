# 3D reconstruction: pipelines, libraries, licensing and recommended architecture

Status: **Research input for M0** · Compiled 2026-12-12
Related: `measurement-accuracy.md` (evidence and uncertainty), `../architecture/measurement-engine.md`,
`../architecture/spatial-data-model.md`, `open-source-audit.md`

> **Rule for this document.** Claims carry source IDs `[Rn]` (see §10; all verified 2026-12-12).
> License facts were read from each repository's license file through the GitHub API on 2026-12-12.
> This is engineering research, **not legal advice**. Anything marked "legal review" needs counsel
> before shipping.

---

## 1. Summary

- **Split the product in two.** *Visual reconstruction* (meshes, textures, splats) is for looking.
  *Engineering geometry* (parametric walls, openings, slabs, each with a fit residual and provenance)
  is for measuring. Every number comes from engineering geometry or an explicitly tagged raycast,
  never from a neural representation.
- **On device:** RoomPlan (parametric proposal), ARKit scene mesh (preview), live measurement on fitted
  planes, and raw evidence capture (depth + confidence, poses, photos, world map). Our capture format
  already records all of these (see `apps/house-capture/README.md`).
- **On server:** TSDF re-fusion of the recorded depth frames, plane extraction and parametric refit
  with uncertainty, multi-session registration (global + ICP + pose graph), texturing, optional
  Gaussian splats via gsplat (Apache-2.0), optional photogrammetry with COLMAP (BSD-3-Clause), and IFC
  export with IfcOpenShell (LGPL-3.0).
- **Licensing traps:**
  - Original 3DGS (Inria/MPII): research and evaluation only.
  - instant-ngp: NVIDIA non-commercial.
  - OpenMVS: AGPL-3.0, which reaches SaaS use.
  - OpenSplat and ODM: AGPL-3.0.
  - DUSt3R and MASt3R: CC BY-NC-SA 4.0.
  - HEAT: non-commercial.
  - SceneScript: CC BY-NC 4.0.
  - MeshLab: GPL-3.0.
  - CGAL: GPL/LGPL per package, or a commercial licence.
  - VGGT: commercial use only with the "VGGT-1B-Commercial" checkpoint.
  - Dataset terms (Structured3D, ARKitScenes) can taint trained weights.

---

## 2. Pipelines compared

| Pipeline | What it produces | Metric quality (evidence) | Where it runs | Fit for Archisign | Class |
|---|---|---|---|---|---|
| **RoomPlan** (iOS/iPadOS 16+; multi-room `StructureBuilder` iOS 17+) [R1][R2] | Parametric walls, doors, windows, openings, objects; USD/USDZ. Walls are predicted as 2D lines in plan view and lifted to 3D; iOS 17 adds polygon and curved walls [R3][R4] | Apple reports detection precision/recall (e.g., 91 %/90 % on 16 object categories), not dimensional accuracy [R3]; no peer-reviewed cm-level study found (see `measurement-accuracy.md` §2.3) | On device | Best **initial proposal** for engineering geometry and room semantics; must be re-fit against depth | Verified and feasible (as proposal); accuracy **Requires physical-device testing** |
| **ARKit scene mesh** (`ARMeshAnchor`, classification) [R5] | Live triangle mesh with coarse per-face classes | Smoothed; exported points from ARKit meshes lose detail (`measurement-accuracy.md` S1, S8) | On device | Preview, coverage feedback, quick raycasts tagged `visual` | Verified and feasible |
| **TSDF fusion of depth frames** (Open3D `ScalableTSDFVolume` / tensor `VoxelBlockGrid`) [R6] | Watertight mesh by marching cubes; acts like a weighted average filter [R6] | Depends on poses; depth noise visible at small voxels [R6] | Server (CPU or GPU) | Re-fuse with confidence filtering and refined poses; source of dense points for plane fitting | Verified and feasible (library); quality **Requires physical-device testing** |
| **Photogrammetry: Apple Object Capture** (`PhotogrammetrySession` macOS 12+ / iOS 17+; `ObjectCaptureSession` iOS 17+) [R7] | Textured object models | Object-scale; not designed for rooms [R7] | Device or Mac | Furniture and fixtures as assets; not engineering geometry | Verified and feasible (Apple SDK terms) |
| **Photogrammetry: COLMAP** (BSD-3-Clause) [R8] | SfM poses, MVS depth, fused points | Photogrammetry beat iPad LiDAR on fine detail in `measurement-accuracy.md` S8 | Server (GPU recommended) | Pose refinement, fine detail, exterior facades > 5 m | Verified and feasible (audit dependencies: "may affect the resulting COLMAP license" [R8]) |
| **Photogrammetry: OpenMVS** [R9] | Dense MVS, mesh, texture | — | Server | Avoid unless commercially licensed | **Requires commercial licensing** (AGPL-3.0) |
| **Photogrammetry: Meshroom/AliceVision** [R10] | Full SfM/MVS pipeline | — | Server | Usable; MPL-2.0 is file-level copyleft | Verified and feasible |
| **NeRF** (Nerfstudio Apache-2.0 [R11]; instant-ngp NVIDIA non-commercial [R12]) | Radiance field; meshes via extraction | Not metric-validated for engineering | Server GPU | Not needed; splats cover visual use | Experimental (Nerfstudio); instant-ngp **Not currently feasible** commercially |
| **3D Gaussian Splatting** (original code [R13]; gsplat [R14]) | Photoreal real-time view (≥ 30 fps at 1080p per the paper [R15]) | Not geometry: no engineering measurement from splats | Server GPU training; web or device viewing | Optional "photoreal tour" layer, initialised from our poses and points | gsplat: Experimental (feasible license). Original Inria code: **Requires commercial licensing** |
| **Feed-forward 3D models** (DUSt3R/MASt3R [R16]; VGGT [R17]) | Poses and pointmaps from images | Not validated for metric indoor survey | Server GPU | Research only; possible pose initialisation for photo-only imports | DUSt3R/MASt3R: **Not currently feasible** (CC BY-NC-SA). VGGT commercial checkpoint: Experimental |

---

## 3. Core algorithms (engineering geometry)

### 3.1 Registration and multi-session alignment

- **Local:** point-to-plane ICP and colored ICP (Open3D). ICP needs a good initial pose.
- **Global initialisation:** FPFH (33-dimensional descriptors) + RANSAC, or Fast Global Registration,
  then ICP refinement. Open3D notes that global methods "usually produce less tight alignment" and
  serve to initialise local methods [R18].
- **Multiway / pose graph:** odometry edges plus *uncertain* loop-closure edges, information matrices
  from correspondences, Levenberg–Marquardt global optimisation, and pruning of false loop closures in
  two passes [R19].
- **On device:** ARKit relocalization via a saved `ARWorldMap` puts sessions in a shared frame, and
  `StructureBuilder` merges rooms [R2][R4].
- **Why this matters:** in the literature, apps with loop closure (and markers) gave the lowest errors
  on medium-sized areas, while the others drifted [`measurement-accuracy.md` S6, S7].
- **Fast alternatives (MIT):** KISS-ICP and TEASER++ (certifiable global registration) [R20].

### 3.2 Plane extraction and layout

- **RANSAC plane segmentation** (Open3D, PCL) is simple and robust. Iterate with a distance threshold
  tied to the range-dependent sensor noise.
- **Region growing** on normals and curvature (PCL) suits large planar walls with clutter.
- **Refit:** confidence-weighted least squares on inliers, which gives the residual RMS σ_r, inlier
  count and spatial spread. These feed the uncertainty model in `measurement-accuracy.md` §7.2.
- **Constraints, as soft hypotheses and never silent:** Manhattan or verticality priors and
  parallel-face pairing for wall thickness. Each applied constraint is recorded in provenance, and its
  deviation from the unconstrained fit is reported.

### 3.3 Room layout and floor-plan extraction (research)

| Method / repo | What | Code license | Trained-weights / data caveat | Class |
|---|---|---|---|---|
| RoomFormer (CVPR 2023) [R21] | Single-stage polygon floor plans from density maps | MIT | Trained on Structured3D, whose data is under separate Terms of Use [R22] | Requires partner approval (data/weights terms) |
| HEAT (CVPR 2022) [R23] | Structured edge reconstruction | Non-commercial (GPL-3 for research) | Not for commercial use | Not currently feasible |
| SceneScript (Meta) [R24] | Language-like scene layout from video | CC BY-NC 4.0 | Non-commercial | Not currently feasible |
| Cloud2BIM (Zbirovský & Nežerka, *Autom. Constr.* 2025) [R25] | Point cloud → IFC walls, slabs, openings, room zoning; non-orthogonal; claims up to 7× faster than competitors | MIT | Classical (no learned weights stated in the abstract) | Experimental |
| Apple RoomPlan [R3] | Parametric layout on device | Apple SDK | — | Verified and feasible |

### 3.4 Scan-to-BIM and IFC

- **Automated IFC from point clouds** (Cloud2BIM) exists as open source [R25]. A 2026 study of a
  RoomPlan-based scan-to-BIM workflow vs TLS reports space 3D-IoU up to 0.93 and much faster capture
  (0.1 vs 3.5 min/m²), with limits in wall thickness and drift [R26].
- **IFC writing:** IfcOpenShell (LGPL-3.0) [R27]. We store provenance and uncertainty in custom
  property sets (e.g., `Pset_Archisign_Provenance`: source, method, engine version, σ, residual RMS,
  sessions). This is our design, not an IFC standard pset.
- **B-rep / CAD kernels:** Open CASCADE (LGPL-2.1 with the OCCT exception for header-derived object
  code) [R28]. CGAL for robust geometry (GPL or LGPL per package, or a commercial licence from
  GeometryFactory) [R29].
- Full automatic Scan-to-BIM for permit or construction documents: **Requires professional human
  assistance**. A human reviewer approves the parametric model.

### 3.5 Texturing and mesh simplification

- **mvs-texturing** (Waechter et al., BSD-3-Clause; depends on MVE, also BSD-3-Clause) [R30]:
  view selection and seam leveling on our recorded photos plus poses.
- **meshoptimizer** (MIT) [R31] for on-device or web LOD and simplification. Open3D also offers
  quadric decimation (MIT).
- Avoid shipping MeshLab (GPL-3.0) [R32] inside the product. Internal manual QA use is fine.

---

## 4. Library evaluation

| Library | License (read 2026-12-12) | Commercial suitability | Notes | Class |
|---|---|---|---|---|
| Open3D | MIT [R33] | Good | TSDF, ICP, colored ICP, FPFH/RANSAC, pose graph, RANSAC planes [R6][R18][R19]. Audit bundled third-party components | Verified and feasible |
| OpenCV | Apache-2.0 [R33] | Good | Calibration, features, image ops | Verified and feasible |
| PCL | BSD-3-Clause [R33] | Good | Region growing, segmentation, filters | Verified and feasible |
| CGAL | GPL-3 or LGPL-3 per file, plus a commercial option [R29] | GPL parts in distributed binaries force GPL; buy a licence or use only LGPL packages | Robust polygons, meshing | **Requires commercial licensing** (for GPL packages); legal review |
| Open CASCADE (OCCT) | LGPL-2.1 + OCCT exception [R28] | Server: fine. iOS: static linking vs LGPL relinking obligations needs review | B-rep, STEP export | Verified and feasible (server); on device legal review |
| IfcOpenShell | LGPL-3.0 [R27] | Server use fine; avoid static linking into the iOS app | IFC read/write | Verified and feasible (server) |
| Three.js | MIT [R33] | Good | Already our viewer | Verified and feasible |
| COLMAP / GLOMAP | BSD-3-Clause [R8][R33] | Good; dependencies separately licensed (e.g., Qt for the GUI) | SfM/MVS | Verified and feasible (headless build, dependency audit) |
| OpenMVS | AGPL-3.0 [R9] | Network-use copyleft also hits SaaS | Dense MVS/texture | **Requires commercial licensing** |
| Meshroom / AliceVision | MPL-2.0 [R10] | File-level copyleft; modifications to MPL files must be published | Full photogrammetry | Verified and feasible |
| mvs-texturing / MVE | BSD-3-Clause [R30] | Good | Texturing | Verified and feasible |
| gsplat | Apache-2.0 [R14] | Good | Up to 10 % less training time and 4× less memory than "the original implementation" (paper abstract) [R34] | Experimental |
| Original 3DGS (graphdeco-inria) | Research and evaluation only; commercial use prohibited without consent [R13] | **No** | Reference code only | Requires commercial licensing |
| Nerfstudio | Apache-2.0 [R11] | Code OK; audit per-method dependencies | NeRF and splat framework | Experimental |
| instant-ngp | NVIDIA Source Code License, non-commercial [R12] | **No** | — | Not currently feasible |
| OpenSplat / ODM | AGPL-3.0 [R35] | SaaS trap | — | Requires commercial licensing (or avoid) |
| RTAB-Map | BSD-3-Clause [R36] | Good; audit optional dependencies | SLAM with loop closure; did well in `measurement-accuracy.md` S6 | Experimental |
| KISS-ICP, TEASER++ | MIT [R20] | Good | Odometry, robust registration | Experimental |
| hloc (Hierarchical-Localization) | Apache-2.0 [R37] | Code OK; the pretrained models it wraps have their own licenses (audit each) | Visual localization | Experimental |
| VGGT | Custom Meta license; commercial use allowed (excluding military) **only** with the VGGT-1B-Commercial checkpoint [R17] | Conditional | Feed-forward reconstruction | Experimental |
| DUSt3R / MASt3R | CC BY-NC-SA 4.0 [R16] | **No** | — | Not currently feasible |
| MeshLab | GPL-3.0 [R32] | Not in product | Internal QA tool | Verified and feasible (internal only) |
| meshoptimizer | MIT [R31] | Good | LOD and simplification | Verified and feasible |

**Datasets for development and validation:**

- **ARKitScenes** (Apple): iPad LiDAR captures with stationary laser-scanner reference [R38]. Its
  LICENSE grants a personal, non-commercial licence, with separate commercial terms gated by a
  700-million-MAU clause, and covers the "Apple Software". Confirm how the data itself is licensed
  with Apple (the README gives a licence contact) before using it in commercial training or
  benchmarking. **Requires partner approval.**
- **Structured3D:** code is MIT, data is under separate Terms of Use [R22]. **Requires partner
  approval** before commercial use of the data or of weights trained on it.

---

## 5. On-device vs server

| Task | Where | Why / evidence |
|---|---|---|
| RoomPlan capture and guidance | Device | Apple framework; a five-minute scan is said to cover rooms up to 15 × 15 m [R3] |
| ARKit mesh and coverage feedback | Device | Live `ARMeshAnchor` updates [R5] |
| Raw evidence capture (depth 256 × 192 + confidence, poses, photos, world map) | Device | Already in our capture format, `house-capture/5` (see `apps/house-capture/README.md`) |
| Live measurement on fitted planes (from depth in view) with uncertainty | Device | Small least-squares fits; deterministic engine shared with the server |
| Multi-room merge (preview) | Device | `StructureBuilder` and relocalization [R2][R4] |
| Object capture (furniture assets) | Device or Mac | `ObjectCaptureSession` iOS 17+; `PhotogrammetrySession` macOS 12+/iOS 17+ [R7] |
| TSDF re-fusion with confidence filtering | Server | Memory and compute; reproducible engine versions |
| Plane extraction, parametric refit, uncertainty | Server (authoritative) and device (preview) | Same code and version; the server result is the record |
| Multi-session registration (global + ICP + pose graph) | Server | Needs all sessions; Open3D pipeline [R18][R19] |
| Texturing | Server | mvs-texturing [R30] |
| Photogrammetry (COLMAP) | Server GPU | Heavy SfM/MVS |
| Gaussian splat training (gsplat) | Server GPU | Viewing can run on the web or device |
| IFC/CAD export | Server | IfcOpenShell/OCCT under LGPL, without iOS static-linking issues |

**Compute and time estimates.** Public, comparable benchmarks for our exact workloads are scarce.
What we found:

- RoomPlan: about 5 minutes per room up to 15 × 15 m [R3].
- RoomPlan-based scan-to-BIM: 0.1 min/m² vs 3.5 min/m² for TLS-based [R26].
- Mobile LiDAR app capture plus processing: typically within 20 minutes for medium areas
  (`measurement-accuracy.md` S6).
- gsplat: up to 10 % less training time and 4× less memory than the original 3DGS implementation [R34].
- 3DGS rendering: ≥ 30 fps at 1080p [R15].
- Open3D tutorial: global registration of the sample clouds took about 0.1 s [R18]. This is a toy
  dataset and not representative of a house.

We found no sourced per-house TSDF, COLMAP or splat-training times for iPhone captures.
**Requires physical-device testing:** benchmark on our own captures (CPU vs GPU instance types) before
pricing.

---

## 6. Recommended architecture: visual vs engineering

```text
 ┌──────────── Layer 0: EVIDENCE (immutable, content-addressed) ────────────┐
 │ ARKit poses + tracking state · depth 256×192 + confidence · photos +     │
 │ intrinsics · RoomPlan CapturedRoom(Data) · ARKit mesh · ARWorldMap       │
 └───────────────┬──────────────────────────────────────┬───────────────────┘
                 │                                      │
   Layer 1: VISUAL RECONSTRUCTION           Layer 2: ENGINEERING GEOMETRY
   (for looking; never the source           (for measuring; every element carries
    of an engineering number)                provenance + uncertainty)
   • ARKit mesh (preview)                    • RoomPlan proposal (walls/openings)
   • TSDF mesh (server re-fusion)            • Plane refit on filtered depth points
   • Textures (mvs-texturing)                • Wall pairs / thickness hypotheses
   • Splats (gsplat), optional               • Openings, slabs, stairs
   • Object Capture assets                   • Human confirmations + manual (DISTO) overrides
                 │                                      │
                 └───────────── Layer 3: PRESENTATION / EXPORT ─────────────┘
                     Three.js viewer · plans (2D) · IFC (IfcOpenShell) · reports
                     Every displayed number links to its Layer-2 element and evidence.
```

**Provenance on every Layer-2 element (our design):**

- `source`: roomplan | plane_fit | manual | user_edit | ai_suggested
- Evidence frame IDs and session IDs
- Engine version
- Fit residual RMS, inlier count and spread
- Covariance or σ, and drift-path length
- Constraints applied
- Reviewer and status

**Step-by-step pipeline with checkpoints:**

1. **Capture (device).** Run RoomPlan and record depth, confidence, poses and photos. The live UI
   shows coverage, range warnings (> 4 m), tracking interruptions and relocalizations.
   - **C0, capture QA:** % high-confidence depth, max range used, trajectory length, tracking losses,
     loop-closure opportunities. Block or warn.
2. **Ingest (server).** Validate the bundle schema, hash all evidence and freeze Layer 0.
3. **Pose refinement.** Use ARKit poses as initialisation, with optional RGB-D odometry refinement and
   per-room pose graphs. Detect duplicate parallel surfaces (a symptom of unclosed loops).
   - **C1, trajectory QA:** loop-closure residuals, information-weighted RMSE, and pruned uncertain
     edges [R19].
4. **TSDF re-fusion.** Filter by confidence (drop low; weight medium), apply a range cutoff, and pick
   the voxel size to match the noise (Open3D warns that small voxels are susceptible to depth
   noise [R6]). Output the visual mesh and a dense point set.
5. **Engineering refit.** Associate each RoomPlan wall with depth points, refit the plane with
   RANSAC + weighted LS, and compute σ_r, N_eff, spread and covariance. Rebuild corners as
   plane intersections and openings from the RoomPlan proposal plus depth-edge evidence.
   - **C2, geometry QA:** RoomPlan-vs-refit offsets per wall. Flag walls with > 2σ disagreement,
     non-planarity, missing coverage or inferred thickness.
6. **Multi-session alignment.** Use ARWorldMap relocalization where present. Otherwise, or as a check,
   run FPFH+RANSAC, then point-to-plane/colored ICP, then a cross-session pose graph [R18][R19].
   - **C3, alignment QA:** ICP fitness, inlier RMSE and overlap. Below threshold, ask the user for
     manual alignment or a shared-wall confirmation. Propagate the alignment covariance into
     cross-room measurements.
7. **Human review.** The user or a professional accepts, adjusts or overrides elements. Manual
   DISTO/tape values enter as `manual`, with conflicts flagged and never silently merged (see
   `measurement-accuracy.md` §7.5).
   - **C4, sign-off:** status `reviewed` is required for any export labelled "measured".
8. **Visual layers.** Texture the TSDF mesh. Optionally train gsplat splats from the photos and
   refined poses. These layers never feed Layer 2.
9. **Export.** Plans, IFC (with provenance psets) and the measurement report, with uncertainty and
   method declarations (ANSI-style "method used" statements, no compliance claims).
   - **C5, export gate:** check that every number has U, a source class and a validated scenario tier
     (`measurement-accuracy.md` §5.8).

**Capability classification for the architecture:**

| Capability | Class |
|---|---|
| Evidence capture in `house-capture/5` (depth, confidence, poses, photos, RoomPlan, mesh, world map) | Verified and feasible |
| Server TSDF re-fusion with Open3D | Verified and feasible (library); quality Requires physical-device testing |
| Parametric refit with per-element uncertainty | Verified and feasible (math); calibration Requires physical-device testing |
| Multi-session registration with pose graph | Verified and feasible (library); reliability Requires physical-device testing |
| Automatic floor-plan extraction with learned models | Experimental / Requires partner approval (weights and data terms) |
| Automatic IFC generation (Cloud2BIM-style) | Experimental |
| Construction-grade or permit-grade BIM without human review | Requires professional human assistance |
| Photoreal splats via gsplat | Experimental |
| Splats via the original Inria code, instant-ngp, DUSt3R/MASt3R | Requires commercial licensing / Not currently feasible |
| Dense MVS via OpenMVS | Requires commercial licensing |
| Measuring from splats or NeRF geometry | Not currently feasible (no metric validation) |

---

## 7. Open questions

1. LGPL (IfcOpenShell, OCCT) on iOS: do we ever need these on device? Recommendation: keep them
   server-side.
2. Is Apple's dense depth (ML-fused, per WWDC20 [R39]) stable across iOS versions? Pin the OS version
   in validation and re-validate after major iOS releases.
3. Do RoomPlan opening dimensions or depth-edge refits agree within tolerance? Answer in validation
   site T2/T4 (`measurement-accuracy.md` §5.2).

---

## 8. Project licensing rules that apply

Per `AGENTS.md`: no GPL or AGPL code in the iOS app. Copyleft (including LGPL, MPL and AGPL) or
non-commercial code on servers needs a `docs/development/decision-log.md` entry. Check
`legal-and-licensing.md` before adding any dependency named here. The server-side uses recommended
above (IfcOpenShell, OCCT, Meshroom/AliceVision) therefore each need a decision-log entry before
adoption.

## 10. Sources (all verified 2026-12-12)

| ID | Source | URL / DOI | Access |
|---|---|---|---|
| R1 | Apple docs: RoomPlan (iOS/iPadOS 16.0+) | https://developer.apple.com/documentation/roomplan | Doc JSON |
| R2 | Apple docs: StructureBuilder (iOS 17+); Scanning the rooms of a single structure (continuous or relocalized sessions; multiple floors) | https://developer.apple.com/documentation/roomplan/structurebuilder · https://developer.apple.com/documentation/roomplan/scanning-the-rooms-of-a-single-structure | Doc JSON |
| R3 | Apple ML Research: 3D parametric room representation with RoomPlan | https://machinelearning.apple.com/research/roomplan | Full page |
| R4 | Apple WWDC23 10192, What's new in RoomPlan (MultiRoom, polygon and curved walls, relocalization) and docs for `Surface.polygonCorners` (iOS 17+) | https://developer.apple.com/videos/play/wwdc2023/10192/ · https://developer.apple.com/documentation/roomplan/capturedroom/surface/polygoncorners | Transcript; doc JSON |
| R5 | Apple docs: ARMeshAnchor, ARMeshClassification | https://developer.apple.com/documentation/arkit/armeshanchor | Doc JSON |
| R6 | Open3D RGBD integration tutorial (ScalableTSDFVolume, marching cubes, weighted-average note) | https://www.open3d.org/docs/release/tutorial/pipelines/rgbd_integration.html | Page |
| R7 | Apple docs: PhotogrammetrySession (macOS 12.0+, iOS/iPadOS 17.0+); ObjectCaptureSession (iOS/iPadOS 17.0+) | https://developer.apple.com/documentation/realitykit/photogrammetrysession · https://developer.apple.com/documentation/realitykit/objectcapturesession | Doc JSON |
| R8 | COLMAP LICENSE (BSD; dependency note) | https://github.com/colmap/colmap/blob/main/LICENSE | GitHub API |
| R9 | OpenMVS COPYRIGHT.md / LICENSE (AGPL-3.0) | https://github.com/cdcseacave/openMVS | GitHub API |
| R10 | Meshroom and AliceVision COPYING.md (MPL-2.0) | https://github.com/alicevision/Meshroom · https://github.com/alicevision/AliceVision | GitHub API |
| R11 | Nerfstudio (Apache-2.0) | https://github.com/nerfstudio-project/nerfstudio | GitHub API |
| R12 | instant-ngp LICENSE.txt (NVIDIA Source Code License; "non-commercially" = research/evaluation) | https://github.com/NVlabs/instant-ngp | GitHub API |
| R13 | graphdeco-inria/gaussian-splatting LICENSE.md (research/evaluation only; no commercial use) | https://github.com/graphdeco-inria/gaussian-splatting | GitHub API |
| R14 | gsplat (Apache-2.0) | https://github.com/nerfstudio-project/gsplat | GitHub API |
| R15 | Kerbl et al. (2023). 3D Gaussian Splatting for real-time radiance field rendering. ACM TOG 42(4) | https://arxiv.org/abs/2308.04079 | Abstract |
| R16 | DUSt3R and MASt3R LICENSE (CC BY-NC-SA 4.0) | https://github.com/naver/dust3r · https://github.com/naver/mast3r | GitHub API |
| R17 | VGGT LICENSE.txt and README (commercial use only with VGGT-1B-Commercial; excludes military) | https://github.com/facebookresearch/vggt | GitHub API |
| R18 | Open3D global registration tutorial (FPFH, RANSAC, FGR, ICP refinement) | https://www.open3d.org/docs/release/tutorial/pipelines/global_registration.html | Page |
| R19 | Open3D multiway registration tutorial (pose graph, uncertain loop-closure edges, LM) | https://www.open3d.org/docs/release/tutorial/pipelines/multiway_registration.html | Page |
| R20 | KISS-ICP (MIT); TEASER++ (MIT) | https://github.com/PRBonn/kiss-icp · https://github.com/MIT-SPARK/TEASER-plusplus | GitHub API |
| R21 | RoomFormer (MIT) | https://github.com/ywyue/RoomFormer | GitHub API |
| R22 | Structured3D README (code MIT; data under Structured3D Terms of Use) | https://github.com/bertjiazheng/Structured3D | GitHub API |
| R23 | HEAT LICENSE (not for commercial use; GPL-3 for research) | https://github.com/woodfrog/heat | GitHub API |
| R24 | SceneScript LICENSE (CC BY-NC 4.0) | https://github.com/facebookresearch/scenescript | GitHub API |
| R25 | Zbirovský, Nežerka (2025). Open-source automatic pipeline for efficient conversion of large-scale point clouds to IFC format. *Autom. Constr.* 177; code (MIT) | https://arxiv.org/abs/2503.11498 · https://doi.org/10.1016/j.autcon.2025.106303 · https://github.com/VaclavNezerka/Cloud2BIM | Abstract; GitHub API |
| R26 | Ersöz, Bosché (2026). Mobile device vs TLS scan-to-BIM workflows. ISARC 2026 | https://doi.org/10.22260/isarc2026/0286 | Abstract only |
| R27 | IfcOpenShell (LGPL-3.0) | https://github.com/IfcOpenShell/IfcOpenShell | GitHub API |
| R28 | Open CASCADE Technology LICENSE_LGPL_21.txt and OCCT_LGPL_EXCEPTION.txt | https://github.com/Open-Cascade-SAS/OCCT | GitHub API |
| R29 | CGAL Installation/LICENSE (GPL-3/LGPL-3 per file; commercial licences from GeometryFactory) | https://github.com/CGAL/cgal/blob/main/Installation/LICENSE | GitHub API |
| R30 | mvs-texturing LICENSE.txt (BSD-3-Clause); MVE (BSD-3-Clause) | https://github.com/nmoehrle/mvs-texturing · https://github.com/simonfuhrmann/mve | GitHub API |
| R31 | meshoptimizer (MIT) | https://github.com/zeux/meshoptimizer | GitHub API |
| R32 | MeshLab (GPL-3.0) | https://github.com/cnr-isti-vclab/meshlab | GitHub API |
| R33 | Open3D (MIT), OpenCV (Apache-2.0), PCL (BSD), Three.js (MIT), GLOMAP (BSD-3-Clause) | https://github.com/isl-org/Open3D · https://github.com/opencv/opencv · https://github.com/PointCloudLibrary/pcl · https://github.com/mrdoob/three.js · https://github.com/colmap/glomap | GitHub API |
| R34 | Ye et al. (2024). gsplat: An open-source library for Gaussian splatting | https://arxiv.org/abs/2409.06765 | Abstract |
| R35 | OpenSplat (AGPL-3.0); OpenDroneMap ODM (AGPL-3.0) | https://github.com/pierotofy/OpenSplat · https://github.com/opendronemap/ODM | GitHub API |
| R36 | RTAB-Map LICENSE (BSD-3-Clause) | https://github.com/introlab/rtabmap | GitHub API |
| R37 | Hierarchical-Localization (Apache-2.0) | https://github.com/cvg/Hierarchical-Localization | GitHub API |
| R38 | ARKitScenes README and LICENSE (non-commercial grant; separate commercial terms with 700M MAU clause; licence contact) | https://github.com/apple/ARKitScenes | GitHub API |
| R39 | Apple WWDC20 10611, Explore ARKit 4 (depth from LiDAR fused with RGB by ML; 60 Hz; confidence levels) | https://developer.apple.com/videos/play/wwdc2020/10611/ | Transcript (summarised by fetch tool) |

**Research limits:** the web-search budget ran out during this pass. Not checked: per-method
dependency licences inside Nerfstudio, licences of pretrained models wrapped by hloc, and published
runtime benchmarks for TSDF and COLMAP on phone captures. Check these before procurement decisions.
