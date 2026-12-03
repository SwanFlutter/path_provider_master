import 'package:flutter/foundation.dart';

import 'path_provider_master_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [PathProviderMasterPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonPathProviderMaster extends PathProviderMasterPlatform {
  /// Creates a new plugin implementation instance.
  PigeonPathProviderMaster({
    @visibleForTesting PathProviderMasterPluginApi? api,
  }) : _hostApi = api ?? PathProviderMasterPluginApi();

  final PathProviderMasterPluginApi _hostApi;

  @override
  Future<String?> getPlatformVersion() async {
    return _hostApi.getPlatformVersion();
  }

  @override
  Future<String?> getTemporaryDirectory() async {
    return _hostApi.getTemporaryDirectory();
  }

  @override
  Future<String?> getApplicationSupportDirectory() async {
    return _hostApi.getApplicationSupportDirectory();
  }

  @override
  Future<String?> getLibraryDirectory() async {
    return _hostApi.getLibraryDirectory();
  }

  @override
  Future<String?> getApplicationDocumentsDirectory() async {
    return _hostApi.getApplicationDocumentsDirectory();
  }

  @override
  Future<String?> getExternalStorageDirectory() async {
    return _hostApi.getExternalStorageDirectory();
  }

  @override
  Future<List<String>?> getExternalCacheDirectories() async {
    final list = await _hostApi.getExternalCacheDirectories();
    return list?.whereType<String>().toList();
  }

  @override
  Future<List<String>?> getExternalStorageDirectories() async {
    final list = await _hostApi.getExternalStorageDirectories();
    return list?.whereType<String>().toList();
  }

  @override
  Future<String?> getDownloadsDirectory() async {
    return _hostApi.getDownloadsDirectory();
  }

  @override
  Future<String?> getPublicPicturesDirectory() async {
    return _hostApi.getPublicPicturesDirectory();
  }

  @override
  Future<String?> getPublicVideosDirectory() async {
    return _hostApi.getPublicVideosDirectory();
  }

  @override
  Future<String?> getPublicMusicDirectory() async {
    return _hostApi.getPublicMusicDirectory();
  }

  @override
  Future<String?> getPublicDownloadsDirectory() async {
    return _hostApi.getPublicDownloadsDirectory();
  }

  @override
  Future<String?> getPublicDocumentsDirectory() async {
    return _hostApi.getPublicDocumentsDirectory();
  }

  @override
  Future<String?> getPublicDCIMDirectory() async {
    return _hostApi.getPublicDCIMDirectory();
  }

  @override
  Future<String?> getStorageRootDirectory() async {
    return _hostApi.getStorageRootDirectory();
  }
}
