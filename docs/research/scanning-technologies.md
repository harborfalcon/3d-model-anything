# Scanning technologies: frameworks, modes, element detection, failure modes

Status: M0 research · Verified: 2026-12-12 · Scope: iOS/iPadOS capture for Archisign (deployment target iOS 17, iOS 27 SDK)

Companion document: `hardware-compatibility.md` (devices, runtime capability checks, laser meters, 360° cameras).

## How to read this document

- Every factual claim cites a source ID in square brackets, for example **[A6]**. Section 9 lists each source with its URL. Every source was opened and checked on **2026-12-12** ("verified 2026-12-12"), unless it is marked **Unverified**.
- Apple doc pages were read through Apple's documentation JSON. That JSON carries the same text and the "introduced in" availability shown on the human page.
- Text marked **Engineering judgment** is our reasoning from the sources. It is not a quoted fact.
- Each capability gets **exactly one** of these classifications:
  `Verified and feasible` · `Requires commercial licensing` · `Requires partner approval` · `Requires physical-device testing` · `Requires professional human assistance` · `Experimental` · `Not currently feasible`.

## 1. Executive summary

1. **RoomPlan has not changed since iOS 17.** We crawled 273 RoomPlan doc pages. No RoomPlan symbol is marked as introduced in iOS 18, 26 or 27 [A1, crawl 2026-12-12]. Multi-room merge (`StructureBuilder`), custom `ARSession`, `story`, `sections`, `floors`, `polygonCorners` and object attributes all date from iOS 17 [A10, A14, W2]. Plan on today's RoomPlan feature set. Do not wait for new element types.
2. **What RoomPlan detects natively:**
   - Surfaces: walls, floors, doors (open or closed), windows and openings [A6].
   - 16 object categories, all as bounding boxes [A7], including stairs, storage, sink, toilet, bathtub and appliances.
   - **No ceilings, columns, beams, countertops, pipes or MEP equipment.**
   - ARKit's mesh classification adds `ceiling`, `door`, `window`, `seat` and `table` at mesh-face level [K5].
3. **Apple's own scale guidance:**
   - Single room: up to about 9 × 9 m [W1].
   - Multi-room: about 186 m² (2,000 sq ft) in total, and it "works best for single-floor residential houses" [W2].
   - Light: at least 50 lux [W1, W2].
   - Duration: avoid single scans over 5 minutes, because of battery and thermals [W1].
   - Hard limits surface as `exceedSceneSizeLimit` and `deviceTooHot` errors [A3, A11]. Apple does not publish the threshold values (**Unverified**).
4. **LiDAR range is about 5 m** [H1]. This rules out LiDAR-only facade capture. Exteriors need photogrammetry: Object Capture area mode, or Mac or server processing [W6, R5].
5. **iOS 27 ARKit addition:** high-frame-rate `trackingObjects`, which works only with the new `.referenceobject` format [K16, K17]. It is useful for tracking known objects. It is not a room-scanning feature.
6. **Non-LiDAR devices** cannot run RoomPlan, scene reconstruction, `sceneDepth` or on-device Object Capture [A2, K1, K2, W5]. They can still run ARKit plane detection and classification (A12+) [K7], posed photos and Core ML monocular depth [ML2]. Measurement-grade automatic floor plans from these devices are `Experimental`.

## 2. Frameworks

| Framework / API | What it gives Archisign | OS minimum | Device requirement | Key limitations | Classification |
|---|---|---|---|---|---|
| **SwiftUI** | App UI. Hosts `ARView` and `RoomCaptureView` through UIKit representables | iOS 13 [F1] | Any | `RealityView` needs **iOS 18** [F2]. With an iOS 17 target, use `ARView` or gate the code with `if #available` | Verified and feasible |
| **RoomPlan**: `RoomCaptureSession`, `RoomCaptureView`, `RoomBuilder` | Parametric room: walls, floors, doors, windows, openings, objects. USDZ export in parametric, mesh and model forms [A1, A13] | iOS 16; multi-room, custom ARSession, sections and story in iOS 17 [A1, A10, W2] | LiDAR (`RoomCaptureSession.isSupported`) [A2, W1] | Interior rooms only [A1]. Best results up to about 9 × 9 m and at least 50 lux. Mirrors, glass, high ceilings and dark surfaces cause problems [W1]. Objects come out as boxes [A8] | Verified and feasible |
| **RoomPlan** `StructureBuilder` / `CapturedStructure` | Merges several rooms into one structure. Supports different floor heights and floors [A10, A12] | iOS 17 [A10] | LiDAR | All rooms must share one coordinate space: a continuous ARSession or a relocalized `ARWorldMap` [A12, W2]. About 186 m² recommended [W2]. Errors include `invalidRoomLocation` and `exceedSceneSizeLimit` [A11] | Verified and feasible |
| **RoomPlan** custom ARSession: `init(arSession:)`, `stop(pauseARSession:)` | One ARSession for RoomPlan, mesh, depth and photos (our current design) [A2, W2] | iOS 17 [W2] | LiDAR | Only `ARWorldTrackingConfiguration` [W2]. Combining it with mesh and high-res capture raises thermal load (see §6) | Requires physical-device testing |
| **ARKit scene reconstruction** (`ARMeshAnchor`, `.meshWithClassification`) | Live triangle mesh with per-face classes: ceiling, door, floor, seat, table, wall, window, none [K5, K14] | iOS 13.4 [K1] | LiDAR [K1] | Mesh updates are not real time. Apple says they are "not intended to reflect in real time" [K14]. No textures | Verified and feasible |
| **ARKit `sceneDepth` / `smoothedSceneDepth`** | Per-frame LiDAR depth plus a confidence map. Gives point clouds and per-photo depth [K2, K3, K13] | iOS 14 [K2] | LiDAR [K2, K4] | 256 × 192 depth in ARKit [W7]. Accuracy drops on reflective or absorbent surfaces [W4] | Verified and feasible |
| **ARKit plane detection + classification** | Planes labelled wall, floor, ceiling, table, seat, door or window [K6] | iOS 12 [K6] | A12+ for classification [K7]. **Works without LiDAR** | Coarse planes with no openings geometry | Verified and feasible |
| **ARKit `ARWorldMap`** | Save and restore a session for pause/resume and multi-day multi-room scans [K8, A12] | iOS 12 [K8] | World tracking | Relocalization needs the user back at a mapped spot [A12]. Success depends on the scene | Requires physical-device testing |
| **ARKit geotracking** (`ARGeoTrackingConfiguration`) | Lat/long anchors to georeference exteriors [K9] | iOS 14 [K9] | A12+ with cellular GPS [K9] | Outdoor only. Limited to listed cities. Needs internet. No imagery for gated or pedestrian-only areas [K9] | Requires physical-device testing |
| **ARKit high-res frames + 4K** (`captureHighResolutionFrame`, `recommendedVideoFormatFor4KResolution`) | Full-sensor stills with pose, out of band. 3840 × 2160 at 30 fps video [K10, K11, K12, W3] | iOS 16 [K10] | 4K on iPhone 11+ and M1+ iPad Pro [W3] | A capture may fail if one is already running [K10]. Image retention can degrade tracking [W3] | Verified and feasible |
| **ARKit object detection / tracking** (`detectionObjects`; `trackingObjects`) | Recognize known, pre-scanned objects. Not generic detection [K15, K16] | `trackingObjects` iOS 27 [K16] | Varies | Needs reference objects made in advance. `ARObjectScanningConfiguration` is development-only [K15] | Experimental |
| **RealityKit Object Capture**: `ObjectCaptureSession`, `ObjectCaptureView` | Guided object capture with LiDAR assist. Area mode for terrain and 2.5D surfaces [R1, W5, W6] | iOS 17 [R1] | iPhone 12 Pro / iPad Pro 2021 and later [W5, W6]. Check `isSupported` [R2] | Avoid reflective, transparent and thin objects [W5]. Areas over about 6 ft lose quality on device [W6] | Verified and feasible |
| **RealityKit `PhotogrammetrySession`** | Images to USDZ mesh, on device or on Mac. The Mac adds a custom detail level and up to 16k textures [R3, W5, W6] | iOS 17; macOS 12 [R3] | iOS: select LiDAR devices. Mac: GPU with at least 4 GB RAM and ray tracing [R5] | Apple-only runtime, so a Linux server cannot run it (**Engineering judgment**) | Verified and feasible |
| **AVFoundation `builtInLiDARDepthCamera`** | Higher-resolution depth than ARKit: streaming up to 320 × 240, photos with 768 × 576 depth [V1, W7] | iOS 15.4 [V1] | LiDAR | No world tracking. Better for single-shot depth photos than for scanning [W7] | Verified and feasible |
| **Core Motion `CMAltimeter`** | Relative altitude (barometer) to assign `story` and spot floor changes. Absolute altitude [M1, M2] | iOS 8; absolute iOS 15 [M1, M2] | Absolute altitude on iPhone 12 and later [M2] | Needs `NSMotionUsageDescription` [M1]. Weather and HVAC pressure drift is likely (**Engineering judgment**) | Requires physical-device testing |
| **Vision** | Foreground instance masks (iOS 17) [VI3], image feature prints for photo dedup and loop hints [VI4], lens-smudge detection (iOS 26, A14+/M1+) [VI2] | Varies | Varies | Generic only: no architectural classes | Verified and feasible |
| **Core ML** | Custom detectors (MEP, fixtures, columns) and monocular depth. Apple publishes Depth Anything V2 Core ML, about 26 ms on iPhone 16 Pro [ML1, ML2] | iOS 11 [ML1] | Any (Neural Engine preferred) | Depth Anything V2 Small is Apache-2.0. Base/Large/Giant are **CC-BY-NC-4.0**, so not usable commercially [ML3]. Monocular depth is relative, so metric scale needs an anchor (**Engineering judgment**) | Experimental |
| **Metal** | GPU depth fusion (TSDF), point-cloud rendering, texture projection [G1] | iOS 8 [G1] | Any | Custom engineering | Verified and feasible |
| **SwiftData + CloudKit** | Local project store plus iCloud sync [D1] | iOS 17 [D2] | Any | No unique constraints. Relationships must be optional. Schema is additive-only after production [D1]. Large blobs belong in `.externalStorage` or `CKAsset`, not in the record [D2, D3]. Not a scan-upload channel (**Engineering judgment**) | Verified and feasible |
| **Background `URLSession`** | Upload continues after suspension or termination [N1, N2] | iOS 8 [N2] | Any | Uploads must come **from a file**. Force-quit cancels transfers [N1, N2]. Resumable chunking needs our own server protocol (**Engineering judgment**) | Verified and feasible |
| **`ProcessInfo.thermalState`** | Lets the app drop to a lighter capture profile when the device runs hot [T1] | iOS 11 [T1] | Any | — | Verified and feasible |

## 3. Scanning modes: feasibility

| Mode | Approach | Evidence | Classification |
|---|---|---|---|
| **Object** (LiDAR device) | `ObjectCaptureSession` + on-device `PhotogrammetrySession`. Optional Mac processing for higher detail | [R1, R3, W5] | Verified and feasible |
| **Object** (non-LiDAR device) | Capture photos in-app, then reconstruct on a Mac with `PhotogrammetrySession` (macOS 12+). On-device Object Capture needs LiDAR models | [R3, R5, W5] | Requires physical-device testing |
| **Single room** | RoomPlan in our custom ARSession, plus mesh, depth and high-res photos | [A2, W1, W2] | Verified and feasible |
| **Multi-room, one floor** | Continuous ARSession + `stop(pauseARSession: false)` + `StructureBuilder`. `ARWorldMap` relocalization across sessions | [A12, W2] | Verified and feasible |
| **Whole property** (over 186 m², several units) | Several structures, each under the recommended size, aligned by our own registration. Apple's guidance stops at about 186 m² | [W2, A11] | Requires physical-device testing |
| **Multi-floor** | Each floor as its own structure. `story` tag from the barometer. Floors aligned through the stair scan or by manual control points. The docs say structures support rooms on different floors [A12], but WWDC23 says multi-room works best on a single floor [W2] | [A12, A14, W2, M1] | Experimental |
| **Interior** (residential) | RoomPlan's design target ("typical household") | [W1] | Verified and feasible |
| **Interior** (commercial or industrial: high bays, open plan) | High ceilings can exceed LiDAR range [W1]. About 5 m range [H1]. The 9 × 9 m room guidance [W1] | [W1, H1] | Experimental |
| **Exterior / facades** (measurement-grade) | Object Capture area mode or photo capture, then Mac or server photogrammetry. Geotracking only for coarse georeference in supported cities. Scale from LiDAR near the ground or from a laser meter | [W6, K9, H1] | Experimental |
| **Exterior / facades** (survey-grade, certified) | Terrestrial laser scanner or total station run by a surveyor | Engineering judgment | Requires professional human assistance |
| **LiDAR vs camera-only** | LiDAR: RoomPlan, mesh, depth. Camera-only: classified planes [K7], manual corner capture, posed photos, Core ML depth (relative) [ML2] | [A2, K1, K7, ML2] | Experimental (camera-only automation) |
| **Point cloud capture** | Unproject `sceneDepth` using the confidence map, filtering to medium/high confidence [K13, W4] | [K2, K13, W4] | Verified and feasible |
| **Meshing** | `ARMeshAnchor` export (already in our code) | [K14] | Verified and feasible |
| **Textured models** | Project posed high-res frames onto the mesh (custom Metal or offline step), or Object Capture for objects | [K10, R3] | Verified and feasible |
| **Scan merging** | Same session or relocalized session → `StructureBuilder`. Cross-session mesh alignment needs custom ICP/registration (Engineering judgment) | [A12, A11] | Requires physical-device testing |
| **Pause / resume** | Save `ARWorldMap` on pause. Restore with `initialWorldMap` and coach the user until tracking leaves `.relocalizing` | [A12, K8, W2] | Requires physical-device testing |
| **Coverage / quality assessment** | `RoomCaptureSession.Instruction` coaching [A2], `confidence` per surface and object [A4], depth `confidenceMap` [K13], lens smudge score [VI2], thermal state [T1] | as cited | Verified and feasible |
| **Offline capture** | All capture and RoomPlan processing run on device. Only geotracking needs a network [K9] | [A1, K9] | Verified and feasible |
| **Interrupted upload recovery** | Background `URLSession` upload tasks from files, re-attached by the same identifier after relaunch. Chunk each bundle so partial progress survives | [N1, N2] | Verified and feasible |

## 4. Element detection matrix

Legend:
- **Native-R**: RoomPlan type.
- **Native-A**: ARKit plane or mesh class.
- **Custom**: our own ML or geometry on mesh, depth and photos.
- **None**: not feasible today.

| Element | RoomPlan (iOS 17–27) | ARKit (iOS) | What it would take | Classification |
|---|---|---|---|---|
| Walls | **Native-R** `wall`. Curved walls via `curve`. Slanted or non-uniform walls via `polygonCorners` [A5, A6, W2] | Native-A plane `.wall`, mesh `.wall` [K5, K6] | — | Verified and feasible |
| Floors | **Native-R** `floor` / `floors` (iOS 17), polygon shape [A4, A6, W2] | Native-A `.floor` [K5, K6] | — | Verified and feasible |
| Ceilings | **None.** There is no ceiling surface category [A6] | Native-A mesh/plane `.ceiling` [K5, K6] | Fit a ceiling from mesh faces classed `.ceiling` plus wall tops. Out-of-range high ceilings stay missing [W1] | Verified and feasible |
| Doors | **Native-R** `door(isOpen:)` [A6] | Native-A `.door` [K5] | Swing direction and frame size are not provided → custom | Verified and feasible |
| Windows | **Native-R** `window` [A6] | Native-A `.window` [K5] | Sill height comes from transform and dimensions. Glass hurts depth [W1] | Verified and feasible |
| Openings | **Native-R** `opening` [A6] | — | — | Verified and feasible |
| Stairs | **Native-R** object `.stairs`, **bounding box only** [A7] | — | Tread and riser geometry from mesh (custom) | Experimental |
| Columns | None [A7] | None | Vertical-primitive fitting on the mesh plus a Core ML class | Experimental |
| Beams | None as an element. A wall with a beam appears as a non-uniform polygon [W2] | None | Ceiling-mesh segmentation | Experimental |
| Cabinets | Partial: `.storage` with `StorageType` attribute [A7, A8] | None | Split base and wall cabinets, fronts (custom) | Verified and feasible |
| Countertops | None. Sinks, ovens and dishwashers are "carved in" their parent [W2] | Mesh `.table` sometimes (Engineering judgment) | Horizontal-plane fitting at about 0.9 m inside a storage parent (custom) | Experimental |
| Furniture | **Native-R** bed, chair, sofa, table, storage, television, plus attributes (`ChairType`, `SofaType`, `TableType`…) [A7, A8] | `.seat`, `.table` [K5] | — | Verified and feasible |
| Appliances | **Native-R** dishwasher, oven, refrigerator, stove, washerDryer, television, fireplace [A7] | — | Water heaters, boilers and similar need custom ML | Verified and feasible |
| Bathroom fixtures | **Native-R** toilet, sink, bathtub [A7] | — | Showers, vanities, urinals and bidets need custom ML | Verified and feasible (listed types only) |
| Visible pipes | None | None | 2D detection on photos plus depth lifting. Thin structures are hard for LiDAR and Object Capture [W5] | Experimental |
| Visible MEP equipment (radiators, panels, vents, outlets, switches, luminaires) | None | None | Core ML detector on high-res posed frames, raycast to the mesh for 3D position. Needs a labelled dataset | Experimental |
| Room type | **Native-R** sections: living, kitchen, dining, bedroom, bathroom, unidentified [A9] | — | — | Verified and feasible |

**Gap summary.** Archisign needs these that are not native: ceilings (cheap, from ARKit mesh), stair geometry, columns, beams, countertops, extra bathroom fixtures, pipes and MEP. Everything beyond ceilings needs a custom ML + geometry pipeline and a labelled training set, and stays `Experimental` until it is benchmarked.

## 5. Accuracy notes

- Apple publishes **no accuracy specification** for RoomPlan, scene reconstruction or the LiDAR Scanner (**Unverified**: none found in the sources in §9).
- Apple does publish per-item `confidence` [A4] and depth `confidenceMap` [K13] values. Surface both to users.
- Professional measurement claims need our own ground-truth benchmark: laser meter and tape across reference rooms. Classification: **Requires physical-device testing**.

## 6. Known failure modes and mitigations

| Failure mode | Evidence | Mitigation |
|---|---|---|
| Mirrors, full-height glass, glazing | Apple names full-height mirrors and glass as a challenge [W1]. Reflective and transparent objects fail in Object Capture [W5]. Depth accuracy drops on reflective surfaces [W4] | Filter depth by confidence. Let the user mark glass manually. Take window sizes from RoomPlan `window`, not from the mesh |
| Very dark or absorbent surfaces | Very dark surfaces are hard to scan [W1]. High absorption lowers depth accuracy [W4] | Coaching. Use a laser meter for the critical dimensions |
| Sunlight / outdoors | LiDAR "works both indoors and outdoors" [H1]. Apple publishes no figures on degradation in bright sunlight (**Unverified**). Object Capture recommends overcast or shade outdoors [W6] | Treat outdoor LiDAR as **Requires physical-device testing**. Prefer photogrammetry outdoors |
| Low light | At least 50 lux recommended [W1, W2]. Object Capture warns about lighting [W5] | Check ARKit light estimate. Turn on the torch for photos |
| High ceilings, large spaces | High ceilings can exceed LiDAR range [W1]. About 5 m range [H1]. `exceedSceneSizeLimit` [A3, A11] | Split into structures. Laser meter for heights |
| Occlusion and clutter | Objects come out as bounding boxes [A8]. Hidden walls are inferred (**Engineering judgment**) | Coverage UI. Re-scan prompts |
| Repetitive or low texture | Object Capture: low-texture objects improved with LiDAR, still challenging [W5] | Rely on the LiDAR path. Add texture-rich anchors when relocalizing |
| Drift on long scans | Apple advises against single scans over 5 minutes [W1]. Tracking failures need relocalization [A12]. `worldTrackingFailure` error [A3] | One room per RoomCaptureSession. Save `ARWorldMap` per room |
| Thermal throttling | `deviceTooHot` error [A3]. Thermal guidance [W1]. `thermalState` API [T1] | Drop mesh or 4K when the state is `.serious` or worse. Pause capture |
| Memory | Retaining many 4K or high-res frames degrades tracking [W3] | Write frames to disk immediately. Never hold `ARFrame`s |
| App backgrounding | A new session gets an incompatible coordinate space, so relocalization is needed [A12] | Auto-save the world map on `scenePhase` change |
| Smudged lens | `DetectLensSmudgeRequest` (iOS 26) [VI2] | Warn before capture |

## 7. Recommendations

1. **Keep the single-ARSession architecture.** It is Apple's documented pattern for multi-room and relocalization [A12, W2]. Add thermal-aware degradation using `thermalState` and `deviceTooHot` [A3, T1].
2. **Treat RoomPlan as the parametric backbone and ARKit mesh as the evidence layer.** Derive ceilings from mesh `.ceiling` faces [K5]. Keep raw mesh, depth and posed photos so later ML (columns, beams, MEP, countertops) can re-run without re-scanning.
3. **Scope the MVP to residential interiors:** single floor, up to about 186 m² per structure, at least 50 lux [W1, W2]. Market multi-floor and commercial as beta.
4. **Exteriors:** photo-based capture (area-mode-style guidance) processed on Mac or Apple-silicon servers [R5, W6]. Do not promise LiDAR facades.
5. **Non-LiDAR devices:** offer a manual "corner-tap + laser meter" floor-plan mode on classified planes [K7] and photo documentation. Do not offer automatic 3D.
6. **Monocular depth:** only Depth Anything V2 **Small** (Apache-2.0) is commercially usable [ML3]. Use it for visualization or hole-filling, never for dimensions.
7. **Uploads:** a file-based, chunked background `URLSession` [N1]. Keep scan bundles out of SwiftData/CloudKit records. Use `.externalStorage` locally [D2].
8. **Build a benchmark set:** 10–20 reference rooms with laser-measured ground truth. Without it, no accuracy claim is defensible.

## 8. Open questions (Unverified)

- What are the numeric thresholds behind `exceedSceneSizeLimit` and `deviceTooHot`? Apple does not publish them.
- How well does RoomPlan perform on stairs between floors in one continuous session? It needs device testing.
- Does an iOS 27 point release add RoomPlan symbols? None appeared in the 2026-12-12 doc crawl.
- How does LiDAR degrade in direct sunlight? Apple publishes no figures.

## 9. Sources (all verified 2026-12-12 unless noted)

**RoomPlan**
- [A1] RoomPlan overview (plus a crawl of 273 RoomPlan doc pages; none introduced after iOS 17): https://developer.apple.com/documentation/roomplan (verified 2026-12-12)
- [A2] RoomCaptureSession: https://developer.apple.com/documentation/roomplan/roomcapturesession (verified 2026-12-12)
- [A3] RoomCaptureSession.CaptureError: https://developer.apple.com/documentation/roomplan/roomcapturesession/captureerror (verified 2026-12-12)
- [A4] CapturedRoom: https://developer.apple.com/documentation/roomplan/capturedroom (verified 2026-12-12)
- [A5] CapturedRoom.Surface: https://developer.apple.com/documentation/roomplan/capturedroom/surface (verified 2026-12-12)
- [A6] CapturedRoom.Surface.Category: https://developer.apple.com/documentation/roomplan/capturedroom/surface/category-swift.enum (verified 2026-12-12)
- [A7] CapturedRoom.Object.Category: https://developer.apple.com/documentation/roomplan/capturedroom/object/category-swift.enum (verified 2026-12-12)
- [A8] Captured Object Attributes: https://developer.apple.com/documentation/roomplan/captured-object-attributes (verified 2026-12-12)
- [A9] CapturedRoom.Section.Label: https://developer.apple.com/documentation/roomplan/capturedroom/section/label-swift.enum (verified 2026-12-12)
- [A10] StructureBuilder: https://developer.apple.com/documentation/roomplan/structurebuilder (verified 2026-12-12)
- [A11] StructureBuilder.BuildError: https://developer.apple.com/documentation/roomplan/structurebuilder/builderror (verified 2026-12-12)
- [A12] Scanning the rooms of a single structure: https://developer.apple.com/documentation/roomplan/scanning-the-rooms-of-a-single-structure (verified 2026-12-12)
- [A13] CapturedRoom.USDExportOptions: https://developer.apple.com/documentation/roomplan/capturedroom/usdexportoptions (verified 2026-12-12)
- [A14] CapturedRoom.story: https://developer.apple.com/documentation/roomplan/capturedroom/story (verified 2026-12-12)

**WWDC sessions**
- [W1] WWDC22 "Create parametric 3D room scans with RoomPlan": https://developer.apple.com/videos/play/wwdc2022/10127/ (verified 2026-12-12)
- [W2] WWDC23 "Explore enhancements to RoomPlan": https://developer.apple.com/videos/play/wwdc2023/10192/ (verified 2026-12-12)
- [W3] WWDC22 "Discover ARKit 6": https://developer.apple.com/videos/play/wwdc2022/10126/ (verified 2026-12-12)
- [W4] WWDC20 "Explore ARKit 4": https://developer.apple.com/videos/play/wwdc2020/10611/ (verified 2026-12-12)
- [W5] WWDC23 "Meet Object Capture for iOS": https://developer.apple.com/videos/play/wwdc2023/10191/ (verified 2026-12-12)
- [W6] WWDC24 "Discover area mode for Object Capture": https://developer.apple.com/videos/play/wwdc2024/10107/ (verified 2026-12-12)
- [W7] WWDC22 "Discover advancements in iOS camera capture": https://developer.apple.com/videos/play/wwdc2022/110429/ (verified 2026-12-12)

**ARKit**
- [K1] supportsSceneReconstruction(_:): https://developer.apple.com/documentation/arkit/arworldtrackingconfiguration/supportsscenereconstruction(_:) (verified 2026-12-12)
- [K2] sceneDepth: https://developer.apple.com/documentation/arkit/arconfiguration/framesemantics-swift.struct/scenedepth (verified 2026-12-12)
- [K3] smoothedSceneDepth: https://developer.apple.com/documentation/arkit/arconfiguration/framesemantics-swift.struct/smoothedscenedepth (verified 2026-12-12)
- [K4] supportsFrameSemantics(_:): https://developer.apple.com/documentation/arkit/arconfiguration/supportsframesemantics(_:) (verified 2026-12-12)
- [K5] ARMeshClassification: https://developer.apple.com/documentation/arkit/armeshclassification (verified 2026-12-12)
- [K6] ARPlaneAnchor.Classification: https://developer.apple.com/documentation/arkit/arplaneanchor/classification-swift.enum (verified 2026-12-12)
- [K7] ARPlaneAnchor.isClassificationSupported: https://developer.apple.com/documentation/arkit/arplaneanchor/isclassificationsupported (verified 2026-12-12)
- [K8] ARWorldMap: https://developer.apple.com/documentation/arkit/arworldmap (verified 2026-12-12)
- [K9] ARGeoTrackingConfiguration: https://developer.apple.com/documentation/arkit/argeotrackingconfiguration (verified 2026-12-12)
- [K10] captureHighResolutionFrame(completion:): https://developer.apple.com/documentation/arkit/arsession/capturehighresolutionframe(completion:) (verified 2026-12-12)
- [K11] recommendedVideoFormatForHighResolutionFrameCapturing: https://developer.apple.com/documentation/arkit/arconfiguration/recommendedvideoformatforhighresolutionframecapturing (verified 2026-12-12)
- [K12] recommendedVideoFormatFor4KResolution: https://developer.apple.com/documentation/arkit/arconfiguration/recommendedvideoformatfor4kresolution (verified 2026-12-12)
- [K13] ARDepthData: https://developer.apple.com/documentation/arkit/ardepthdata (verified 2026-12-12)
- [K14] ARMeshAnchor: https://developer.apple.com/documentation/arkit/armeshanchor (verified 2026-12-12)
- [K15] ARObjectScanningConfiguration: https://developer.apple.com/documentation/arkit/arobjectscanningconfiguration (verified 2026-12-12)
- [K16] trackingObjects (iOS 27): https://developer.apple.com/documentation/arkit/arworldtrackingconfiguration/trackingobjects (verified 2026-12-12)
- [K17] ARKit updates (June 2024–June 2026): https://developer.apple.com/documentation/updates/arkit (verified 2026-12-12). Note: the unified `SurfaceClassification` (June 2025) is **visionOS-only** [K18]
- [K18] SurfaceClassification: https://developer.apple.com/documentation/arkit/surfaceclassification (verified 2026-12-12)

**RealityKit**
- [R1] ObjectCaptureSession: https://developer.apple.com/documentation/realitykit/objectcapturesession (verified 2026-12-12)
- [R2] ObjectCaptureSession.isSupported: https://developer.apple.com/documentation/realitykit/objectcapturesession/issupported (verified 2026-12-12)
- [R3] PhotogrammetrySession: https://developer.apple.com/documentation/realitykit/photogrammetrysession (verified 2026-12-12)
- [R4] PhotogrammetrySession.isSupported: https://developer.apple.com/documentation/realitykit/photogrammetrysession/issupported (verified 2026-12-12)
- [R5] Creating 3D objects from photographs: https://developer.apple.com/documentation/realitykit/creating-3d-objects-from-photographs (verified 2026-12-12)

**AVFoundation and Core Motion**
- [V1] AVCaptureDevice.DeviceType.builtInLiDARDepthCamera: https://developer.apple.com/documentation/avfoundation/avcapturedevice/devicetype-swift.struct/builtinlidardepthcamera (verified 2026-12-12)
- [M1] CMAltimeter: https://developer.apple.com/documentation/coremotion/cmaltimeter (verified 2026-12-12)
- [M2] CMAltimeter.isAbsoluteAltitudeAvailable(): https://developer.apple.com/documentation/coremotion/cmaltimeter/isabsolutealtitudeavailable() (verified 2026-12-12)

**Vision and Core ML**
- [VI1] Vision updates: https://developer.apple.com/documentation/updates/vision (verified 2026-12-12)
- [VI2] DetectLensSmudgeRequest: https://developer.apple.com/documentation/vision/detectlenssmudgerequest (verified 2026-12-12)
- [VI3] VNGenerateForegroundInstanceMaskRequest: https://developer.apple.com/documentation/vision/vngenerateforegroundinstancemaskrequest (verified 2026-12-12)
- [VI4] VNGenerateImageFeaturePrintRequest: https://developer.apple.com/documentation/vision/vngenerateimagefeatureprintrequest (verified 2026-12-12)
- [ML1] Core ML: https://developer.apple.com/documentation/coreml (verified 2026-12-12)
- [ML2] Apple Core ML models (Depth Anything V2, DETR, FastViT): https://developer.apple.com/machine-learning/models/ (verified 2026-12-12)
- [ML3] Depth Anything V2 license section: https://github.com/DepthAnything/Depth-Anything-V2 (verified 2026-12-12)

**Data, networking, system and UI**
- [D1] Syncing model data across a person's devices: https://developer.apple.com/documentation/swiftdata/syncing-model-data-across-a-persons-devices (verified 2026-12-12)
- [D2] Schema.Attribute.Option.externalStorage: https://developer.apple.com/documentation/swiftdata/schema/attribute/option/externalstorage (verified 2026-12-12)
- [D3] CKAsset: https://developer.apple.com/documentation/cloudkit/ckasset (verified 2026-12-12)
- [N1] Downloading files in the background (background-transfer limits): https://developer.apple.com/documentation/foundation/downloading-files-in-the-background (verified 2026-12-12)
- [N2] URLSessionConfiguration.background(withIdentifier:): https://developer.apple.com/documentation/foundation/urlsessionconfiguration/background(withidentifier:) (verified 2026-12-12)
- [T1] ProcessInfo.ThermalState: https://developer.apple.com/documentation/foundation/processinfo/thermalstate-swift.enum (verified 2026-12-12)
- [G1] Metal / MTLDevice.supportsFamily(_:): https://developer.apple.com/documentation/metal/mtldevice/supportsfamily(_:) (verified 2026-12-12)
- [F1] SwiftUI: https://developer.apple.com/documentation/swiftui (verified 2026-12-12)
- [F2] RealityView (iOS 18): https://developer.apple.com/documentation/realitykit/realityview (verified 2026-12-12)
- [H1] Apple Newsroom, iPad Pro with LiDAR Scanner (5 m range, indoor/outdoor), 2020-03-18: https://www.apple.com/newsroom/2020/03/apple-unveils-new-ipad-pro-with-lidar-scanner-and-trackpad-support-in-ipados/ (verified 2026-12-12)
