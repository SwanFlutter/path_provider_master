// Diagnostic helper: verifies that the `Directory` type exposed by
// path_provider_master is the same type as dart:io's `Directory`.
//
// This guards against the regression where the web stub leaked onto native
// platforms, making every `exists()` / `create()` call on a returned directory
// fail to compile. The real assertion lives in
// test/directory_type_test.dart; this file exists so the same identity check
// can be run by hand against a built app.

import 'dart:io' as io;

import 'package:path_provider_master/path_provider_master.dart';

/// Returns true when the plugin's `Directory` is dart:io's `Directory`.
bool directoryTypesMatch() => identical(io.Directory, Directory);

/// Returns the temporary directory and confirms it is usable as a
/// dart:io [io.Directory] (i.e. `exists()` resolves).
Future<bool> temporaryDirectoryIsUsable() async {
  final io.Directory? temp = await PathProviderMaster.getTemporaryDirectory();
  if (temp == null) {
    return false;
  }
  await temp.exists();
  return true;
}
