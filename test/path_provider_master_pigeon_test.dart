import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_master/path_provider_master_pigeon.dart';
import 'package:path_provider_master/src/messages.g.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('getPlatformVersion', () async {
    final api = FakePathProviderMasterPluginApi(platformVersion: '42');
    final plugin = PigeonPathProviderMaster(api: api);

    expect(await plugin.getPlatformVersion(), '42');
  });

  test('getTemporaryDirectory', () async {
    final api = FakePathProviderMasterPluginApi(
      platformVersion: '42',
      temporaryDirectory: '/tmp',
    );
    final plugin = PigeonPathProviderMaster(api: api);

    expect(await plugin.getTemporaryDirectory(), '/tmp');
  });
}

/// Fake implementation of the Pigeon API that provides pre-set responses.
class FakePathProviderMasterPluginApi implements PathProviderMasterPluginApi {
  FakePathProviderMasterPluginApi({
    required this.platformVersion,
    this.temporaryDirectory,
  });

  final String platformVersion;
  final String? temporaryDirectory;

  @override
  Future<String> getPlatformVersion() async => platformVersion;

  @override
  Future<String?> getTemporaryDirectory() async => temporaryDirectory;

  @override
  Future<String?> getApplicationSupportDirectory() async => null;

  @override
  Future<String?> getLibraryDirectory() async => null;

  @override
  Future<String?> getApplicationDocumentsDirectory() async => null;

  @override
  Future<String?> getExternalStorageDirectory() async => null;

  @override
  Future<List<String?>?> getExternalCacheDirectories() async => null;

  @override
  Future<List<String?>?> getExternalStorageDirectories() async => null;

  @override
  Future<String?> getDownloadsDirectory() async => null;

  @override
  Future<String?> getPublicPicturesDirectory() async => null;

  @override
  Future<String?> getPublicVideosDirectory() async => null;

  @override
  Future<String?> getPublicMusicDirectory() async => null;

  @override
  Future<String?> getPublicDownloadsDirectory() async => null;

  @override
  Future<String?> getPublicDocumentsDirectory() async => null;

  @override
  Future<String?> getPublicDCIMDirectory() async => null;

  @override
  Future<String?> getStorageRootDirectory() async => null;

  @override
  // ignore: non_constant_identifier_names
  BinaryMessenger? get pigeonVar_binaryMessenger => null;

  @override
  // ignore: non_constant_identifier_names
  String get pigeonVar_messageChannelSuffix => '';
}
