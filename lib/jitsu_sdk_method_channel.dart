import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'jitsu_sdk_platform_interface.dart';

/// An implementation of [JitsuSdkPlatform] that uses method channels.
class MethodChannelJitsuSdk extends JitsuSdkPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('jitsu_sdk');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
