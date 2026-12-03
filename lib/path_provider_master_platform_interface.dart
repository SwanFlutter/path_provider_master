import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'path_provider_master_pigeon.dart';

abstract class PathProviderMasterPlatform extends PlatformInterface {
  /// Constructs a PathProviderMasterPlatform.
  PathProviderMasterPlatform() : super(token: _token);

  static final Object _token = Object();

  static PathProviderMasterPlatform _instance = PigeonPathProviderMaster();

  /// The default instance of [PathProviderMasterPlatform] to use.
  ///
  /// Defaults to [PigeonPathProviderMaster].
  static PathProviderMasterPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [PathProviderMasterPlatform] when
  /// they register themselves.
  static set instance(PathProviderMasterPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('getPlatformVersion() has not been implemented.');
  }

  Future<String?> getTemporaryDirectory() {
    throw UnimplementedError(
      'getTemporaryDirectory() has not been implemented.',
    );
  }

  Future<String?> getApplicationSupportDirectory() {
    throw UnimplementedError(
      'getApplicationSupportDirectory() has not been implemented.',
    );
  }

  Future<String?> getLibraryDirectory() {
    throw UnimplementedError('getLibraryDirectory() has not been implemented.');
  }

  Future<String?> getApplicationDocumentsDirectory() {
    throw UnimplementedError(
      'getApplicationDocumentsDirectory() has not been implemented.',
    );
  }

  Future<String?> getExternalStorageDirectory() {
    throw UnimplementedError(
      'getExternalStorageDirectory() has not been implemented.',
    );
  }

  Future<List<String>?> getExternalCacheDirectories() {
    throw UnimplementedError(
      'getExternalCacheDirectories() has not been implemented.',
    );
  }

  Future<List<String>?> getExternalStorageDirectories() {
    throw UnimplementedError(
      'getExternalStorageDirectories() has not been implemented.',
    );
  }

  Future<String?> getDownloadsDirectory() {
    throw UnimplementedError(
      'getDownloadsDirectory() has not been implemented.',
    );
  }

  Future<String?> getPublicPicturesDirectory() {
    throw UnimplementedError(
      'getPublicPicturesDirectory() has not been implemented.',
    );
  }

  Future<String?> getPublicVideosDirectory() {
    throw UnimplementedError(
      'getPublicVideosDirectory() has not been implemented.',
    );
  }

  Future<String?> getPublicMusicDirectory() {
    throw UnimplementedError(
      'getPublicMusicDirectory() has not been implemented.',
    );
  }

  Future<String?> getPublicDownloadsDirectory() {
    throw UnimplementedError(
      'getPublicDownloadsDirectory() has not been implemented.',
    );
  }

  Future<String?> getPublicDocumentsDirectory() {
    throw UnimplementedError(
      'getPublicDocumentsDirectory() has not been implemented.',
    );
  }

  Future<String?> getPublicDCIMDirectory() {
    throw UnimplementedError(
      'getPublicDCIMDirectory() has not been implemented.',
    );
  }

  /// Get the root of the primary external/shared storage.
  ///
  /// On Android this returns `/storage/emulated/0` (the external storage root).
  /// Works across all manufacturers including Xiaomi (MIUI), Samsung (One UI),
  /// Huawei (EMUI), and others. Returns null on platforms without this concept.
  Future<String?> getStorageRootDirectory() {
    throw UnimplementedError(
      'getStorageRootDirectory() has not been implemented.',
    );
  }
}
