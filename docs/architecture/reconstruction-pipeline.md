# Reconstruction pipeline

Status: **Draft for M0 review** · Last updated: 2026-12-12
Research inputs: `docs/research/3d-reconstruction.md`, `docs/research/scanning-technologies.md`,
`docs/research/measurement-accuracy.md`, `docs/research/open-source-audit.md`.

## 1. Purpose

The pipeline turns immutable capture evidence (L0) into:

* **Engineering geometry (L2, ASG)**: parametric walls, openings, slabs, ceilings, stairs and objects with
  provenance and quality metrics. These feed measurement, plans, takeoffs and CAD/BIM export.
* **Visual reconstruction (L1)**: meshes, textures, point clouds and optional splats for viewing, evidence
  and remote inspection.

The two outputs are produced by separate stages. Visual quality improvements never silently change
engineering geometry, and engineering geometry is never "eyeballed" from a pretty mesh.

## 2. What the current repo provides

| Stage | Today | Gap |
|---|---|---|
| Capture | RoomPlan, LiDAR mesh with per-face classes, posed photos, depth + confidence (`house-capture/5`) | Good. Needs atomic writes |
| Parametric rooms | RoomPlan `CapturedRoom` / `StructureBuilder` per session | Not editable, no provenance, no thickness evidence, closed Apple format semantics |
| Fusion | `reconstruct_bundle.py`: Open3D TSDF on macOS, run manually | Not automated, not on servers, no QA metrics |
| Registration | ARWorldMap relocalization + verification; manual doorway alignment | No ICP/global registration; no residual reporting for manual joins |
| Modeling | AI agent hand-authors Three.js geometry | Not a product path |

## 3. Pipeline stages

```
L0 session bundle(s)
  │
  ├─[S1 ingest/validate] manifest schema, checksums, device + OS, frame counts, drift events
  │
  ├─[S2 on-device ASG v0] RoomPlan → ASG candidates (walls, openings, objects) + mesh-based
  │                       ceiling/floor heights → editable plan offline in seconds
  │
  ├─[S3 registration]     within session: trust ARKit; across sessions/zones:
  │                       coarse (relocalization / doorway match / FPFH+RANSAC on wall planes)
  │                       → fine (point-to-plane ICP on mesh vertices) → pose graph across zones
  │                       QA: SurfaceIndex residual (existing), overlap ratio, wall-direction diversity
  │
  ├─[S4 fusion, GPU]      TSDF fusion of depth frames (confidence-weighted) per zone in site frame
  │                       → watertight-ish mesh; vertex colours; drift-segment detection
  │
  ├─[S5 plane & primitive extraction]
  │                       RANSAC / region growing on fused mesh + RoomPlan priors
  │                       → wall faces, floor, ceiling planes (incl. sloped), stair treads,
  │                         columns; per-plane inlier stats + covariance
  │
  ├─[S6 ASG refinement]   snap RoomPlan walls to fitted planes (bounded correction, logged),
  │                       pair opposite faces → observed thickness, build wall graph and space
  │                       boundaries, attach openings to hosts, level detection, quality metrics
  │                       → *proposal revision* (diff vs current ASG)
  │
  ├─[S7 texture & visual] photo texture atlas from posed photos (view selection reused from
  │                       the existing coverage logic), decimated LODs, glb/usdz for viewers,
  │                       optional photogrammetry/splats (licence-checked libraries only)
  │
  └─[S8 publish]          artifacts → object storage; job record with inputs hash, pipeline version,
                          metrics; user reviews proposal revision → accepted ops merged
```

## 4. Placement: device vs cloud

| Stage | Device | Cloud CPU | Cloud GPU |
|---|---|---|---|
| S1 ingest | partial (local validation) | ✔ | |
| S2 ASG v0 | ✔ (must work offline) | ✔ (re-run on newer engine) | |
| S3 registration | relocalization only | ✔ ICP/pose graph | optional |
| S4 fusion | — (memory/thermal) | small rooms possible | ✔ |
| S5 extraction | lightweight (live) | ✔ | |
| S6 refinement | — | ✔ | |
| S7 textures | preview only (existing) | ✔ | ✔ for photogrammetry/splats |
| S8 publish | — | ✔ | |

## 5. Rules

1. **Bounded corrections.** S6 may move a RoomPlan wall to a fitted plane only within a configured bound
   (default 5 cm and 2°). Anything larger becomes a flagged suggestion for the user.
2. **Never overwrite verified data.** Elements marked `user_confirmed` or higher are excluded from automatic
   changes. Proposals that would change them are shown as conflicts.
3. **Every stage is a checkpointed job.** Inputs are hashed, outputs are content-addressed and jobs are
   resumable and cancellable. Retries are idempotent.
4. **Pipeline versioning.** Every artifact records `pipelineVersion`. Re-running a newer pipeline yields a new
   proposal; it never mutates history.
5. **QA metrics are first-class outputs.** Each run records registration residuals, coverage/observed
   fraction, plane-fit RMS, drift events and unobserved regions. The UI and reports surface them.
6. **Licence gate.** Only libraries cleared in `docs/research/legal-and-licensing.md` may enter the pipeline.
   Non-commercial research code (for example, the original 3D Gaussian Splatting implementation) is
   excluded. Copyleft code needs explicit approval for server use.

## 6. Technology choices (initial, reversible)

| Need | Choice | Licence note |
|---|---|---|
| TSDF, ICP, RANSAC, mesh I/O | Open3D | MIT |
| Image ops | OpenCV | Apache-2.0 |
| IFC writing | IfcOpenShell | LGPL-3.0, used server-side only |
| DXF writing | ezdxf | MIT |
| glTF | gltf-transform (Node) or trimesh/pygltflib | MIT |
| USDZ | OpenUSD (server) / ModelIO (device) | Modified Apache-2.0 / Apple |
| Point clouds E57/LAS | libE57Format, PDAL / laz-perf | Boost / BSD / Apache (verify per `legal-and-licensing.md`) |
| Splats (optional, later) | gsplat | Apache-2.0 |

## 7. Validation

* Synthetic: render depth and photos from known CAD rooms with noise models, run S2–S6 and compare to
  ground-truth ASG (wall positions, thickness, opening sizes).
* Physical: the rooms and instruments in `docs/testing/validation-plan.md`. Report per-stage error
  contribution (RoomPlan-only vs refined).
* Regression: a frozen corpus of consented real bundles. CI runs S2/S5/S6 on every pipeline change and
  diffs the metrics.

## 8. Milestones

* **M1:** S1, S2 on device (ASG v0 from RoomPlan), atomic writes.
* **M2:** S3 (ICP + residual reporting), S5, S6 on a CPU worker that runs locally on a Mac and later in the cloud;
  proposal-revision UI.
* **M4:** S4 and S7 on cloud GPU, full job orchestration.
* **Later:** photogrammetry/splat visuals, exterior capture, ML-assisted element detection (cabinets, MEP
  items) with an `ai_suggested` workflow.
