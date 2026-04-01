// In order to *not* need this ignore, consider extracting the "web" version
// of your plugin as a separate package, instead of inlining it in the same
// package as the core of your plugin.
// ignore: avoid_web_libraries_in_flutter

import 'dart:js_interop';
import 'dart:async';

import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:web/web.dart' as web;

import 'jitsu_sdk_platform_interface.dart';

const defaultDomain = 'hcm-dkp-075.local:8443';

@JS('JitsiMeetExternalAPI')
external JSAny? get _jitsiMeetExternalApiCtor;

@JS()
@anonymous
@staticInterop
class JitsiOptions {
  external factory JitsiOptions({
    String? roomName,
    JSAny? width,
    JSAny? height,
    JSAny? parentNode,
    JSAny? configOverwrite,
    JSAny? interfaceConfigOverwrite,
    String? jwt,
    JSAny? invitees,
    JSAny? userInfo,
    JSAny? devices,
    String? lang,
    String? release,
  });
}

@JS('JitsiMeetExternalAPI')
@staticInterop
class JitsiMeetExternalAPI {
  external factory JitsiMeetExternalAPI(String domain, JitsiOptions options);
}

extension JitsiMeetExternalAPIExtension on JitsiMeetExternalAPI {
  external void executeCommand(
    String command, [
    JSAny? arg1,
    JSAny? arg2,
    JSAny? arg3,
    JSAny? arg4,
    JSAny? arg5,
  ]);
  external void executeCommands(JSAny commands);
  external void on(String event, JSFunction callback);
  external void addEventListener(String event, JSFunction callback);
  external void dispose();
  external web.HTMLIFrameElement getIFrame();

  external JSPromise<JSAny?> captureCameraPicture([
    String? cameraFacingMode,
    String? descriptionText,
    String? titleText,
  ]);
  external JSPromise<JSAny?> captureLargeVideoScreenshot();
  external JSPromise<JSAny?> getAvailableDevices();
  external JSPromise<JSAny?> getContentSharingParticipants();
  external JSPromise<JSAny?> getCurrentDevices();
  external JSPromise<JSAny?> getDeploymentInfo();
  external JSPromise<JSAny?> getLivestreamUrl();
  external JSAny? getParticipantsInfo();
  external JSPromise<JSAny?> getRoomsInfo();
  external JSPromise<JSAny?> getSessionId();
  external JSPromise<JSAny?> getSharedDocumentUrl();
  external JSAny? getVideoQuality();
  external JSAny? getSupportedCommands();
  external JSAny? getSupportedEvents();
  external JSPromise<JSBoolean> isDeviceChangeAvailable([String? deviceType]);
  external JSPromise<JSBoolean> isDeviceListAvailable();
  external JSPromise<JSBoolean> isMultipleAudioInputSupported();
  external void pinParticipant(String participantId, [String? videoType]);
  external void resizeLargeVideo(num width, num height);
  external JSPromise<JSAny?> setAudioInputDevice(String deviceLabel, String deviceId);
  external JSPromise<JSAny?> setAudioOutputDevice(
    String deviceLabel,
    String deviceId,
  );
  external void setLargeVideoParticipant([String? participantId]);
  external JSPromise<JSAny?> setVideoInputDevice(String deviceLabel, String deviceId);
  external void setVirtualBackground(bool enabled, String backgroundImage);
  external void startRecording(JSAny options);
  external void stopRecording(String mode, [bool? transcription]);
  external int getNumberOfParticipants();
  external JSAny? getAvatarURL(String participantId);
  external JSAny? getDisplayName(String participantId);
  external JSAny? getEmail(String participantId);
  external JSPromise<JSBoolean> isAudioDisabled();
  external JSPromise<JSBoolean> isAudioMuted();
  external JSPromise<JSBoolean> isVideoMuted();
  external JSPromise<JSBoolean> isAudioAvailable();
  external JSPromise<JSBoolean> isVideoAvailable();
  external bool isVisitor();
  external JSPromise<JSBoolean> isModerationOn([String? mediaType]);
  external JSPromise<JSAny?> isP2pActive();
  external JSPromise<JSBoolean> isParticipantForceMuted(
    String participantId,
    [String? mediaType]
  );
  external JSPromise<JSBoolean> isParticipantsPaneOpen();
  external JSPromise<JSBoolean> isStartSilent();
  external JSPromise<JSAny?> listBreakoutRooms();
  external JSPromise<JSAny?> invite(JSAny invitees);
}

class JitsiMeetingOptions {
  const JitsiMeetingOptions({
    this.roomName,
    this.configOverwrite,
    this.interfaceConfigOverwrite,
    this.jwt,
    this.invitees,
    this.devices,
    this.userInfo,
    this.release,
    this.lang,
    this.width,
    this.height,
  });

  final String? roomName;
  final JSAny? configOverwrite;
  final JSAny? interfaceConfigOverwrite;
  final String? jwt;
  final JSAny? invitees;
  final JSAny? devices;
  final JSAny? userInfo;
  final String? release;
  final String? lang;
  final JSAny? width;
  final JSAny? height;
}

Future<void> ensureJitsiApiLoaded(String? domain) async {
  domain ??= defaultDomain;
  if (_jitsiMeetExternalApiCtor != null) {
    return;
  }

  final completer = Completer<void>();
  final script = web.HTMLScriptElement()
    ..src = 'https://$domain/external_api.js';
  script.addEventListener(
    'load',
    (web.Event _) {
      if (!completer.isCompleted) {
        completer.complete();
      }
    }.toJS,
  );
  script.addEventListener(
    'error',
    (web.Event _) {
      if (!completer.isCompleted) {
        completer.completeError(
          Exception('Failed to load Jitsi external_api.js'),
        );
      }
    }.toJS,
  );

  web.document.head?.appendChild(script);
  await completer.future;

  if (_jitsiMeetExternalApiCtor == null) {
    throw Exception('JitsiMeetExternalAPI is unavailable on window');
  }
}

JitsiMeetExternalAPI createJitsiMeeting(
  String viewId, {
  String? domain,
  JitsiMeetingOptions? options,
}) {
  final parentNode = web.document.getElementById(viewId);
  if (parentNode == null) {
    throw Exception('Parent node not found $viewId');
  }
  final meetingOptions = options ?? const JitsiMeetingOptions();
  final api = JitsiMeetExternalAPI(
    domain ?? defaultDomain,
    JitsiOptions(
      parentNode: parentNode,
      roomName: meetingOptions.roomName,
      configOverwrite: meetingOptions.configOverwrite,
      interfaceConfigOverwrite: meetingOptions.interfaceConfigOverwrite,
      jwt: meetingOptions.jwt,
      invitees: meetingOptions.invitees,
      devices: meetingOptions.devices,
      userInfo: meetingOptions.userInfo,
      release: meetingOptions.release,
      lang: meetingOptions.lang,
      width: meetingOptions.width ?? '100%'.toJS,
      height: meetingOptions.height ?? '100%'.toJS,
    ),
  );

  return api;
}

/// A web implementation of the JitsuSdkPlatform of the JitsuSdk plugin.
class JitsuSdkWeb extends JitsuSdkPlatform {
  /// Constructs a JitsuSdkWeb
  JitsuSdkWeb();

  static void registerWith(Registrar registrar) {
    JitsuSdkPlatform.instance = JitsuSdkWeb();
  }

  /// Returns a [String] containing the version of the platform.
  @override
  Future<String?> getPlatformVersion() async {
    final version = web.window.navigator.userAgent;
    return version;
  }
}
