//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <jitsu_sdk/jitsu_sdk_plugin.h>

void fl_register_plugins(FlPluginRegistry* registry) {
  g_autoptr(FlPluginRegistrar) jitsu_sdk_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "JitsuSdkPlugin");
  jitsu_sdk_plugin_register_with_registrar(jitsu_sdk_registrar);
}
