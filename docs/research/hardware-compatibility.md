# Hardware compatibility: devices, capability detection, laser meters, 360° cameras

Status: M0 research · Verified: 2026-12-12 · Scope: iPhone/iPad capture hardware and external accessories for Archisign

Companion document: `scanning-technologies.md`, which covers frameworks, scanning modes, element detection and failure modes. Source IDs that start with A, K, R, W, M, V or VI are listed there. This document adds its own IDs, which start with H, P, L, C or X, in §8.

## How to read this document

- Every claim cites a source ID. Each source was opened and checked on **2026-12-12** ("verified 2026-12-12") unless it is marked **Unverified**.
- **Engineering judgment** marks our own reasoning, not a sourced fact.
- Each capability gets exactly one of these classifications:
  `Verified and feasible` · `Requires commercial licensing` · `Requires partner approval` · `Requires physical-device testing` · `Requires professional human assistance` · `Experimental` · `Not currently feasible`.

## 1. Key findings

1. **LiDAR is still limited to the Pro iPhones and iPad Pro.** In the current lineup (apple.com, 2026-12-12), only **iPhone 18 Pro / 18 Pro Max** and **iPad Pro (M5)** have a LiDAR Scanner [H3, H4, H5].
   - The new **iPhone Duo** foldable has no LiDAR. Its sensors list starts with Touch ID [H6].
   - **iPhone Air, iPhone 17, iPhone 17e, iPhone 16, iPad Air (M4), iPad (A16) and the new iPad mini (A20 Pro)** also have no LiDAR [H7–H13].
2. **LiDAR history, per Apple's identification pages [H1, H2]:**
   - iPhone: 12 Pro (2020) through 18 Pro (2026), every Pro and Pro Max.
   - iPad Pro: every model since 11-inch (2nd gen) and 12.9-inch (4th gen), both 2020.
3. **iOS 27 supports the same iPhones as iOS 26**, back to iPhone 11 and iPhone SE (2nd gen) [H14, secondary source]. Apple's own iOS 27 compatibility page could not be retrieved (**Unverified**). The iPadOS 27 device list is **Unverified**.
4. **Laser meters:** no major brand (Leica, Bosch, STABILA, Hilti, DeWalt/Stanley) publishes an open developer SDK or a BLE protocol spec that we could find. magicplan integrates more than 20 meters through partnerships with six manufacturers [L1, L2]. **Plan on partner approval.**
5. **360° cameras:**
   - **Ricoh THETA** is open: the THETA Web API v2.1 (OSC-based) and the MIT-licensed `theta-client`, which has native iOS support [C1, C2].
   - **Insta360's** iOS SDK has to be applied for, and each camera must be activated with an Insta360-issued App ID and secret [C3].

## 2. LiDAR-equipped devices (complete through 2026-12-12)

### iPhone [H1, H3]

| Model | Year | LiDAR | Notes |
|---|---|---|---|
| iPhone 12 Pro, 12 Pro Max | 2020 | Yes | First LiDAR iPhones [H1] |
| iPhone 13 Pro, 13 Pro Max | 2021 | Yes | [H1] |
| iPhone 14 Pro, 14 Pro Max | 2022 | Yes | [H1] |
| iPhone 15 Pro, 15 Pro Max | 2023 | Yes | [H1] |
| iPhone 16 Pro, 16 Pro Max | 2024 | Yes | [H1] |
| iPhone 17 Pro, 17 Pro Max | 2025 | Yes | [H1]. Not in the current apple.com lineup [H3] |
| iPhone 18 Pro, 18 Pro Max | 2026 | Yes | A20 Pro chip. Spec sheet lists "LiDAR Scanner" [H4] |

### iPad [H2, H5]

| Model | Year | LiDAR | Notes |
|---|---|---|---|
| iPad Pro 11-inch (2nd gen), 12.9-inch (4th gen) | 2020 | Yes | First LiDAR devices. LiDAR range "up to 5 meters" [H2, X1] |
| iPad Pro 11-inch (3rd gen), 12.9-inch (5th gen) | 2021 | Yes | [H2]. Minimum iPad for Object Capture ("iPad Pro 2021") [W5] |
| iPad Pro 11-inch (4th gen), 12.9-inch (6th gen) | 2022 | Yes | [H2] |
| iPad Pro 11-inch and 13-inch (M4) | 2024 | Yes | [H2] |
| iPad Pro 11-inch and 13-inch (M5) | 2025 | Yes | Current lineup [H2, H5] |

### Current non-LiDAR devices on sale (apple.com, 2026-12-12)

| Device | Chip | Sensors relevant to us | Source |
|---|---|---|---|
| iPhone Duo (foldable, 2026) | A20 Pro | Touch ID, barometer. **No LiDAR** | [H6, H1] |
| iPhone Air | A19 Pro | Barometer. No LiDAR | [H7] |
| iPhone 17 | A19 | Barometer. No LiDAR | [H8] |
| iPhone 17e (2026) | A19 | Barometer. No LiDAR | [H9, H1] |
| iPhone 16 | A18 | Barometer. No LiDAR | [H10] |
| iPad Air (M4) | M4 | Barometer. No LiDAR | [H11] |
| iPad (A16) | A16 | Barometer. No LiDAR | [H12] |
| iPad mini (new) | A20 Pro | Barometer. No LiDAR | [H13] |

### Non-LiDAR iPhones that still get iOS 27 [H14, secondary]

iPhone 11, 11 Pro, 11 Pro Max; SE (2nd gen and later); 12, 12 mini; 13, 13 mini; 14, 14 Plus; 15, 15 Plus; 16, 16 Plus; 16e; 17; Air. Add the devices that shipped with iOS 27: 17e and Duo [H1].

Our deployment target is iOS 17, so some older devices (for example iPhone XS/XR) may install the app while running iOS 17 or 18. That exact device list is **Unverified**.

## 3. Runtime capability detection (Swift sketch)

Every API below was checked in Apple's documentation (sources in `scanning-technologies.md` §9). Do not gate on model strings. Query the capabilities.

```swift
import ARKit
import RoomPlan
import RealityKit
import AVFoundation
import CoreMotion

struct CaptureCapabilities: Codable, Sendable {
    // LiDAR-class features
    let roomPlan: Bool            // RoomCaptureSession.isSupported (iOS 16) [A2]
    let meshClassification: Bool  // supportsSceneReconstruction(.meshWithClassification) (iOS 13.4) [K1]
    let sceneDepth: Bool          // supportsFrameSemantics(.sceneDepth) (iOS 14) [K2, K4]
    let smoothedSceneDepth: Bool  // supportsFrameSemantics(.smoothedSceneDepth) [K3]
    let avLiDARDepth: Bool        // .builtInLiDARDepthCamera (iOS 15.4) [V1]
    let objectCapture: Bool       // ObjectCaptureSession.isSupported (iOS 17) [R2]
    let photogrammetry: Bool      // PhotogrammetrySession.isSupported (iOS 17) [R4]
    // Any ARKit device
    let planeClassification: Bool // ARPlaneAnchor.isClassificationSupported (A12+) [K7]
    let highResStills: Bool       // recommendedVideoFormatForHighResolutionFrameCapturing != nil (iOS 16) [K11]
    let video4K: Bool             // recommendedVideoFormatFor4KResolution != nil (iOS 16) [K12]
    let geoTracking: Bool         // ARGeoTrackingConfiguration.isSupported; also checkAvailability per location [K9]
    // Sensors
    let relativeAltitude: Bool    // CMAltimeter.isRelativeAltitudeAvailable() [M1]
    let absoluteAltitude: Bool    // CMAltimeter.isAbsoluteAltitudeAvailable() (iOS 15; iPhone 12+) [M2]

    var hasLiDAR: Bool { sceneDepth && meshClassification }

    @MainActor
    static func current() -> CaptureCapabilities {
        typealias WT = ARWorldTrackingConfiguration
        return CaptureCapabilities(
            roomPlan: RoomCaptureSession.isSupported,
            meshClassification: WT.supportsSceneReconstruction(.meshWithClassification),
            sceneDepth: WT.supportsFrameSemantics(.sceneDepth),
            smoothedSceneDepth: WT.supportsFrameSemantics(.smoothedSceneDepth),
            avLiDARDepth: AVCaptureDevice.default(.builtInLiDARDepthCamera, for: .video, position: .back) != nil,
            objectCapture: ObjectCaptureSession.isSupported,
            photogrammetry: PhotogrammetrySession.isSupported,
            planeClassification: ARPlaneAnchor.isClassificationSupported,
            highResStills: WT.recommendedVideoFormatForHighResolutionFrameCapturing != nil,
            video4K: WT.recommendedVideoFormatFor4KResolution != nil,
            geoTracking: ARGeoTrackingConfiguration.isSupported,
            relativeAltitude: CMAltimeter.isRelativeAltitudeAvailable(),
            absoluteAltitude: CMAltimeter.isAbsoluteAltitudeAvailable()
        )
    }
}

// Runtime-variable conditions: poll these during capture, not once.
// - ProcessInfo.processInfo.thermalState: degrade at .serious or .critical [T1]
// - Vision DetectLensSmudgeRequest (iOS 26+, A14/M1+): warn about a dirty lens [VI2]
// - ARGeoTrackingConfiguration.checkAvailability(completionHandler:): per location [K9]
```

Notes:
- Record `CaptureCapabilities` in each scan bundle. Support and QA can then explain why a scan lacks mesh or depth.
- The simulator returns `false` for every LiDAR check. Capability logic itself needs on-device tests. Classification: **Requires physical-device testing**.

## 4. Feature-by-device-class matrix

Device classes:
- **L-Phone**: LiDAR iPhone, 12 Pro and later.
- **L-Pad**: LiDAR iPad Pro, 2020 and later.
- **N**: non-LiDAR iPhone or iPad on iOS 17+.
- **Mac**: an Apple-silicon Mac for processing.

| Capability | L-Phone | L-Pad | N | Mac | Source |
|---|---|---|---|---|---|
| RoomPlan single and multi-room | Yes | Yes | No | Processing only (Mac Catalyst can decode and export) | [A1, A2, W1] |
| Scene mesh + classification | Yes | Yes | No | — | [K1] |
| `sceneDepth` / point clouds | Yes | Yes | No | — | [K2] |
| AVFoundation LiDAR depth photos | Yes | Yes | No | — | [V1] |
| Object Capture on device | Yes | 2021+ only | No | — | [W5, W6] |
| Photogrammetry processing | On device (iOS 17) | On device (2021+) | No | Yes: GPU with at least 4 GB and ray tracing | [R3, R5] |
| Plane detection + classification | Yes | Yes | Yes (A12+) | — | [K7] |
| High-res posed stills | Yes | Yes | Yes (format-dependent) | — | [K10, K11] |
| 4K AR video | Yes (iPhone 11+) | M1+ iPad Pro only | iPhone 11+ only | — | [W3] |
| Geotracking | Yes (GPS) | Cellular models only. Wi-Fi iPads have no GPS [H5] | GPS models | — | [K9, H5] |
| Barometer (relative altitude) | Yes | Yes | Yes on current models | — | [M1, H4–H13] |
| Absolute altitude | Yes (iPhone 12+) | Unverified | iPhone 12+ | — | [M2] |
| Monocular depth (Core ML) | Yes | Yes | Yes | Yes | [ML2] |

## 5. Laser distance meters

| Brand / models | Public SDK or protocol? | Evidence | How competitors integrate | Classification |
|---|---|---|---|---|
| **Leica DISTO** (D1, D2 v1, D110, D510, D810, X3, X4, X6, E7500i are magicplan-tested) | No public SDK found. A community gist names a proprietary BLE service UUID `3ab10100-…` (**unofficial**). An Android `ch.leica.sdk` log suggests a private SDK exists (**Unverified**) | [L1, L3, L4] | magicplan PrecisionLink. Leica named as partner [L1, L2] | Requires partner approval |
| **Bosch GLM / PLR "C" models, Blaze** (GLM 50 C, GLM 100 C, GLM 150-27 C, PLR 40/50 C and others) | No official SDK found. A third-party Python re-implementation of the GLM 100 C protocol exists (`pymtprotocol`, no license stated). Bosch's first-party app is MeasureOn | [L5, L6, L1] | magicplan. Bosch named as partner [L1, L2] | Requires partner approval |
| **STABILA** LD 250 BT, LD 520, LD 530 BT (Bluetooth 5.0) | No SDK or GATT spec found. First-party app: STABILA Measures II. A "keyboard mode" in the brochure is **Unverified** | [L7, L1] | magicplan. STABILA named as partner [L2] | Requires partner approval |
| **Hilti** PD-I | No SDK found (**Unverified**) | [L1, L2] | magicplan. Hilti named as partner [L2] | Requires partner approval |
| **DeWalt** DWHT78200-XJ, DW03201; **Stanley** TLM 99s, TLM 165s | No SDK found (**Unverified**) | [L1, L2] | magicplan. Stanley/DeWalt named as partner [L2] | Requires partner approval |
| **Milwaukee** laser distance meters | No Bluetooth distance meter found. Product pages list none (**Unverified**) | [L8] | None found | Not currently feasible |
| **Others** (Mileseey S50C/S50R "magicplan Edition", Johnson Level LDM330, REEKON T1 digital tapes) | No SDK found (**Unverified**) | [L1] | magicplan | Requires partner approval |

Engineering judgment:
- Reverse-engineering a vendor BLE protocol from community code carries legal and terms-of-service risk, and firmware updates can break it. Use it only for an internal prototype, never in a shipped product, unless the vendor approves.
- Apple's MFi program is **not** needed for BLE (Core Bluetooth) accessories. Whether any of these vendors requires MFi is **Unverified**.

## 6. 360° cameras

| Camera / API | Access | Licensing | Supported models | Classification |
|---|---|---|---|---|
| **Ricoh THETA Web API v2.1** (OSC-based, over Wi-Fi HTTP) | Public spec on GitHub. No registration mentioned | License not stated on the spec page | THETA S and later. THETA A1 has separate docs | Verified and feasible [C1] |
| **Ricoh `theta-client`** (Kotlin Multiplatform; iOS XCFramework) | Public GitHub | **MIT** | A1, X, Z1, V, SC, S (firmware 01.62+) | Verified and feasible [C2] |
| **Insta360 iOS SDK** (`INSCameraSDK`, v1.9.2 branch, last push 2026-07-13) | Apply at insta360.com/sdk/apply. Camera activation needs an Insta360-issued App ID and secret | Terms not public (**Unverified**) | X5, X4 Air, X4, X3, ONE X2, ONE X, ONE RS, ONE RS 1-Inch | Requires partner approval [C3] |

How competitors use 360° and LiDAR:

| Competitor | Capture hardware | Source |
|---|---|---|
| **Matterport** | Own Pro3/Pro2 cameras. Also third-party 360° cameras turned into 3D walkthroughs, including Ricoh Theta X, Z1, V and Insta360 X4, X5, One X | [C4] |
| **OpenSpace** | 360° cameras with a mobile app for construction capture. Also LiDAR iPhone/iPad "3D Scan", claimed "two-inch accuracy" | [C5] |
| **Cupix** | 360° video turned into "measurable 3D maps" | [C6] |
| **CubiCasa** | Phone video scanning. Claims 95–97% average accuracy, higher on LiDAR devices | [C7] |
| **magicplan** | LiDAR/camera floor plans plus PrecisionLink Bluetooth laser meters (20+ models) | [L1, L2] |

## 7. Recommendations

1. **Tiered product by capability, not by model:**
   - **Pro Scan** needs `hasLiDAR` and `roomPlan`. This covers iPhone 12 Pro and later, and iPad Pro 2020 and later.
   - **Assisted Plan** runs on any A12+ device: classified planes, corner taps, a laser meter, photos.
   - **Object** needs `objectCapture`, or a Mac for processing.
2. **Tell users plainly that the flagship iPhone Duo and iPhone Air have no LiDAR** [H6, H7]. Recommend iPhone 18 Pro or iPad Pro M5 for professional work.
3. **Laser meters:**
   - Open partner conversations with **Leica and Bosch** first, as the largest installed base (Engineering judgment), then STABILA and Hilti.
   - Until partners approve, support manual entry. Test whether any meter's HID keyboard mode types into our fields. Classification: **Requires physical-device testing**.
4. **360°:** start with **Ricoh THETA through MIT `theta-client`** [C2]. Apply to the Insta360 SDK in parallel [C3].
5. **Processing:** budget for Apple-silicon Mac capacity (CI or cloud Mac) if we offer exterior or object photogrammetry beyond on-device quality [R5].
6. **Test matrix (minimum):**
   - iPhone 12 Pro (oldest LiDAR)
   - iPhone 15 Pro or 16 Pro
   - iPhone 18 Pro
   - iPad Pro 2020
   - iPad Pro M4 or M5
   - One non-LiDAR phone (iPhone 17 or Air)

## 8. Sources (all verified 2026-12-12 unless noted)

**Apple devices**
- [H1] Identify your iPhone model: https://support.apple.com/en-us/108044 (verified 2026-12-12)
- [H2] Identify your iPad model: https://support.apple.com/en-us/108043 (verified 2026-12-12)
- [H3] iPhone lineup: https://www.apple.com/iphone/ (verified 2026-12-12)
- [H4] iPhone 18 Pro / Pro Max specs: https://www.apple.com/iphone-18-pro/specs/ (verified 2026-12-12)
- [H5] iPad Pro specs: https://www.apple.com/ipad-pro/specs/ ; lineup https://www.apple.com/ipad/ (verified 2026-12-12)
- [H6] iPhone Duo specs: https://www.apple.com/iphone-duo/specs/ (verified 2026-12-12)
- [H7] iPhone Air specs: https://www.apple.com/iphone-air/specs/ (verified 2026-12-12)
- [H8] iPhone 17 specs: https://www.apple.com/iphone-17/specs/ (verified 2026-12-12)
- [H9] iPhone 17e specs: https://www.apple.com/iphone-17e/specs/ (verified 2026-12-12)
- [H10] iPhone 16 specs: https://www.apple.com/iphone-16/specs/ (verified 2026-12-12)
- [H11] iPad Air specs: https://www.apple.com/ipad-air/specs/ (verified 2026-12-12)
- [H12] iPad specs: https://www.apple.com/ipad-11/specs/ (verified 2026-12-12)
- [H13] iPad mini specs: https://www.apple.com/ipad-mini/specs/ (verified 2026-12-12)
- [H14] 9to5Mac, "iOS 27: here are all the compatible iPhone models" (secondary source; Apple's page not retrieved): https://9to5mac.com/2026/06/08/ios-27-here-are-all-the-compatible-iphone-models/ (verified 2026-12-12)
- [X1] Apple Newsroom, 2020 iPad Pro with LiDAR (5 m range): https://www.apple.com/newsroom/2020/03/apple-unveils-new-ipad-pro-with-lidar-scanner-and-trackpad-support-in-ipados/ (verified 2026-12-12)

**Laser meters**
- [L1] magicplan, supported laser distance meters: https://help.magicplan.app/laser-distance-meters ; integration pages https://magicplan.app/integrations/leica-disto-laser-measures and https://magicplan.app/integrations/bosch-laser-measures (verified 2026-12-12)
- [L2] magicplan PrecisionLink press release (20+ meters; partners Bosch, Leica, Stabila, Stanley/DeWalt, Hilti, Johnson Level): https://www.claimsjournal.com/services/newswire/2025/04/08/329930.htm (verified 2026-12-12)
- [L3] Community gist with the Leica DISTO BLE service UUID (unofficial; seen in search results, gist not opened, so **Unverified**): https://gist.github.com/AppWerft/34f4a7abf023fc0c3e05a24bf91b0bba
- [L4] Leica DISTO Plan (first-party app): https://apps.apple.com/us/app/id1361178866 (seen in search results only; **Unverified**)
- [L5] pymtprotocol, third-party Bosch GLM 100 C BLE re-implementation: https://github.com/piannucci/pymtprotocol (verified 2026-12-12)
- [L6] Bosch MeasureOn: https://apps.apple.com/us/app/bosch-measureon/id1515070546 ; Bosch Sensortec community thread asking for GLM APIs, with no answer seen: https://community.bosch-sensortec.com/mems-sensors-forum-jrmujtaw/post/bosch-glm-plm-device-apis-for-use-in-angular-web-app-rEwAcl8ndHI7ddZ (both seen in search results only; **Unverified**)
- [L7] STABILA LD 530 BT product page: https://www.stabila.com/en/products/details/ld-530-bt-laser-distance-measurer.html ; STABILA Measures II: https://apps.apple.com/ca/app/id6449426645 (seen in search results only; **Unverified**)
- [L8] Milwaukee laser distance meters, e.g. https://www.milwaukeetool.com/products/details/330-laser-distance-meter/48-22-9803 (seen in search results only; **Unverified**)

**360° cameras and competitors**
- [C1] RICOH THETA API specs: https://github.com/ricohapi/theta-api-specs (verified 2026-12-12)
- [C2] RICOH theta-client (MIT): https://github.com/ricohapi/theta-client (verified 2026-12-12)
- [C3] Insta360 iOS SDK README (branch V1.9.2): https://github.com/Insta360Develop/iOS-SDK (verified 2026-12-12)
- [C4] Matterport, 360 cameras: https://matterport.com/cameras/360-cameras (verified 2026-12-12)
- [C5] OpenSpace Capture: https://www.openspace.ai/products/capture/ (verified 2026-12-12)
- [C6] Cupix: https://www.cupix.com/ (verified 2026-12-12)
- [C7] CubiCasa: https://www.cubi.casa/ (verified 2026-12-12)

Apple API sources [A*, K*, R*, W*, M*, V*, VI*, T*, ML*] are listed in `scanning-technologies.md` §9 (verified 2026-12-12).
