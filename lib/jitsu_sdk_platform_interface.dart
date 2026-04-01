import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'jitsu_sdk_method_channel.dart';

abstract class JitsuSdkPlatform extends PlatformInterface {
  /// Constructs a JitsuSdkPlatform.
  JitsuSdkPlatform() : super(token: _token);

  static final Object _token = Object();

  static JitsuSdkPlatform _instance = MethodChannelJitsuSdk();

  /// The default instance of [JitsuSdkPlatform] to use.
  ///
  /// Defaults to [MethodChannelJitsuSdk].
  static JitsuSdkPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [JitsuSdkPlatform] when
  /// they register themselves.
  static set instance(JitsuSdkPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
