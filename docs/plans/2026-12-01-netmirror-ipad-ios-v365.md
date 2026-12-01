# NetMirror v3.6.5 (Beta 3.8) Native iPadOS / iOS Port Implementation Plan

> **Global Constraints:**
> - Target device: iPad Pro 11" (`iPad13,1`, M1, `arm64e`, iPadOS `27.0.1`, ProMotion 120Hz) and iOS 15.0+ universal (`TARGETED_DEVICE_FAMILY = "1,2"`).
> - Zero hardcoded secrets, Apple IDs, tokens, or certificates anywhere in source, configs, or scripts (`Zero-Leak Law`).
> - Full 1:1 behavioral parity with Android `v3.6.5 (Beta 3.8)` `window.NetMirrorNative` 25-method bridge, Settings/System Intensity/Liquid Glass, Glisse controls & springs, Downloads + background HLS/MP4 engine, Offline Library + `<video>` playback, OTT switcher, Search, ProMotion Refresh Rate control, and Dark/Light system detection.
> - Android `main` branch and local edits in `Netmirror` remain strictly untouched; all iOS work lives on the orphan `ios` branch (`Netmirror_ios` worktree).

> **Review Focus:**
> - Synchronous JS-to-Native bridge reliability in `WKWebView` (`atDocumentStart` shim + `WKUIDelegate` `runJavaScriptTextInputPanelWithPrompt` interceptor with `"__NM_BRIDGE__:"` sentinel) with zero race conditions against `enhancer.js`.
> - iPadOS WebKit compatibility for Liquid Glass (stripping invalid `backdrop-filter: url(#...)` CSS cascade blocker on WebKit so `-webkit-backdrop-filter: blur(...) saturate(...) brightness(...)` works natively, plus real-time high-DPI `<canvas>` optical refraction/magnification/dispersion lens compositor for `#nm-lg-lens`).
> - Local `NWListener` HTTP server supporting byte-range requests (`206 Partial Content` / `Accept-Ranges: bytes`) and AVFoundation-compliant HLS playlists (`video.m3u8`, `audio.m3u8`, `master.m3u8`, fMP4 `#EXT-X-MAP`, `#EXT-X-KEY` AES-128, `.vtt`).
> - Defensive security: restrict `LocalMediaServer` to `127.0.0.1`, sanitize download IDs against path traversal, isolate bridge prompt sentinel parsing, sanitize shared text/URLs, and enforce ATS exceptions strictly for local loopback (`NSAllowsLocalNetworking`) & media streaming.

---

## Architecture Overview

1. **Native SwiftUI/UIKit Host (`Sources/App/`)**:
   - `AppDelegate.swift` + `SceneDelegate.swift`: Window bootstrap, dark mode / trait collection forwarding, ProMotion `CADisableMinimumFrameRateOnPhone`, audio session (`AVAudioSession.Category.playback`) for offline/online video & PIP audio.
   - `RootViewController.swift`:
     - Hosts full-bleed `WKWebView` with `WKWebpagePreferences.preferredContentMode = .mobile` + iPhone/iPad-tuned mobile User-Agent so `https://net52.cc/mobile/home?app=1` serves NetMirror's mobile UI reliably on iPadOS.
     - Clears stale session cookie `1e004325b9ede3cb0e3a563eff057331` on `https://net52.cc` via `WKHTTPCookieStore` before loading (matching `UIEnhancer.smali`).
     - Injects `window.__NM_IOS__ = true;` + `window.NetMirrorNative` bridge shim at `.atDocumentStart`, followed by `Resources/WebAssets/enhancer.js` at `.atDocumentEnd` (with `forMainFrameOnly: false` as needed, or main-frame cleanly + sub-navigation reinjection).
     - Handles offline fallback cleanly (`offline.html` served from `LocalMediaServer` when `didFailProvisionalNavigation` / `didFail` occurs on offline launch), plus swipe-back navigation guard, `enterVideoPlayer()` / `exitVideoPlayer()` / `toggleVideoOrientation()` (`UIWindowScene.requestGeometryUpdate` on iOS 16+ with safe orientation mask switching), native HUD toasts (`showToast`), native `UIActivityViewController` share sheet (`shareText`, anchored with `popoverPresentationController` for iPad!).
     - Implements ProMotion Display Rate controller (`CADisplayLink` `preferredFrameRateRange`, reporting `[60, 120]` / `UIScreen.main.maximumFramesPerSecond` cleanly, with `0` = ProMotion Adaptive VRR, `60` = Power Saving 60Hz cap, `120` = Locked Max 120Hz hint).

2. **Native Bridge Contract & Serialization (`Sources/Bridge/NetMirrorBridge.swift`)**:
   - Exposes all 25 exact methods matching Android `NetMirrorBridge.smali`:
     `downloadUpdate`, `exitApp`, `getAppVersion` (`"3.6.5"`), `getApkSizeMb` (actual `.app` bundle MB string), `shareText`, `isSystemDarkMode`, `enterVideoPlayer`, `exitVideoPlayer`, `toggleVideoOrientation`, `getCurrentRefreshRate`, `getSupportedRefreshRates`, `setRefreshRate`, `showToast`, `startMediaDownload`, `pauseMediaDownload`, `resumeMediaDownload`, `deleteMediaDownloads`, `getMediaDownloads`, `getLocalServerUrl`, `getDownloadedSubtitleVtt`, `saveUiPrefs`, `getUiPrefs`, `tryGoOnline`, `getDownloadNetworkPrefs`, `setDownloadNetworkPrefs`, `checkGithubReleases`.
   - `checkGithubReleases()` fetches `https://github.com/smartworldarafath/Netmirror/releases.atom` over `URLSession` (bypassing GitHub REST API rate limits) and returns JSON with `ok: true`, `tag_name`, `name`, `body`, `html_url`, and release assets.

3. **Native Multi-Threaded Download Engine (`Sources/Downloads/DownloadEngine.swift`)**:
   - Persists job metadata (`job.json`, `meta.json`, `sub.vtt`, `v_key.bin`, `a_key.bin`, `v_00000.ts`, `a_00000.ts`, `media.mp4`) under `Library/Application Support/NetMirrorDownloads/`.
   - Uses `NWPathMonitor` to distinguish Wi-Fi vs Cellular and honors `allowWifi` / `allowCellular` (`{"allowWifi":true,"allowCellular":true}` defaults), pausing into `waitingNetwork: true` when policy disallows the active path and resuming automatically on policy change or eligible connectivity restoration.
   - Concurrently downloads HLS segments (default 4–6 concurrent tasks) or MP4 with real-time `speedBps`, `downloadedBytes`, `completedSegs`, pause/resume cancellation tokens, and atomic metadata updates.
   - Generates AVFoundation-compliant `master.m3u8`, `video.m3u8`, `audio.m3u8` (including `fMP4` `#EXT-X-MAP` auto-detection if segment 0 begins with `ftyp`/`styp`/`moov`).

4. **Loopback HTTP Server (`Sources/Server/LocalMediaServer.swift`)**:
   - Binds strictly to `127.0.0.1` (`NWEndpoint.Host.ipv4(.loopback)`) on an ephemeral OS-assigned port (`port = .any`), exposed via `getLocalServerUrl()`.
   - Serves `/offline.html`, `/assets/hls.min.js`, and `/dl/<sanitized-id>/<file>` with proper MIME types (`application/vnd.apple.mpegurl`, `video/mp2t`, `video/mp4`, `text/vtt`, `application/octet-stream`), `HEAD` support, and full HTTP `Range: bytes=start-end` -> `206 Partial Content` streaming directly from disk (`FileHandle`) with low RAM overhead so 4K/1080p MP4/TS playback never spikes memory.

5. **iPadOS WebKit UI & Liquid Glass Upgrade (`Resources/WebAssets/enhancer.js`)**:
   - Detects iOS/iPadOS (`window.__NM_IOS__` or Apple WebKit touch/iPad) and adds `html.nm-ios`.
   - **WebKit Liquid Glass Fix:** Because WebKit drops the entire `backdrop-filter` declaration if an unsupported `url(#...)` SVG filter is present alongside `blur(...)`, `html.nm-ios` applies clean native `-webkit-backdrop-filter: blur(...) saturate(1.72) brightness(1.10)` (with Frost slider dynamically controlling `--nm-lg-frost`), plus specular inset bevels & dynamic radial touch sheen.
   - **Live Optical Refraction Lens Compositor (`#nm-lg-lens-cv`):** Inside `#nm-lg-lens` on iOS/iPadOS, renders a 60/120fps `<canvas>` using the exact displacement field math from `buildDisplacementDataUrl` (`size`, `depth`, `bend`, `dispersion`, `zoom`, `frost`) over `#nm-lg-bg-img` so dragging the orb and adjusting ANY of the 6 Liquid Glass sliders refracts, magnifies, disperses RGB channels, and frosts in real time identically to the Android Blink SVG shader!
   - **iPadOS Responsive Layout & Safe Areas:** Respects `env(safe-area-inset-top/bottom/left/right)` for the iPad Pro rounded display & home indicator, tunes modal cards, floating dock spacing, settings two-column/centered ergonomics, touch/trackpad pointer events, `.ipa` asset detection in updates (`App Updates`), and native UI refinements (`Touch & Trackpad`, `ProMotion 120Hz` options).

---

## Step-by-Step Build & Verification Plan

### Step 1: Project Scaffold & App Icons (`project.yml`, `Info.plist`, `Assets.xcassets`)
- **Files:** `project.yml`, `Sources/App/Info.plist`, `Resources/Assets.xcassets/AppIcon.appiconset/Contents.json`, 1024x1024 `AppIcon.png` generated from Android's `ic_launcher.png`.
- **Verification:** Validate `project.yml` syntax and asset paths.

### Step 2: Core Logic & XCTest Suite (`DownloadEngine`, `LocalMediaServer`, `NetMirrorBridge`, `GithubReleaseParser`)
- **TDD First:** Write `Tests/NetMirrorCoreTests.swift` covering:
  1. `BridgeMethodContractTests`: All 25 method dispatches, ID sanitization against `../` traversal, `saveUiPrefs`/`getUiPrefs` round-trip, `checkGithubReleases` Atom XML parsing -> expected JSON schema (`ok: true`, `tag_name`, `name`, `body`, `html_url`), network policy serialization (`allowWifi`, `allowCellular`).
  2. `HLSManifestGeneratorTests`: MPEG-TS playlists (`#EXTM3U`, `#EXT-X-ENDLIST`, `#EXT-X-KEY`), dual audio+video `master.m3u8` (`#EXT-X-MEDIA`), and fMP4 (`ftyp`/`moov` init segment `#EXT-X-MAP`) detection.
  3. `LocalMediaServerTests`: Live loopback server start on `127.0.0.1:<port>`, `GET /offline.html`, `HEAD /dl/.../media.mp4`, `Range: bytes=4-9` returning `206 Partial Content` + exact bytes + `Content-Range`, and path traversal `../` returning `400`/`404`.
  4. `DownloadEnginePolicyTests`: Enforcing Wi-Fi-only policy vs Cellular-only policy transitions and pause/resume/delete persistence.

### Step 3: Native UIKit/WKWebView Host & iOS-Enhanced `enhancer.js`
- Implement `RootViewController.swift`, `AppDelegate.swift`, `SceneDelegate.swift`.
- Enhance `Resources/WebAssets/enhancer.js` with iPadOS/WebKit Liquid Glass canvas optical lens + WebKit backdrop-filter support, iOS safe-area/iPad Pro layout refinements, `.ipa` release handling, and verify JS syntax with Node/browser-like parser test in CI.

### Step 4: GitHub Actions Workflow (`macos-latest`) & Remote Build
- Create `.github/workflows/build-ios-ipa.yml`:
  - Installs `xcodegen` via Homebrew (`brew install xcodegen`).
  - Generates `NetMirror.xcodeproj`.
  - Runs `xcodebuild test` (Swift unit tests on `iOS Simulator`) AND `node --check Resources/WebAssets/enhancer.js` (zero JS syntax errors).
  - Builds Release archive (`CODE_SIGNING_ALLOWED=NO`, `CODE_SIGNING_REQUIRED=NO`, `CODE_SIGN_IDENTITY=""`) and packages unsigned `NetMirror_v3.6.5-beta.3.8-iOS.ipa` (`Payload/NetMirror.app`) + uploads GitHub Actions artifact + optional manual release/artifact download.
- Push `ios` branch to `smartworldarafath/Netmirror`, watch CI run with `gh run watch`, download `.ipa` locally.

### Step 5: Sideload to iPad & Full Live Hardware Verification
- Install `iOSGods.Sideloadly` via `winget`, ensure iPad Developer Mode is ON and Wi-Fi connections enabled (`pymobiledevice3`).
- Sideload `NetMirror_v3.6.5-beta.3.8-iOS.ipa` onto `iPad Pro (SUGAR DADDY)`.
- Inspect & test live via `pymobiledevice3 apps list` + `pymobiledevice3 webinspector` + `pymobiledevice3 syslog`:
  - Verify `https://net52.cc/mobile/home?app=1` loads cleanly without ad redirect loops.
  - Test Liquid Glass on/off, all 6 sliders (Size, Depth, Bend, Dispersion, Zoom, Frost), live orb lens drag & wallpaper swatches, switches (hold & slide), 3-dot menus, slider lens-lift, Transparent Blur / Floating Bar lock when Liquid Glass is ON.
  - Test OTT switching animations, Search bar animation, Movie/Series modal open/close & Save/Like/Share/Report buttons.
  - Test Downloads (start, progress, speed/ETA, pause, resume, delete, Wi-Fi/Cellular toggle) + Offline Mode launch (`/offline.html`) + native AVFoundation HLS/MP4 playback & VTT subtitles + Orientation/ProMotion 120Hz toggle.
  - Check syslog/WebInspector console for zero JS/native errors or thermal/CPU runaway loops, fix any iPadOS issues found, rebuild & re-verify.
