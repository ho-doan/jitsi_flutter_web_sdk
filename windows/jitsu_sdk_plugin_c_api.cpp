#include "include/jitsu_sdk/jitsu_sdk_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "jitsu_sdk_plugin.h"

void JitsuSdkPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  jitsu_sdk::JitsuSdkPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
