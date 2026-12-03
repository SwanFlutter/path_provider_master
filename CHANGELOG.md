## 1.0.5

* **Migrated to the Flutter 3.50 plugin structure**: all platform code (Android, iOS, macOS, Windows, Linux) rewritten on top of a [Pigeon](https://pub.dev/packages/pigeon) contract (`pigeon/messages.dart`), replacing the hand-written `MethodChannel` handlers with type-safe generated code (`messages.g.*`)
* **Type-safe Dart API**: all methods are static members of `PathProviderMaster`; `Directory`/`List<Directory>` objects are returned instead of raw path strings
* **Web support** with virtual paths and conditional `dart:io` import (WASM-compatible)
* Regenerated Pigeon outputs for all six platforms; legacy code preserved in `befor/` for reference
* Added `API_DOCUMENTATION.md`, `PERMISSIONS_GUIDE.md`, `QUICK_START_FA.md`, `IMPLEMENTATION_SUMMARY.md` and web/usage examples
* **Fix — `Directory` type was the web stub on native platforms**: the conditional import used `dart.library.io`, which the Dart 3.14 analyzer no longer selects for native targets, so every returned directory exposed only `path` and any `exists()` / `create()` / `list()` call failed to compile for consumers. The type now comes from a single `lib/src/directory.dart` facade that selects `dart:io` on native and the stub only when `dart.library.js_interop` is defined. `Directory` is also re-exported from `path_provider_master.dart`.
* Added `test/directory_type_test.dart` to guard the native/web type split

---

## 1.0.4

* Added `getStorageRootDirectory()` — returns the root of the primary external storage on Android (`/storage/emulated/0`). Works across all manufacturers (Xiaomi/MIUI, Samsung/One UI, Huawei/EMUI, OPPO, Vivo). Returns `null` on iOS, macOS, Windows, Linux, and Web.
* Fix: Windows GoogleTest upgraded from `release-1.12.1` to `v1.14.0` for CMake 4.x compatibility
* Fix: Windows `HandleMethodCall` made `public` so unit tests can access it
* Fix: Windows install prefix always set to build output dir (avoids `C:/Program Files` MSB3073 error)
* Fix: Windows `native_assets` install marked `OPTIONAL` to prevent build failure when directory is absent

---

## 1.0.3

* Fix bug gradle

---


## 1.0.2

- **Android — AGP 9 compatibility**: Fixed `compileDebugKotlin` incremental cache lock conflict (`Storage is already registered`) caused by parallel Kotlin daemon instances. Set `org.gradle.parallel=false` and `org.gradle.daemon=false` in `gradle.properties`
- **Android — KGP double-apply fix**: Removed duplicate AGP version check in `android/build.gradle.kts`; KGP is now applied once via a single `builtInKotlin` guard
- **Android — KotlinAndroidProjectExtension**: Wrapped `compilerOptions` in `afterEvaluate` to safely configure JVM target regardless of plugin apply order
- **Android — KGP version alignment**: Aligned KGP to `2.2.20` across plugin and example `settings.gradle.kts`
- **Example — release signing**: Removed `signingConfig = signingConfigs.getByName("debug")` from release build type (not needed for testing)


---

## 1.0.1

- **WASM compatibility**: Replaced unconditional `dart:io` import with conditional import, enabling compatibility with the WASM runtime
- **Swift Package Manager support**: Added `PrivacyInfo.xcprivacy` resource to iOS and macOS SPM targets
- **Android built-in Kotlin**: Migrated `android/build.gradle.kts` from legacy `buildscript {}` pattern to built-in Kotlin plugin via the `plugins {}` block

---

## 1.0.0

- **Initial implementation** of the Path Provider Master plugin
- **Full support** for all standard `path_provider` methods
- **New public directory methods** added:
  - `getPublicPicturesDirectory()`
  - `getPublicVideosDirectory()`
  - `getPublicMusicDirectory()`
  - `getPublicDownloadsDirectory()`
  - `getPublicDocumentsDirectory()`
  - `getPublicDCIMDirectory()`
- **Cross-platform support**: Android, iOS, Windows, macOS, and Linux
- **Complete example** with a Persian user interface

---
