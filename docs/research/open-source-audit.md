# Open-source audit: `3d-model-anything` base repository

Status: M0 · Verified: 2026-12-12 (code read at commit `bb9fc9c` on `main`, plus uncommitted app-icon work)

## 1. Provenance

| Item | Finding | Source |
|---|---|---|
| Our repository | `github.com/harborfalcon/3d-model-anything`, a fork of `wesbos/3d-model-anything` | `git remote -v` |
| Upstream | `wesbos/3d-model-anything`, by Wes Bos. Published 2026-10-21 (initial release commit `68b0816`). Last upstream push 2026-10-27. About 3.4k stars and about 500 forks as of 2026-12-12. GitHub reports the license as "Other" because two license files exist | `gh repo view` / `gh api …/commits`, 2026-12-12 |
| Our divergence | One merge (`bb9fc9c`, PR harborfalcon/3d-model-anything#1) turned HouseCapture into Archisign. It added the SwiftData layer (projects, sketches, mood board, sign-off) and rebranded the iOS display name and bundle id | git log |
| Upstream purpose | Capture a room on an iPhone, then let an AI coding agent hand-build an editable Three.js scene. The README says this is "an iterative reconstruction workflow, not a one-click scan-to-perfect-model converter" | `README.md` |

**Implication.** Upstream is a well-engineered *capture* tool plus a *demo-quality, agent-driven* reconstruction workflow. It is not a measurement or CAD product. The capture engine is the asset. The modeling pipeline is not.

## 2. Licensing

| Component | License | Commercial use | Obligations / risks |
|---|---|---|---|
| Source code and agent skill | MIT, "Copyright (c) 2026 Wes Bos" | Yes | Keep the copyright and permission notice in copies or substantial portions. Add our own copyright for new work. Do **not** remove the Wes Bos notice. |
| `data/**` (office demo measurements, textures, images) and `docs/images/thumb-1.png` | `ASSETS-LICENSE.md`: study/display of the example only; no selling, sublicensing, standalone redistribution or implied endorsement | **No**, not in a product | Must not ship in the app, the web dashboard or marketing. |
| Generic material maps (Poly Haven, ambientCG) | CC0 upstream, per `ASSETS-LICENSE.md` and `fetch_textures.py` | Yes (CC0) | The repo says a per-file provenance ledger "has not yet been reconstructed". Treat any texture without recorded provenance as restricted until it is verified. |
| `three` 0.186.0 | MIT | Yes | Keep the notice. |
| `@dimforge/rapier3d-compat` 0.20.0 | Apache-2.0 | Yes | Keep the NOTICE. Only used by the demo physics, which we will remove. |
| `@gltf-transform/core` 4.5.0, `gl-matrix` 3.4.4, `pngjs` 7.0.0, `vite` 8.3.5, `@types/three` | MIT | Yes | Dev-time only. |
| `typescript` 7.0.2 | Apache-2.0 | Yes | Dev-time. |
| Python skill deps: Pillow, NumPy, Open3D | MIT-CMU (HPND-style), BSD-3, MIT | Yes | Open3D's bundled third-party components have their own licenses. Review them if we ship Open3D binaries. See `legal-and-licensing.md`. |
| Apple frameworks (ARKit, RoomPlan, RealityKit, SceneKit, SwiftData) | Apple SDK agreement | Yes, in apps | RoomPlan output (USDZ/JSON) is ours to process. There are no redistribution issues for generated data. |

npm license data comes from `package-lock.json`. The licenses of future dependencies (CGAL, LibreDWG, ODA, IfcOpenShell, OCCT, COLMAP, 3DGS and others) are covered in `legal-and-licensing.md` and `cad-format-feasibility.md`.

### Upstream branding still present

The following still carry upstream branding and must be replaced or removed before any public release:

- `README.md` (wesbos.github.io links, video)
- `apps/house-capture/README.md` (`com.wesbos.housecapture` log command, "3D Model Anything" Files-app folder)
- `apps/house-capture/release/*` (store metadata, site HTML, checklist)
- `data/web-assets/{privacy,support}.html`
- `apps/room-viewer/index.html`
- `demos/index.ts` ("Wes's office")
- `demos/office-v2/items/desk-gear.ts`, `shelf-props.ts`
- `docs/release-status.md`
- skill text
- Info.plist keys `HouseCapturePrivacyURL` / `HouseCaptureSupportURL`

`LICENSE` must **keep** the Wes Bos MIT notice. We add our own notice; we do not replace his.

### CI risk (action needed)

`.github/workflows/pages.yml` deploys the viewer to GitHub Pages on every push to `main`. On our fork, this publishes the office demo and its restricted assets under our account. **Recommendation:** disable it or retarget it before the next push to `main`. Founder approval is needed because this changes published content.

## 3. Architecture summary

```
iOS app (SwiftUI, iOS 17+, Swift 5 mode, target "Archisign")
  CaptureController (@MainActor, ~1.6k lines) ── one ARSession shared with headless RoomCaptureSession
     ├─ ScanView (ARSCNView delegate) → mesh anchors → CoverageEngine (serial queue, mailbox)
     ├─ DepthRecorder (≤5 fps: 256×192 f16 depth + conf + 640×480 JPEG)
     ├─ Photo selection (predicted blur, coverage gain, optional captureHighResolutionFrame)
     ├─ Relocalization (ARWorldMap + verification against saved mesh voxel index)
     └─ On finish: RoomBuilder → room JSON/USDZ, PLY mesh, photos.json, depth/frames.json,
        house.json, manifest.json, world map; StructureBuilder at session end
  HouseProject/HouseStore (house.json: zones, sessions, alignment, room history)
  SceneKit preview (photo-textured mesh, plan cut, 2-point measure, walkthrough)
  Archisign/ SwiftData layer (Project, Sketch, BoardItem, Approval); Project.siteID → house folder
Web viewer (Vite + Three.js): room-runtime (reusable), room-physics + play + knolling (demo)
Agent skill (scan-to-threejs): Python/JS helpers; a human/agent hand-authors Three.js geometry
```

The coordinate chain is `point_house = zone.toHouse × session.alignment.toZone × point_session` (`HouseProject.swift:129`). The on-disk format is documented in `apps/house-capture/README.md`.

## 4. How the key capabilities work today

| Capability | Current implementation | Assessment |
|---|---|---|
| Room scanning | RoomPlan runs headless on a shared ARSession. The config is mutated every 0.5 s to add `.meshWithClassification` + `.sceneDepth` (`CaptureController.swift:1092`) | **Works on device, but relies on undocumented behaviour** ("verified on device"). An iOS update could break it. Needs a regression test on every iOS beta. |
| LiDAR mesh | ARKit mesh anchors → per-vertex coverage → binary PLY with per-face class labels | Solid. |
| Posed photos | Auto-selected sharp frames (≤3024 px) with camera-to-world pose + intrinsics. Optional high-res stills | Solid, and a differentiator for texture mapping and evidence. |
| Depth | 256×192 Float16 + confidence + RGB, up to 5 fps | Good input for TSDF fusion and uncertainty modelling. |
| Coverage / quality | Photo-coverage score per vertex (range, angle, occlusion, sharpness), live red/green overlay, finish recommendation | Solid. Reuse it as a scan-quality metric. |
| Multi-room | Rooms share a frame within a session. Zones are capped at about 4 rooms / 35 MB maps | Works. Whole-property capture needs zone alignment. |
| Multi-session alignment | ARWorldMap relocalization + verification. Otherwise **manual doorway alignment**. No ICP (comments mention a "Mac pipeline" that is not in the repo) | Gap. Automatic registration is required for whole-property and multi-floor capture. |
| Pause/resume, tracking recovery | Implemented, with gating and user guidance | Good. Recovery is "not guaranteed" (README). |
| Thermal/memory/storage | Budgets, throttling, storage reserves | Good. |
| Measurement | 2-point mesh tape in the preview; floor/ceiling height histograms (`PLYMesh.levels`); shoelace area in web `layout.ts`; skill CLIs print numbers for an agent | **Insufficient.** No persisted measurements, uncertainty, snapping, provenance, AR live measure or Quick Measure. |
| Reconstruction | `reconstruct_bundle.py`: Open3D TSDF + photo colouring (offline, manual). Final models are **hand-authored by an agent** in Three.js | **Not productizable.** Replace it with an automated pipeline. |
| Web viewer | Three.js runtime with rendering utilities; demo-specific physics/game code | Reuse `room-runtime` types/walls/render/batch and the SVG plan. Drop the rest. |
| Persistence/sync | Files + SwiftData. CloudKit set to `.automatic` but no entitlements, so inactive. `fatalError` on store failure | Needs a sync design (see `system-design.md`). |
| Import/export | ZIP via share sheet. Import with path-escape and symlink checks | Good security hygiene. |
| Tests | `-selftest` launch mode (Debug only). Python unittest (7 cases). No XCTest target | Add XCTest + CI iOS build. |

## 5. Reusable vs experimental vs unsuitable

**Reuse (keep behaviour, refactor structure):**
- capture orchestration
- coverage engine
- photo selection
- depth recording
- relocalization verification (`ZoneReference.check` / `SurfaceIndex`, which also works as a registration QA metric)
- bundle format `house-capture/5` as the immutable evidence layer
- import hardening
- diagnostics
- PLY reader/writer
- `bundle_to_room.py` and `house_to_rooms.py` logic (ported)
- `room-runtime` core
- SwiftData project layer

**Experimental or caveated:**
- mutating RoomPlan's AR configuration
- drift on long sessions (the README documents an unexplained "October 6 drift failure")
- manual doorway alignment
- Open3D macOS TSDF workaround
- high-res still capture under load

**Unsuitable for the product:**
- agent-in-the-loop Three.js modeling as the production path
- `room-physics`, `play/*`, `knolling*`, `demos/office-*`
- office-tuned `materials.ts` colours
- upstream release site/metadata

## 6. Technical debt (prioritised)

1. `CaptureController` is a god object. Split it into session, photo, depth, map and persistence services before adding Quick Measure and live measurement.
2. Non-atomic writes: `saveRoom`, `savePhotos`, `writePLY`, `DepthRecorder.save`. Depth writes are not drained at room finish. Risk: corrupt evidence after a crash.
3. Stringly-typed alignment methods → enums.
4. Swift 5 mode with many `@unchecked Sendable` types. Plan a Swift 6 strict-concurrency migration.
5. No file protection class, so scans use the iOS default protection. `UIFileSharingEnabled` exposes all scans and world maps in Files. "Share whole house" includes world maps.
6. Sign-off approvals have no content hash or tamper evidence, and their status can be reset.
7. No XCTest target and no iOS CI job.
8. `fatalError` on SwiftData store open.

## 7. Recommendations

| Component | Verdict |
|---|---|
| Capture engine | **Keep**, refactor incrementally in M1 with atomic writes and file protection |
| Bundle format | **Keep** as L0 evidence. Add the ASG engineering layer (`docs/architecture/spatial-data-model.md`) |
| Measurement | **Replace** with the deterministic measurement core (`docs/architecture/measurement-engine.md`). Port the useful heuristics (height histograms, wall-plane binning, room-frame heading) |
| Reconstruction | **Replace** the agent workflow with an automated server pipeline (`docs/architecture/reconstruction-pipeline.md`). Keep the TSDF script as a prototype reference |
| Multi-session alignment | **Augment** with automatic registration and a residual report. Keep manual alignment as a fallback |
| Web viewer | **Keep** `room-runtime` parts. **Remove** the demo/game packages from the product build (archive them on a branch) |
| SwiftData | **Keep/extend**, with scan, measurement and media entities indexed locally. Large assets go to object storage, not CloudKit (decision pending: `system-design.md`) |
| CI | Disable or retarget Pages (founder approval). Add an iOS build + XCTest job. Extend the `audit-public.py` allowlist for docs |
| Branding/licensing | Purge upstream branding. Keep the MIT notice. Build a texture provenance ledger. Exclude `data/` from all product builds |
