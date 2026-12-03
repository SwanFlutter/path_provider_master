#include "path_provider_master_plugin.h"

// This must be included before many other Windows headers.
#include <windows.h>
#include <shlobj.h>

// For getPlatformVersion; remove unless needed for your plugin implementation.
#include <VersionHelpers.h>

#include <flutter/plugin_registrar_windows.h>

#include <memory>
#include <sstream>

#include "messages.g.h"

namespace path_provider_master {

// static
void PathProviderMasterPlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows *registrar) {
  auto plugin = std::make_unique<PathProviderMasterPlugin>();
  PathProviderMasterPluginApi::SetUp(registrar->messenger(), plugin.get());
  registrar->AddPlugin(std::move(plugin));
}

PathProviderMasterPlugin::PathProviderMasterPlugin() {}

PathProviderMasterPlugin::~PathProviderMasterPlugin() {}

std::string PathProviderMasterPlugin::GetKnownFolderPath(const GUID& folder_id) {
  PWSTR path = nullptr;
  HRESULT hr = SHGetKnownFolderPath(folder_id, 0, nullptr, &path);

  if (SUCCEEDED(hr)) {
    int size = WideCharToMultiByte(CP_UTF8, 0, path, -1, nullptr, 0, nullptr, nullptr);
    std::string result(size - 1, 0);
    WideCharToMultiByte(CP_UTF8, 0, path, -1, &result[0], size, nullptr, nullptr);
    CoTaskMemFree(path);
    return result;
  }

  return "";
}

std::string PathProviderMasterPlugin::GetTemporaryPath() {
  wchar_t temp_path[MAX_PATH];
  DWORD result = GetTempPathW(MAX_PATH, temp_path);

  if (result > 0) {
    int size = WideCharToMultiByte(CP_UTF8, 0, temp_path, -1, nullptr, 0, nullptr, nullptr);
    std::string path(size - 1, 0);
    WideCharToMultiByte(CP_UTF8, 0, temp_path, -1, &path[0], size, nullptr, nullptr);

    if (!path.empty() && path.back() == '\\') {
      path.pop_back();
    }

    return path;
  }

  return "";
}

std::string PathProviderMasterPlugin::GetAppDataPath() {
  return GetKnownFolderPath(FOLDERID_RoamingAppData);
}

ErrorOr<std::string> PathProviderMasterPlugin::GetPlatformVersion() {
  std::ostringstream version_stream;
  version_stream << "Windows ";
  if (IsWindows10OrGreater()) {
    version_stream << "10+";
  } else if (IsWindows8OrGreater()) {
    version_stream << "8";
  }
  return version_stream.str();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetTemporaryDirectory() {
  std::string path = GetTemporaryPath();
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetApplicationSupportDirectory() {
  std::string path = GetAppDataPath();
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetLibraryDirectory() {
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetApplicationDocumentsDirectory() {
  std::string path = GetKnownFolderPath(FOLDERID_Documents);
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetExternalStorageDirectory() {
  return std::optional<std::string>();
}

ErrorOr<std::optional<::flutter::EncodableList>> PathProviderMasterPlugin::GetExternalCacheDirectories() {
  return std::optional<::flutter::EncodableList>();
}

ErrorOr<std::optional<::flutter::EncodableList>> PathProviderMasterPlugin::GetExternalStorageDirectories() {
  return std::optional<::flutter::EncodableList>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetDownloadsDirectory() {
  std::string path = GetKnownFolderPath(FOLDERID_Downloads);
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetPublicPicturesDirectory() {
  std::string path = GetKnownFolderPath(FOLDERID_PublicPictures);
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetPublicVideosDirectory() {
  std::string path = GetKnownFolderPath(FOLDERID_PublicVideos);
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetPublicMusicDirectory() {
  std::string path = GetKnownFolderPath(FOLDERID_PublicMusic);
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetPublicDownloadsDirectory() {
  std::string path = GetKnownFolderPath(FOLDERID_PublicDownloads);
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetPublicDocumentsDirectory() {
  std::string path = GetKnownFolderPath(FOLDERID_PublicDocuments);
  if (!path.empty()) {
    return std::optional<std::string>(path);
  }
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetPublicDCIMDirectory() {
  return std::optional<std::string>();
}

ErrorOr<std::optional<std::string>> PathProviderMasterPlugin::GetStorageRootDirectory() {
  return std::optional<std::string>();
}

}  // namespace path_provider_master
