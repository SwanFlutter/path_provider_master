import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_master/path_provider_master.dart';
import 'package:path_provider_master/path_provider_master_pigeon.dart';
import 'package:path_provider_master/path_provider_master_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockPathProviderMasterPlatform
    with MockPlatformInterfaceMixin
    implements PathProviderMasterPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<String?> getApplicationDocumentsDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getApplicationSupportDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getDownloadsDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<List<String>?> getExternalCacheDirectories() {

    throw UnimplementedError();
  }

  @override
  Future<List<String>?> getExternalStorageDirectories() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getExternalStorageDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getLibraryDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getPublicDCIMDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getPublicDocumentsDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getPublicDownloadsDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getPublicMusicDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getPublicPicturesDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getPublicVideosDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getStorageRootDirectory() {

    throw UnimplementedError();
  }

  @override
  Future<String?> getTemporaryDirectory() {

    throw UnimplementedError();
  }
}

void main() {
  final initialPlatform = PathProviderMasterPlatform.instance;

  test('PigeonPathProviderMaster is the default instance', () {
    expect(initialPlatform, isInstanceOf<PigeonPathProviderMaster>());
  });

  test('getPlatformVersion', () async {
    MockPathProviderMasterPlatform fakePlatform = MockPathProviderMasterPlatform();
    PathProviderMasterPlatform.instance = fakePlatform;

    expect(await PathProviderMaster.getPlatformVersion(), '42');
  });
}
