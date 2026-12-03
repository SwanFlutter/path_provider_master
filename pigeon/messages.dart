import 'package:pigeon/pigeon.dart';

// This file is where you define the interface between Dart code and host
// platform code. After editing this file, run
//   dart run pigeon --input pigeon/messages.dart
// to re-generate all of the output files.
//
// If you add new platforms to your plugin, add the corresponding output
// options in the PigeonOptions below.
//
// To learn more about Pigeon, see https://pub.dev/packages/pigeon.

@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'path_provider_master',
    dartOut: 'lib/src/messages.g.dart',
    cppHeaderOut: 'windows/messages.g.h',
    cppSourceOut: 'windows/messages.g.cpp',
    cppOptions: CppOptions(namespace: 'path_provider_master'),
    gobjectHeaderOut: 'linux/messages.g.h',
    gobjectSourceOut: 'linux/messages.g.cc',
    kotlinOut:
        'android/src/main/kotlin/com/example/path_provider_master/Messages.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.example.path_provider_master'),
    swiftOut: [
      'ios/path_provider_master/Sources/path_provider_master/Messages.g.swift',
      'macos/path_provider_master/Sources/path_provider_master/Messages.g.swift',
    ],
  ),
)
@HostApi()
abstract class PathProviderMasterPluginApi {
  /// Returns the system version of the host platform.
  String getPlatformVersion();

  /// Returns temporary directory path.
  String? getTemporaryDirectory();

  /// Returns application support directory path.
  String? getApplicationSupportDirectory();

  /// Returns library directory path (iOS/macOS).
  String? getLibraryDirectory();

  /// Returns application documents directory path.
  String? getApplicationDocumentsDirectory();

  /// Returns external storage directory path (Android).
  String? getExternalStorageDirectory();

  /// Returns list of external cache directories (Android).
  List<String?>? getExternalCacheDirectories();

  /// Returns list of external storage directories (Android).
  List<String?>? getExternalStorageDirectories();

  /// Returns downloads directory path.
  String? getDownloadsDirectory();

  /// Returns public pictures directory path.
  String? getPublicPicturesDirectory();

  /// Returns public videos directory path.
  String? getPublicVideosDirectory();

  /// Returns public music directory path.
  String? getPublicMusicDirectory();

  /// Returns public downloads directory path.
  String? getPublicDownloadsDirectory();

  /// Returns public documents directory path.
  String? getPublicDocumentsDirectory();

  /// Returns public DCIM directory path.
  String? getPublicDCIMDirectory();

  /// Returns primary storage root directory path (Android).
  String? getStorageRootDirectory();
}
