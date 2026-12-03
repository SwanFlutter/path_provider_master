#include "include/path_provider_master/path_provider_master_plugin.h"

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>
#include <sys/utsname.h>

#include <cstring>

#include "messages.g.h"
#include "path_provider_master_plugin_private.h"

#define PATH_PROVIDER_MASTER_PLUGIN(obj) \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), path_provider_master_plugin_get_type(), \
                              PathProviderMasterPlugin))

struct _PathProviderMasterPlugin {
  GObject parent_instance;
};

G_DEFINE_TYPE(PathProviderMasterPlugin, path_provider_master_plugin, g_object_get_type())

static gchar* get_home_directory() {
  const char* home = g_get_home_dir();
  return g_strdup(home);
}

static gchar* get_xdg_directory(const gchar* env_var, const gchar* fallback) {
  const char* dir = g_getenv(env_var);
  if (dir != nullptr && dir[0] != '\0') {
    return g_strdup(dir);
  }

  gchar* home = get_home_directory();
  gchar* result = g_build_filename(home, fallback, nullptr);
  g_free(home);
  return result;
}

gchar* path_provider_master_plugin_get_platform_version() {
  struct utsname uname_data = {};
  uname(&uname_data);
  return g_strdup_printf("Linux %s", uname_data.version);
}

static PathProviderMasterPathProviderMasterPluginApiGetPlatformVersionResponse *handle_get_platform_version(gpointer user_data) {
  g_autofree gchar *version = path_provider_master_plugin_get_platform_version();
  return path_provider_master_path_provider_master_plugin_api_get_platform_version_response_new(version);
}

static PathProviderMasterPathProviderMasterPluginApiGetTemporaryDirectoryResponse *handle_get_temporary_directory(gpointer user_data) {
  const gchar* temp_dir = g_get_tmp_dir();
  return path_provider_master_path_provider_master_plugin_api_get_temporary_directory_response_new(temp_dir);
}

static PathProviderMasterPathProviderMasterPluginApiGetApplicationSupportDirectoryResponse *handle_get_application_support_directory(gpointer user_data) {
  gchar* data_home = get_xdg_directory("XDG_DATA_HOME", ".local/share");
  PathProviderMasterPathProviderMasterPluginApiGetApplicationSupportDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_application_support_directory_response_new(data_home);
  g_free(data_home);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetLibraryDirectoryResponse *handle_get_library_directory(gpointer user_data) {
  return path_provider_master_path_provider_master_plugin_api_get_library_directory_response_new(nullptr);
}

static PathProviderMasterPathProviderMasterPluginApiGetApplicationDocumentsDirectoryResponse *handle_get_application_documents_directory(gpointer user_data) {
  gchar* documents = get_xdg_directory("XDG_DOCUMENTS_DIR", "Documents");
  PathProviderMasterPathProviderMasterPluginApiGetApplicationDocumentsDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_application_documents_directory_response_new(documents);
  g_free(documents);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetExternalStorageDirectoryResponse *handle_get_external_storage_directory(gpointer user_data) {
  return path_provider_master_path_provider_master_plugin_api_get_external_storage_directory_response_new(nullptr);
}

static PathProviderMasterPathProviderMasterPluginApiGetExternalCacheDirectoriesResponse *handle_get_external_cache_directories(gpointer user_data) {
  return path_provider_master_path_provider_master_plugin_api_get_external_cache_directories_response_new(nullptr);
}

static PathProviderMasterPathProviderMasterPluginApiGetExternalStorageDirectoriesResponse *handle_get_external_storage_directories(gpointer user_data) {
  return path_provider_master_path_provider_master_plugin_api_get_external_storage_directories_response_new(nullptr);
}

static PathProviderMasterPathProviderMasterPluginApiGetDownloadsDirectoryResponse *handle_get_downloads_directory(gpointer user_data) {
  gchar* downloads = get_xdg_directory("XDG_DOWNLOAD_DIR", "Downloads");
  PathProviderMasterPathProviderMasterPluginApiGetDownloadsDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_downloads_directory_response_new(downloads);
  g_free(downloads);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetPublicPicturesDirectoryResponse *handle_get_public_pictures_directory(gpointer user_data) {
  gchar* pictures = get_xdg_directory("XDG_PICTURES_DIR", "Pictures");
  PathProviderMasterPathProviderMasterPluginApiGetPublicPicturesDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_public_pictures_directory_response_new(pictures);
  g_free(pictures);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetPublicVideosDirectoryResponse *handle_get_public_videos_directory(gpointer user_data) {
  gchar* videos = get_xdg_directory("XDG_VIDEOS_DIR", "Videos");
  PathProviderMasterPathProviderMasterPluginApiGetPublicVideosDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_public_videos_directory_response_new(videos);
  g_free(videos);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetPublicMusicDirectoryResponse *handle_get_public_music_directory(gpointer user_data) {
  gchar* music = get_xdg_directory("XDG_MUSIC_DIR", "Music");
  PathProviderMasterPathProviderMasterPluginApiGetPublicMusicDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_public_music_directory_response_new(music);
  g_free(music);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetPublicDownloadsDirectoryResponse *handle_get_public_downloads_directory(gpointer user_data) {
  gchar* downloads = get_xdg_directory("XDG_DOWNLOAD_DIR", "Downloads");
  PathProviderMasterPathProviderMasterPluginApiGetPublicDownloadsDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_public_downloads_directory_response_new(downloads);
  g_free(downloads);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetPublicDocumentsDirectoryResponse *handle_get_public_documents_directory(gpointer user_data) {
  gchar* documents = get_xdg_directory("XDG_DOCUMENTS_DIR", "Documents");
  PathProviderMasterPathProviderMasterPluginApiGetPublicDocumentsDirectoryResponse* response =
      path_provider_master_path_provider_master_plugin_api_get_public_documents_directory_response_new(documents);
  g_free(documents);
  return response;
}

static PathProviderMasterPathProviderMasterPluginApiGetPublicDCIMDirectoryResponse *handle_get_public_d_c_i_m_directory(gpointer user_data) {
  return path_provider_master_path_provider_master_plugin_api_get_public_d_c_i_m_directory_response_new(nullptr);
}

static PathProviderMasterPathProviderMasterPluginApiGetStorageRootDirectoryResponse *handle_get_storage_root_directory(gpointer user_data) {
  return path_provider_master_path_provider_master_plugin_api_get_storage_root_directory_response_new(nullptr);
}

static void path_provider_master_plugin_dispose(GObject* object) {
  G_OBJECT_CLASS(path_provider_master_plugin_parent_class)->dispose(object);
}

static void path_provider_master_plugin_class_init(PathProviderMasterPluginClass* klass) {
  G_OBJECT_CLASS(klass)->dispose = path_provider_master_plugin_dispose;
}

static void path_provider_master_plugin_init(PathProviderMasterPlugin* self) {}

void path_provider_master_plugin_register_with_registrar(FlPluginRegistrar* registrar) {
  PathProviderMasterPlugin* plugin = PATH_PROVIDER_MASTER_PLUGIN(
      g_object_new(path_provider_master_plugin_get_type(), nullptr));

  static PathProviderMasterPathProviderMasterPluginApiVTable api_vtable = {
    .get_platform_version = handle_get_platform_version,
    .get_temporary_directory = handle_get_temporary_directory,
    .get_application_support_directory = handle_get_application_support_directory,
    .get_library_directory = handle_get_library_directory,
    .get_application_documents_directory = handle_get_application_documents_directory,
    .get_external_storage_directory = handle_get_external_storage_directory,
    .get_external_cache_directories = handle_get_external_cache_directories,
    .get_external_storage_directories = handle_get_external_storage_directories,
    .get_downloads_directory = handle_get_downloads_directory,
    .get_public_pictures_directory = handle_get_public_pictures_directory,
    .get_public_videos_directory = handle_get_public_videos_directory,
    .get_public_music_directory = handle_get_public_music_directory,
    .get_public_downloads_directory = handle_get_public_downloads_directory,
    .get_public_documents_directory = handle_get_public_documents_directory,
    .get_public_d_c_i_m_directory = handle_get_public_d_c_i_m_directory,
    .get_storage_root_directory = handle_get_storage_root_directory
  };
  path_provider_master_path_provider_master_plugin_api_set_method_handlers(
    fl_plugin_registrar_get_messenger(registrar), nullptr,
    &api_vtable, g_object_ref(plugin), g_object_unref);

  g_object_unref(plugin);
}
