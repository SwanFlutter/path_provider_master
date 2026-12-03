// Copyright (c) path_provider_master
// Platform-aware `Directory` type for the public API.
//
// On native platforms (Android, iOS, Windows, macOS, Linux) this exports the
// real `dart:io` [Directory], so callers can use `exists()`, `create()`,
// `list()`, `path`, and every other dart:io member.
//
// On web / WASM, where `dart:io` is unavailable, a minimal stub with only
// [Directory.path] is exported instead.
//
// The condition uses `dart.library.js_interop` rather than `dart.library.io`
// because the analyzer in Dart 3.14 no longer selects `dart.library.io` at
// compile time for native targets, which previously made the stub win on
// every platform.

export 'directory_io.dart'
    if (dart.library.js_interop) 'directory_stub.dart';
