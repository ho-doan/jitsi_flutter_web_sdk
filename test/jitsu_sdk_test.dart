import 'package:flutter_test/flutter_test.dart';
import 'package:jitsu_sdk/jitsu_sdk.dart';
import 'package:jitsu_sdk/jitsu_sdk_platform_interface.dart';
import 'package:jitsu_sdk/jitsu_sdk_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockJitsuSdkPlatform
    with MockPlatformInterfaceMixin
    implements JitsuSdkPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final JitsuSdkPlatform initialPlatform = JitsuSdkPlatform.instance;

  test('$MethodChannelJitsuSdk is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelJitsuSdk>());
  });

  test('getPlatformVersion', () async {
    JitsuSdk jitsuSdkPlugin = JitsuSdk();
    MockJitsuSdkPlatform fakePlatform = MockJitsuSdkPlatform();
    JitsuSdkPlatform.instance = fakePlatform;

    expect(await jitsuSdkPlugin.getPlatformVersion(), '42');
  });
}
