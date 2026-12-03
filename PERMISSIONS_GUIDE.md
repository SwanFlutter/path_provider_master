# Permissions Guide — Path Provider Master

راهنمای تنظیم مجوزها — انگلیسی و فارسی

The plugin itself declares **no permissions**. You only need permissions in
your **app** when you read or write directories outside your app's own
storage (mainly the `getPublic*Directory()` and `getStorageRootDirectory()`
methods on Android).

---

## Android

### App-specific directories — no permission needed

These work without any manifest entry:

- `getTemporaryDirectory()`
- `getApplicationSupportDirectory()`
- `getApplicationDocumentsDirectory()`
- `getExternalStorageDirectory()`
- `getExternalCacheDirectories()`
- `getExternalStorageDirectories()`
- `getDownloadsDirectory()`

### Public directories

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>

<!-- Android 13+ (API 33+) granular media permissions -->
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
<uses-permission android:name="android.permission.READ_MEDIA_VIDEO"/>
<uses-permission android:name="android.permission.READ_MEDIA_AUDIO"/>
```

For full access to shared storage on Android 11+ (required to write directly
under `getStorageRootDirectory()`), add:

```xml
<uses-permission android:name="android.permission.MANAGE_EXTERNAL_STORAGE"
    tools:ignore="ScopedStorage"/>
```

And request it at runtime:

```dart
// With permission_handler package:
if (await Permission.manageExternalStorage.request().isGranted) {
  // write to public directories
}
```

> On Android 10+ prefer MediaStore or the Storage Access Framework when the
> user has not granted `MANAGE_EXTERNAL_STORAGE`. The paths returned by this
> plugin are always correct; writing to them is what needs permission.

### Runtime permissions (Android 6.0+)

Manifest entries are not enough for `READ_/WRITE_EXTERNAL_STORAGE` — request
them at runtime with a package such as `permission_handler`.

---

## iOS

The plugin needs no special configuration for app directories. For public
media access add to `ios/Runner/Info.plist`:

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs access to the photo library</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>This app needs to save photos to the library</string>
```

Note: iOS has no true shared file system; `getPublicDCIMDirectory()` returns
`null`.

---

## macOS

Sandboxed apps must declare which user folders they access in
`macos/Runner/DebugProfile.entitlements` **and**
`macos/Runner/Release.entitlements`:

```xml
<key>com.apple.security.files.user-selected.read-write</key>
<true/>
<key>com.apple.security.files.downloads.read-write</key>
<true/>
```

For arbitrary folders you additionally need a non-sandboxed build or proper
entitlements plus user consent.

---

## Windows

No manifest is needed. `SHGetKnownFolderPath` returns user folders; writing
to other users' folders or `C:\Program Files` requires administrator rights.
Public folders such as `C:\Users\Public\Pictures` are writable without
elevation.

---

## Linux

No special permission system by default. Paths follow XDG environment
variables (`XDG_DOCUMENTS_DIR`, `XDG_DOWNLOAD_DIR`, …) with `~/Documents`,
`~/Downloads`, … as fallbacks. Flatpak apps need the matching portals or
filesystem permissions in their manifest.

---

## Web

Browsers have no file system permissions for the virtual paths this plugin
returns. For real file access use the File System Access API (user grants
access per folder) — see [WEB_USAGE_GUIDE.md](WEB_USAGE_GUIDE.md).
