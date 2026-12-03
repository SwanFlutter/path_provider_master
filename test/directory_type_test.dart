// Regression test for the Flutter 3.50 migration.
//
// The plugin's public API returns `Directory` objects. If the conditional
// import that picks between dart:io and the web stub selects the stub on
// native platforms, callers cannot use `exists()`, `create()`, `list()`, or
// assign the result to a dart:io `Directory` variable - the package itself
// still compiles, but every consumer breaks.
//
// These tests assert native type identity so that regression cannot return
// silently.

import 'dart:io' as io;

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_master/path_provider_master.dart';

void main() {
  test('exported Directory is dart:io Directory', () {
    expect(identical(io.Directory, Directory), isTrue);
  });

  test('native Directory members are available on the plugin type', () {
    // These members only exist on dart:io's Directory. Referencing them
    // through the plugin's exported type is a compile-time assertion that the
    // stub is not in use on this platform.
    final Directory dir = Directory.systemTemp;
    expect(dir.path, isNotEmpty);
    expect(dir.absolute, isA<Directory>());
    expect(dir.uri, isA<Uri>());
  });

  test('plugin return type is assignable to dart:io Directory', () {
    // Declaring the function type checks the signature at compile time; it is
    // never invoked because the platform channel is unavailable in unit tests.
    // If the plugin returned the web stub, this declaration would not compile.
    Future<io.Directory?> futureGetter() =>
        PathProviderMaster.getTemporaryDirectory();

    expect(futureGetter, isA<Function>());
  });
}
