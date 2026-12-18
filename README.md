<!-- faceonlive-brand:start -->
<p align="center">
  <a href="https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS"><img src="https://raw.githubusercontent.com/FaceOnLive/.github/main/profile/assets/faceonlive-banner.svg" alt="FaceOnLive" width="288" height="100"></a>
</p>

<p align="center">
<a href="https://solutions.faceonlive.si/docs?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS"><img src="https://raw.githubusercontent.com/FaceOnLive/.github/main/profile/assets/buttons/docs.svg" alt="Read the docs" width="137" height="28"></a>&nbsp;
<a href="https://huggingface.co/FaceOnLive"><img src="https://raw.githubusercontent.com/FaceOnLive/.github/main/profile/assets/buttons/demos.svg" alt="Try live demos" width="142" height="28"></a>&nbsp;
<a href="https://faceonlive.com/contacts/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS"><img src="https://raw.githubusercontent.com/FaceOnLive/.github/main/profile/assets/buttons/evaluation.svg" alt="Request evaluation" width="152" height="28"></a>
<br>
<a href="https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS"><img src="https://raw.githubusercontent.com/FaceOnLive/.github/main/profile/assets/agent-solutions-badge.png" alt="Agent Solutions" width="168" height="23" align="absmiddle"></a>&nbsp;
Self-hosted identity checks for AI agents via MCP and REST.
</p>
<div align="center"><a href="https://trendshift.io/repositories/405822?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-405822" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/405822/daily?language=Swift" alt="FaceOnLive%2FFace-Recognition-SDK-iOS | Trendshift" width="250" height="55"/></a></div>
<p align="center"><sub><b>On-device face recognition, 1:N identification and passive liveness detection SDK for iOS (Swift, xcframework). Offline, no cloud. FaceOnLive.</b></sub></p>

> Part of the [FaceOnLive](https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS) on-premises identity verification suite · [solutions.faceonlive.si](https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS) · [Face-Recognition-SDK-iOS on GitHub](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS)
<!-- faceonlive-brand:end -->

# FaceOnLive Face Recognition & Liveness Detection SDK for iOS — On-Device, Offline

<!-- faceonlive-overview:start -->
<p align="center">
<img src="https://img.shields.io/badge/platform-iOS-7A5BC4?style=flat-square&logo=apple&logoColor=white" alt="badge">
<img src="https://img.shields.io/badge/runs-100%25_offline-2A1E3D?style=flat-square" alt="badge">
<img src="https://img.shields.io/badge/liveness-passive-C0541A?style=flat-square" alt="badge">
<img src="https://img.shields.io/badge/by-FaceOnLive-EC8A3A?style=flat-square" alt="badge">
</p>

On-device **face recognition SDK for iOS** with passive **liveness detection (anti-spoofing)**, 1:1 face matching and 1:N face identification. Everything runs offline on the phone: no images or biometric data leave the device.

| | |
| --- | --- |
| **Platform** | iOS |
| **Integration** | xcframework · Swift |
| **Deployment** | On-device — runs inside your app, no backend needed |
| **Website** | [faceonlive.com](https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS) · [solutions.faceonlive.si](https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS) |

### Highlights

- **Passive liveness detection** — one capture, no blinks or head turns; rejects photo, screen-replay and mask attacks
- **Face recognition** — detection, 1:1 matching and 1:N identification against your own enrolled people
- **Private by design** — offline, no cloud calls; biometric data stays on your device or server
- **Production licensing** — license keys bound to your app id or machine code

### Use cases

eKYC and customer onboarding · access control and face attendance · visitor and workforce check-in · fraud prevention · presentation-attack detection.
<!-- faceonlive-overview:end -->

<!-- faceonlive-seo:start -->
## Face recognition & liveness on iOS: FAQ

**What is a face recognition SDK for iOS?**
A library you embed to detect faces, match two faces (1:1) and identify people against enrolled faces (1:N). This SDK also includes passive liveness detection to reject printed photos, screen replays and masks, and it runs on the device with no cloud calls.

**How does liveness detection stop spoofing in an eKYC flow?**
Run it on the selfie before you trust the face match. Combine it with a check that the ID document is genuine, and keep a manual review path for borderline scores.

**Does it work offline? Where does biometric data go?**
It works offline. Images and biometric data stay on the device; nothing is sent to FaceOnLive.

**Can I use it for face attendance, access control or customer identification?**
Yes. Enrol people once, then identify them against the gallery (1:N), or match a selfie to a single ID portrait (1:1) for eKYC.

**How do I get a license?**
Request a trial at [solutions.faceonlive.si](https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS). License keys are bound to your iOS bundle identifier.

**Prefer an API to hosting it yourself?**
See the [hosted API option](https://solutions.faceonlive.si/hosted-api?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS): the same kinds of checks as REST endpoints, with nothing to host.

### Related repositories

| Need | Repository |
|---|---|
| Face liveness / anti-spoofing (iOS) | [Face-Liveness-Detection-SDK-iOS](https://github.com/FaceOnLive/Face-Liveness-Detection-SDK-iOS) |
| ID card, passport & driver license OCR (with document liveness) (iOS) | [ID-Card-Passport-Recognition-SDK-iOS](https://github.com/FaceOnLive/ID-Card-Passport-Recognition-SDK-iOS) |
| Face attendance system (open source) | [face-attendance-system](https://github.com/FaceOnLive/face-attendance-system) |
| Face access control (open source) | [face-access-control](https://github.com/FaceOnLive/face-access-control) |
| Python client for the Identity Hub API | [faceonlive-python](https://github.com/FaceOnLive/faceonlive-python) |
| eKYC, liveness and ID verification guides | [kyc-guides](https://github.com/FaceOnLive/kyc-guides) |
| Identity verification for AI agents (MCP) | [IDV-Agent](https://github.com/FaceOnLive/IDV-Agent) |

**Next step:** [read the iOS docs](https://solutions.faceonlive.si/docs?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS#fr-ios) or [request a trial](https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS).

<!-- faceonlive-seo:end -->


Jump: [Quick start](#quick-start) · [Get the library](#get-the-library-runtimezip) · [Run the demo](#run-the-demo) · [SDK License](#sdk-license) · [Setup on your own app](#setup-on-your-own-app) · [About SDK](#about-sdk)

## Quick start

- [ ] Clone Face-Recognition-SDK-iOS
- [ ] Download **`runtime.zip`** from [Releases](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS/releases) and extract it — [Get the library](#get-the-library-runtimezip)
- [ ] Open `FaceRecognitionSDK.xcodeproj` in Xcode, set your signing Team, and run on a **physical** iPhone
- [ ] The demo ships with a license key for `com.facesdk.facerecognition.app`; contact FaceOnLive for your own bundle id

## Features

| Feature | API |
| ------- | --- |
| **1:N identification** against the on-device gallery | `FaceGallery.shared.identify` |
| Face detection (bounding box, landmarks, pose, attributes) | `FaceDetector.detect` |
| Passive liveness (anti-spoofing) | `face.liveness` · `FaceLimits.isLive` |
| Face image quality | `face.faceQuality` |
| Face template extraction and similarity | `FaceDetector.template` · `FaceDetector.similarity` |
| Enrollment with duplicate check | `FaceGallery.shared.enroll` |
| Guided camera capture (oval overlay, live coaching) | `FaceRecognitionCapture` |
| License and engine lifecycle | `FaceEngine.shared.start` · `licenseStatus` · `machineCode` |

## Before you start

| Step | What you need |
| ---- | ------------- |
| 1 | macOS with Xcode 15 or newer, and an Apple Developer Team for signing |
| 2 | `runtime.zip` from the [release page](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS/releases) — see [Get the library](#get-the-library-runtimezip) |
| 3 | A **physical** iPhone. The simulator has no usable camera for liveness |
| 4 | A license key for your bundle id. The demo already has one for `com.facesdk.facerecognition.app` |

### System requirements

| Item | Minimum | Recommended |
| ---- | ------- | ----------- |
| iOS | 15.0 | 16 or newer |
| Device | iPhone with arm64 | iPhone 11 or newer |
| Xcode | 15 | Latest release |
| Camera | Front camera | 1080p |

## Get the library (`runtime.zip`)

The engine binaries are not in git, because they are too large for GitHub. The Release asset is **`runtime.zip`** (not an xcframework zip).

**Download `runtime.zip` from [Releases](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS/releases)**

```bash
cd Face-Recognition-SDK-iOS
# Download runtime.zip from the Releases page, then:
unzip runtime.zip -d Frameworks/
```

After extract, `Frameworks/` (or the paths your Xcode project already references) should contain:

```text
facerecognitionsdk.framework
FaceSDKCoreXX.xcframework
FaceSDKKit.xcframework
FaceDetect.xcframework
```

Move files up if the zip nests them in a subfolder. The **Xcode demo** (`FaceRecognitionSDK.xcodeproj`) is the supported run path.

### Swift Package Manager

`Package.swift` expects a **local** `Frameworks/facerecognitionsdk.xcframework`. There is no remote binary URL yet — the Release ships `runtime.zip` for the demo. To use SPM, wrap the framework on a Mac:

```bash
xcodebuild -create-xcframework \
  -framework Frameworks/facerecognitionsdk.framework \
  -output Frameworks/facerecognitionsdk.xcframework
```

## Run the demo

1. Open **FaceRecognitionSDK.xcodeproj** in Xcode.
2. Set your signing **Team**, and keep the bundle id `com.facesdk.facerecognition.app` — the bundled license key is tied to it.
3. Run on a physical iPhone and wait for the engine to report **Ready**. The camera and gallery stay disabled until then.

The demo has five tabs:

| Tab | What it shows |
| --- | ------------- |
| **Identity** | Live 1:N against everyone enrolled, with liveness, then a result screen with the ranked matches |
| **People** | Add one person with the capture coach, add many from photos, search, edit, delete |
| **Attribute** | Every face in a photo: liveness, quality, detection score, pose, expression, age, gender, landmarks, closest match |
| **Liveness** | Live anti-spoofing check on the camera feed |
| **Settings** | Match, liveness, and pose thresholds; license status |

If the app crashes at launch in dyld (`SIGABRT`), Xcode may have embedded a small Swift link stub instead of the real engine. **Product → Clean Build Folder** (⇧⌘K), then run again.

## SDK License

The demo runs as it is: a FaceOnLive key for `com.facesdk.facerecognition.app` is already in the code. Licenses are **offline** — once activated, nothing phones home — and each one is bound to your bundle identifier, so your own app needs its own key.

### Set your SDK license

| What | File | What to find |
| ---- | ---- | ------------ |
| The key itself | [`AppSettings.swift`](FaceRecognitionSDK/Shell/Data/AppSettings.swift) | `enum BuiltInLicense`, the `key` constant |
| Where it is used | [`AppDelegate.swift`](FaceRecognitionSDK/App/AppDelegate.swift) | `FaceEngine.shared.start(license: BuiltInLicense.key)` |
| The id it is bound to | Xcode target → Signing & Capabilities | Bundle Identifier |

Find this, and put your key in place of the demo one:

```swift
static let key =
    "<YOUR_LICENSE_KEY>"
```

Rebuild and run. The Settings tab shows the license state, and the engine reports `notActivated`, `licenseInvalid` or `licenseExpired` when a key does not fit the app.

### How to get a key

Contact FaceOnLive with the id you will ship. If we ask for a machine code, `FaceEngine.shared.machineCode()` returns it. After activation, `FaceEngine.shared.licenseStatus()` reports what the key unlocks.

### License capabilities (Recognition + Liveness)

| Capability | Meaning |
| ---------- | ------- |
| **Recognition** | Detection, attributes, quality, templates, 1:1 similarity, and 1:N identification |
| **Liveness** | Passive anti-spoofing on camera frames and stills |

## Setup on your own app

You integrate from **this repository** — there is no package server, no CocoaPods spec to publish, and no remote dependency to add. The engine binary comes from this repository's GitHub release.

1. Clone this repository next to your own project.
2. In Xcode: **File → Add Package Dependencies → Add Local…**, choose the cloned folder, then add to your app target:
   - **FaceRecognitionKit** — engine, gallery, detector, image and camera helpers
   - **FaceRecognitionCapture** — the capture coach screen (optional)
3. Camera and photo permissions in `Info.plist`:

   ```xml
   <key>NSCameraUsageDescription</key>
   <string>Camera is used to capture and identify faces.</string>
   <key>NSPhotoLibraryUsageDescription</key>
   <string>Photo library is used to enroll and analyze faces.</string>
   ```

4. Activate once at launch with **your** license key, then use the kit APIs.

You do **not** need the demo's `FaceRecognitionSDK/Shell` screens.

## About SDK

Activate once at start-up, then call the engine. The first start loads the on-device models, so it takes a few seconds. After that, calls from your code are safe.

**1. Activate and initialize**

```swift
import FaceRecognitionKit

// AppDelegate.application(_:didFinishLaunchingWithOptions:)
FaceEngine.shared.start(license: "bare base64") { code in
    // code == 0 when the engine is ready
}

FaceEngine.shared.addListener { state in /* .loading, .ready, .notActivated, … */ }
FaceEngine.shared.isReady
FaceEngine.shared.licenseStatus()
FaceEngine.shared.machineCode()
```

**2. Read a face**

```swift
let prepared = CameraFrameUtils.enginePreparedImage(image)
let faces = FaceDetector.detect(prepared, param: .allAttributes())
guard let face = faces.first else { return }
face.liveness; face.faceQuality; face.yaw; face.roll; face.pitch

let template = FaceDetector.template(prepared, face: face)       // Data
let score = FaceDetector.similarity(templateA, templateB)
```

Feed **upright, unmirrored** frames to the detector, and mirror boxes on the overlay only. Stills go to a long side of 1280; live frames at ~640 are enough. `CameraFrameUtils` does both for you.

Detector tuning (`patchMode`, `patchSize`, `detectionThreshold`, `maxFaces`,
`keepPartialFaces`) lives on the engine `FaceRecognitionDetectOptions` — the defaults are
`fast` / `640` / `0.64` / `100` / trim edge faces.

**3. Enroll and identify (1:N)**

```swift
let gallery = FaceGallery.shared

let outcome = gallery.enroll(name: "Mina Ortiz", note: "Front desk", image: photo, limits: limits)
let result = gallery.identify(probe, limits: limits, livenessOn: true)
```

Enrolled people live in SQLite inside the app container, with their photos beside it. Ids are never reused.

**4. Thresholds**

```swift
let limits = FaceLimits(match: 0.80, liveness: 0.50, yaw: 20, roll: 20, pitch: 20)
```

`FaceLimits.default` is the engine's operating points, and the helpers `isLive`, `poseOk`, and `matches` apply the same rule everywhere.

**5. What each action did**

`enroll`, `identify`, and the attribute screen return a `CallReport`: every engine call, what it returned, whether it passed, and how long it took (`report.success`, `report.totalMs`, `report.steps`).

**6. Status codes**

| Code | Meaning |
| ---- | ------- |
| 0 | Activate / init OK |
| 1 | Invalid license |
| 2 | Expired license |
| 3 | Not activated |
| 4 | Init failed |

<!-- faceonlive-footer:start -->
---

## More from FaceOnLive

| Product | Platforms |
| ------- | --------- |
| **Face Recognition + Liveness** | [Android](https://github.com/FaceOnLive/Face-Recognition-SDK-Android) · [iOS](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS) · [Flutter](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter) · [Linux](https://github.com/FaceOnLive/Face-Recognition-SDK-Linux) · [Windows](https://github.com/FaceOnLive/Face-Recognition-SDK-Windows) · [.NET](https://github.com/FaceOnLive/Face-Recognition-SDK-Windows-DotNet) |
| **Face Liveness Detection (anti-spoofing)** | [Android](https://github.com/FaceOnLive/Face-Liveness-Detection-SDK-Android) · [iOS](https://github.com/FaceOnLive/Face-Liveness-Detection-SDK-iOS) · [Linux](https://github.com/FaceOnLive/Face-Liveness-Detection-SDK-Linux) |
| **ID Card, Passport & Driver License** | [Android](https://github.com/FaceOnLive/ID-Card-Passport-Recognition-SDK-Android) · [iOS](https://github.com/FaceOnLive/ID-Card-Passport-Recognition-SDK-iOS) · [Flutter](https://github.com/FaceOnLive/ID-Card-Passport-Recognition-SDK-Flutter) · [Linux](https://github.com/FaceOnLive/ID-Card-Passport-Recognition-SDK-Linux) · [Windows](https://github.com/FaceOnLive/ID-Card-Passport-Recognition-SDK-Windows) |
| **ID Document Liveness** | [Linux](https://github.com/FaceOnLive/ID-Document-Liveness-Detection-SDK-Linux) |
| **DeepFake Detection** | [Linux](https://github.com/FaceOnLive/DeepFake-Detection-SDK-Linux) |
| **AI agents & MCP** | [IDV-Agent](https://github.com/FaceOnLive/IDV-Agent) · [solutions.faceonlive.si](https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS) |

**Website** [faceonlive.com](https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS) · **Docs** [solutions.faceonlive.si/docs](https://solutions.faceonlive.si/docs?utm_source=github&utm_medium=readme&utm_campaign=Face-Recognition-SDK-iOS) · **Demos** [Hugging Face](https://huggingface.co/FaceOnLive) · **Contact** [contact@faceonlive.com](mailto:contact@faceonlive.com) · [LinkedIn](https://www.linkedin.com/company/faceonlive-sdk/) · [X](https://x.com/face_on_live)
<!-- faceonlive-footer:end -->
