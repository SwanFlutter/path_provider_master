#ifndef FLUTTER_PLUGIN_PATH_PROVIDER_MASTER_PLUGIN_H_
#define FLUTTER_PLUGIN_PATH_PROVIDER_MASTER_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>
#include <windows.h>
#include <shlobj.h>

#include <memory>
#include <string>

#include "messages.g.h"

namespace path_provider_master {

class PathProviderMasterPlugin : public flutter::Plugin, public PathProviderMasterPluginApi {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  PathProviderMasterPlugin();

  virtual ~PathProviderMasterPlugin();

  // Disallow copy and assign.
  PathProviderMasterPlugin(const PathProviderMasterPlugin&) = delete;
  PathProviderMasterPlugin& operator=(const PathProviderMasterPlugin&) = delete;

  ErrorOr<std::string> GetPlatformVersion() override;
  ErrorOr<std::optional<std::string>> GetTemporaryDirectory() override;
  ErrorOr<std::optional<std::string>> GetApplicationSupportDirectory() override;
  ErrorOr<std::optional<std::string>> GetLibraryDirectory() override;
  ErrorOr<std::optional<std::string>> GetApplicationDocumentsDirectory() override;
  ErrorOr<std::optional<std::string>> GetExternalStorageDirectory() override;
  ErrorOr<std::optional<::flutter::EncodableList>> GetExternalCacheDirectories() override;
  ErrorOr<std::optional<::flutter::EncodableList>> GetExternalStorageDirectories() override;
  ErrorOr<std::optional<std::string>> GetDownloadsDirectory() override;
  ErrorOr<std::optional<std::string>> GetPublicPicturesDirectory() override;
  ErrorOr<std::optional<std::string>> GetPublicVideosDirectory() override;
  ErrorOr<std::optional<std::string>> GetPublicMusicDirectory() override;
  ErrorOr<std::optional<std::string>> GetPublicDownloadsDirectory() override;
  ErrorOr<std::optional<std::string>> GetPublicDocumentsDirectory() override;
  ErrorOr<std::optional<std::string>> GetPublicDCIMDirectory() override;
  ErrorOr<std::optional<std::string>> GetStorageRootDirectory() override;

 private:
  std::string GetKnownFolderPath(const GUID& folder_id);
  std::string GetTemporaryPath();
  std::string GetAppDataPath();
};

}  // namespace path_provider_master

#endif  // FLUTTER_PLUGIN_PATH_PROVIDER_MASTER_PLUGIN_H_
