import Cocoa
import FlutterMacOS

public class PathProviderMasterPlugin: NSObject, FlutterPlugin, PathProviderMasterPluginApi {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = PathProviderMasterPlugin()
    PathProviderMasterPluginApiSetup.setUp(binaryMessenger: registrar.messenger, api: instance)
  }

  public func getPlatformVersion() throws -> String {
    return "macOS " + ProcessInfo.processInfo.operatingSystemVersionString
  }

  public func getTemporaryDirectory() throws -> String? {
    return NSTemporaryDirectory()
  }

  public func getApplicationSupportDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.applicationSupportDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getLibraryDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.libraryDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getApplicationDocumentsDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getExternalStorageDirectory() throws -> String? {
    return nil
  }

  public func getExternalCacheDirectories() throws -> [String?]? {
    return nil
  }

  public func getExternalStorageDirectories() throws -> [String?]? {
    return nil
  }

  public func getDownloadsDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.downloadsDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getPublicPicturesDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.picturesDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getPublicVideosDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.moviesDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getPublicMusicDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.musicDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getPublicDownloadsDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.downloadsDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getPublicDocumentsDirectory() throws -> String? {
    let paths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
    return paths.first
  }

  public func getPublicDCIMDirectory() throws -> String? {
    return nil
  }

  public func getStorageRootDirectory() throws -> String? {
    return nil
  }
}
