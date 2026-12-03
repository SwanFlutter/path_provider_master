#include <flutter_linux/flutter_linux.h>
#include <gmock/gmock.h>
#include <gtest/gtest.h>

#include "include/path_provider_master/path_provider_master_plugin.h"
#include "path_provider_master_plugin_private.h"

// This demonstrates a simple unit test of the C portion of this plugin's
// implementation.
//
// Once you have built the plugin's example app, you can run these tests
// from the command line. For instance, for an x64 debug build, run
// $ build/linux/x64/debug/plugins/path_provider_master/path_provider_master_test

namespace path_provider_master {
namespace test {

TEST(PathProviderMasterPlugin, GetPlatformVersion) {
  g_autofree gchar* result = path_provider_master_plugin_get_platform_version();
  ASSERT_NE(result, nullptr);
  // The full string varies, so just validate that it has the right format.
  EXPECT_THAT(result, testing::StartsWith("Linux "));
}

}  // namespace test
}  // namespace path_provider_master
