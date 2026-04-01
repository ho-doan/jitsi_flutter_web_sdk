#ifndef FLUTTER_PLUGIN_JITSU_SDK_PLUGIN_H_
#define FLUTTER_PLUGIN_JITSU_SDK_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace jitsu_sdk {

class JitsuSdkPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  JitsuSdkPlugin();

  virtual ~JitsuSdkPlugin();

  // Disallow copy and assign.
  JitsuSdkPlugin(const JitsuSdkPlugin&) = delete;
  JitsuSdkPlugin& operator=(const JitsuSdkPlugin&) = delete;

  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace jitsu_sdk

#endif  // FLUTTER_PLUGIN_JITSU_SDK_PLUGIN_H_
