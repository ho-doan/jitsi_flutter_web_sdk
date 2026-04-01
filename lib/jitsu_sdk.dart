import 'dart:js_interop';
import 'dart:convert';

import 'package:flutter/widgets.dart';

import 'jitsu_sdk_platform_interface.dart';
import 'jitsu_sdk_web.dart';
import 'dart:ui_web' as ui;
import 'package:web/web.dart' as web;

@JS('JSON.stringify')
external String _jsonStringify(JSAny value);
@JS('JSON.parse')
external JSAny _jsonParse(String value);

class JitsuSdk {
  Future<String?> getPlatformVersion() {
    return JitsuSdkPlatform.instance.getPlatformVersion();
  }

  Future<void> initialize(String domain) {
    return JitsuSdkPlatform.instance.getPlatformVersion();
  }
}

abstract class JitsiControllerCallback {
  @visibleForTesting
  void readyToClose() {}
}

typedef JitsiEventPayloadCallback = void Function(Object? payload);

class JitsiIFrameEvents {
  static const String cameraError = 'cameraError';
  static const String avatarChanged = 'avatarChanged';
  static const String audioAvailabilityChanged = 'audioAvailabilityChanged';
  static const String audioMuteStatusChanged = 'audioMuteStatusChanged';
  static const String breakoutRoomsUpdated = 'breakoutRoomsUpdated';
  static const String browserSupport = 'browserSupport';
  static const String contentSharingParticipantsChanged =
      'contentSharingParticipantsChanged';
  static const String customNotificationActionTriggered =
      'customNotificationActionTriggered';
  static const String dataChannelOpened = 'dataChannelOpened';
  static const String endpointTextMessageReceived = 'endpointTextMessageReceived';
  static const String nonParticipantMessageReceived =
      'nonParticipantMessageReceived';
  static const String faceLandmarkDetected = 'faceLandmarkDetected';
  static const String errorOccurred = 'errorOccurred';
  static const String knockingParticipant = 'knockingParticipant';
  static const String largeVideoChanged = 'largeVideoChanged';
  static const String log = 'log';
  static const String micError = 'micError';
  static const String screenSharingStatusChanged = 'screenSharingStatusChanged';
  static const String dominantSpeakerChanged = 'dominantSpeakerChanged';
  static const String raiseHandUpdated = 'raiseHandUpdated';
  static const String tileViewChanged = 'tileViewChanged';
  static const String chatUpdated = 'chatUpdated';
  static const String incomingMessage = 'incomingMessage';
  static const String mouseEnter = 'mouseEnter';
  static const String mouseLeave = 'mouseLeave';
  static const String mouseMove = 'mouseMove';
  static const String participantMenuButtonClick = 'participantMenuButtonClick';
  static const String toolbarButtonClicked = 'toolbarButtonClicked';
  static const String outgoingMessage = 'outgoingMessage';
  static const String displayNameChange = 'displayNameChange';
  static const String deviceListChanged = 'deviceListChanged';
  static const String emailChange = 'emailChange';
  static const String feedbackSubmitted = 'feedbackSubmitted';
  static const String fileDeleted = 'fileDeleted';
  static const String fileUploaded = 'fileUploaded';
  static const String filmstripDisplayChanged = 'filmstripDisplayChanged';
  static const String toolbarVisibilityChanged = 'toolbarVisibilityChanged';
  static const String moderationStatusChanged = 'moderationStatusChanged';
  static const String moderationParticipantApproved =
      'moderationParticipantApproved';
  static const String moderationParticipantRejected =
      'moderationParticipantRejected';
  static const String notificationTriggered = 'notificationTriggered';
  static const String participantJoined = 'participantJoined';
  static const String participantKickedOut = 'participantKickedOut';
  static const String participantLeft = 'participantLeft';
  static const String participantRoleChanged = 'participantRoleChanged';
  static const String participantsPaneToggled = 'participantsPaneToggled';
  static const String participantMuted = 'participantMuted';
  static const String passwordRequired = 'passwordRequired';
  static const String videoConferenceJoined = 'videoConferenceJoined';
  static const String videoConferenceLeft = 'videoConferenceLeft';
  static const String conferenceCreatedTimestamp = 'conferenceCreatedTimestamp';
  static const String videoAvailabilityChanged = 'videoAvailabilityChanged';
  static const String videoMuteStatusChanged = 'videoMuteStatusChanged';
  static const String videoQualityChanged = 'videoQualityChanged';
  static const String readyToClose = 'readyToClose';
  static const String recordingLinkAvailable = 'recordingLinkAvailable';
  static const String recordingStatusChanged = 'recordingStatusChanged';
  static const String subjectChange = 'subjectChange';
  static const String suspendDetected = 'suspendDetected';
  static const String peerConnectionFailure = 'peerConnectionFailure';
  static const String transcribingStatusChanged = 'transcribingStatusChanged';
  static const String transcriptionChunkReceived = 'transcriptionChunkReceived';
  static const String whiteboardStatusChanged = 'whiteboardStatusChanged';
  static const String p2pStatusChanged = 'p2pStatusChanged';
  static const String audioOnlyChanged = 'audioOnlyChanged';

  static const List<String> all = <String>[
    cameraError,
    avatarChanged,
    audioAvailabilityChanged,
    audioMuteStatusChanged,
    breakoutRoomsUpdated,
    browserSupport,
    contentSharingParticipantsChanged,
    customNotificationActionTriggered,
    dataChannelOpened,
    endpointTextMessageReceived,
    nonParticipantMessageReceived,
    faceLandmarkDetected,
    errorOccurred,
    knockingParticipant,
    largeVideoChanged,
    log,
    micError,
    screenSharingStatusChanged,
    dominantSpeakerChanged,
    raiseHandUpdated,
    tileViewChanged,
    chatUpdated,
    incomingMessage,
    mouseEnter,
    mouseLeave,
    mouseMove,
    participantMenuButtonClick,
    toolbarButtonClicked,
    outgoingMessage,
    displayNameChange,
    deviceListChanged,
    emailChange,
    feedbackSubmitted,
    fileDeleted,
    fileUploaded,
    filmstripDisplayChanged,
    toolbarVisibilityChanged,
    moderationStatusChanged,
    moderationParticipantApproved,
    moderationParticipantRejected,
    notificationTriggered,
    participantJoined,
    participantKickedOut,
    participantLeft,
    participantRoleChanged,
    participantsPaneToggled,
    participantMuted,
    passwordRequired,
    videoConferenceJoined,
    videoConferenceLeft,
    conferenceCreatedTimestamp,
    videoAvailabilityChanged,
    videoMuteStatusChanged,
    videoQualityChanged,
    readyToClose,
    recordingLinkAvailable,
    recordingStatusChanged,
    subjectChange,
    suspendDetected,
    peerConnectionFailure,
    transcribingStatusChanged,
    transcriptionChunkReceived,
    whiteboardStatusChanged,
    p2pStatusChanged,
    audioOnlyChanged,
  ];
}

class JitsiIFrameCommands {
  static const String displayName = 'displayName';
  static const String password = 'password';
  static const String toggleLobby = 'toggleLobby';
  static const String sendTones = 'sendTones';
  static const String startShareVideo = 'startShareVideo';
  static const String stopShareVideo = 'stopShareVideo';
  static const String subject = 'subject';
  static const String localSubject = 'localSubject';
  static const String toggleAudio = 'toggleAudio';
  static const String toggleVideo = 'toggleVideo';
  static const String toggleFilmStrip = 'toggleFilmStrip';
  static const String toggleChat = 'toggleChat';
  static const String toggleRaiseHand = 'toggleRaiseHand';
  static const String toggleShareScreen = 'toggleShareScreen';
  static const String setNoiseSuppressionEnabled = 'setNoiseSuppressionEnabled';
  static const String toggleSubtitles = 'toggleSubtitles';
  static const String toggleTileView = 'toggleTileView';
  static const String hangup = 'hangup';
  static const String endConference = 'endConference';
  static const String email = 'email';
  static const String sendCameraFacingMode = 'sendCameraFacingMode';
  static const String sendEndpointTextMessage = 'sendEndpointTextMessage';
  static const String setLargeVideoParticipant = 'setLargeVideoParticipant';
  static const String setVideoQuality = 'setVideoQuality';
  static const String muteEveryone = 'muteEveryone';
  static const String muteRemoteParticipant = 'muteRemoteParticipant';
  static const String startRecording = 'startRecording';
  static const String stopRecording = 'stopRecording';
  static const String initiatePrivateChat = 'initiatePrivateChat';
  static const String cancelPrivateChat = 'cancelPrivateChat';
  static const String kickParticipant = 'kickParticipant';
  static const String grantModerator = 'grantModerator';
  static const String overwriteConfig = 'overwriteConfig';
  static const String sendChatMessage = 'sendChatMessage';
  static const String setFollowMe = 'setFollowMe';
  static const String setSubtitles = 'setSubtitles';
  static const String setTileView = 'setTileView';
  static const String answerKnockingParticipant = 'answerKnockingParticipant';
  static const String toggleCamera = 'toggleCamera';
  static const String toggleCameraMirror = 'toggleCameraMirror';
  static const String toggleVirtualBackgroundDialog =
      'toggleVirtualBackgroundDialog';
  static const String pinParticipant = 'pinParticipant';
  static const String setParticipantVolume = 'setParticipantVolume';
  static const String toggleParticipantsPane = 'toggleParticipantsPane';
  static const String toggleModeration = 'toggleModeration';
  static const String askToUnmute = 'askToUnmute';
  static const String approveVideo = 'approveVideo';
  static const String rejectParticipant = 'rejectParticipant';
  static const String addBreakoutRoom = 'addBreakoutRoom';
  static const String autoAssignToBreakoutRooms = 'autoAssignToBreakoutRooms';
  static const String closeBreakoutRoom = 'closeBreakoutRoom';
  static const String joinBreakoutRoom = 'joinBreakoutRoom';
  static const String removeBreakoutRoom = 'removeBreakoutRoom';
  static const String resizeFilmStrip = 'resizeFilmStrip';
  static const String resizeLargeVideo = 'resizeLargeVideo';
  static const String sendParticipantToRoom = 'sendParticipantToRoom';
  static const String overwriteNames = 'overwriteNames';
  static const String showNotification = 'showNotification';
  static const String hideNotification = 'hideNotification';
  static const String toggleWhiteboard = 'toggleWhiteboard';
  static const String setAssumedBandwidthBps = 'setAssumedBandwidthBps';
  static const String setBlurredBackground = 'setBlurredBackground';
  static const String setAudioOnly = 'setAudioOnly';
  static const String setVirtualBackground = 'setVirtualBackground';

  static const List<String> all = <String>[
    displayName,
    password,
    toggleLobby,
    sendTones,
    startShareVideo,
    stopShareVideo,
    subject,
    localSubject,
    toggleAudio,
    toggleVideo,
    toggleFilmStrip,
    toggleChat,
    toggleRaiseHand,
    toggleShareScreen,
    setNoiseSuppressionEnabled,
    toggleSubtitles,
    toggleTileView,
    hangup,
    endConference,
    email,
    sendCameraFacingMode,
    sendEndpointTextMessage,
    setLargeVideoParticipant,
    setVideoQuality,
    muteEveryone,
    muteRemoteParticipant,
    startRecording,
    stopRecording,
    initiatePrivateChat,
    cancelPrivateChat,
    kickParticipant,
    grantModerator,
    overwriteConfig,
    sendChatMessage,
    setFollowMe,
    setSubtitles,
    setTileView,
    answerKnockingParticipant,
    toggleCamera,
    toggleCameraMirror,
    toggleVirtualBackgroundDialog,
    pinParticipant,
    setParticipantVolume,
    toggleParticipantsPane,
    toggleModeration,
    askToUnmute,
    approveVideo,
    rejectParticipant,
    addBreakoutRoom,
    autoAssignToBreakoutRooms,
    closeBreakoutRoom,
    joinBreakoutRoom,
    removeBreakoutRoom,
    resizeFilmStrip,
    resizeLargeVideo,
    sendParticipantToRoom,
    overwriteNames,
    showNotification,
    hideNotification,
    toggleWhiteboard,
    setAssumedBandwidthBps,
    setBlurredBackground,
    setAudioOnly,
    setVirtualBackground,
  ];
}

class JitsiIFrameFunctions {
  static const String captureCameraPicture = 'captureCameraPicture';
  static const String captureLargeVideoScreenshot = 'captureLargeVideoScreenshot';
  static const String getAvailableDevices = 'getAvailableDevices';
  static const String getContentSharingParticipants = 'getContentSharingParticipants';
  static const String getCurrentDevices = 'getCurrentDevices';
  static const String getDeploymentInfo = 'getDeploymentInfo';
  static const String getLivestreamUrl = 'getLivestreamUrl';
  static const String getParticipantsInfo = 'getParticipantsInfo';
  static const String getRoomsInfo = 'getRoomsInfo';
  static const String getSessionId = 'getSessionId';
  static const String getSharedDocumentUrl = 'getSharedDocumentUrl';
  static const String getVideoQuality = 'getVideoQuality';
  static const String getSupportedCommands = 'getSupportedCommands';
  static const String getSupportedEvents = 'getSupportedEvents';
  static const String isDeviceChangeAvailable = 'isDeviceChangeAvailable';
  static const String isDeviceListAvailable = 'isDeviceListAvailable';
  static const String isMultipleAudioInputSupported =
      'isMultipleAudioInputSupported';
  static const String pinParticipant = 'pinParticipant';
  static const String resizeLargeVideo = 'resizeLargeVideo';
  static const String setAudioInputDevice = 'setAudioInputDevice';
  static const String setAudioOutputDevice = 'setAudioOutputDevice';
  static const String setLargeVideoParticipant = 'setLargeVideoParticipant';
  static const String setVideoInputDevice = 'setVideoInputDevice';
  static const String setVirtualBackground = 'setVirtualBackground';
  static const String startRecording = 'startRecording';
  static const String stopRecording = 'stopRecording';
  static const String getNumberOfParticipants = 'getNumberOfParticipants';
  static const String getAvatarURL = 'getAvatarURL';
  static const String getDisplayName = 'getDisplayName';
  static const String getEmail = 'getEmail';
  static const String getIFrame = 'getIFrame';
  static const String isAudioDisabled = 'isAudioDisabled';
  static const String isAudioMuted = 'isAudioMuted';
  static const String isVideoMuted = 'isVideoMuted';
  static const String isAudioAvailable = 'isAudioAvailable';
  static const String isVideoAvailable = 'isVideoAvailable';
  static const String isVisitor = 'isVisitor';
  static const String isModerationOn = 'isModerationOn';
  static const String isP2pActive = 'isP2pActive';
  static const String isParticipantForceMuted = 'isParticipantForceMuted';
  static const String isParticipantsPaneOpen = 'isParticipantsPaneOpen';
  static const String isStartSilent = 'isStartSilent';
  static const String listBreakoutRooms = 'listBreakoutRooms';
  static const String invite = 'invite';
  static const String dispose = 'dispose';
}

class JitsiController extends JitsiControllerCallback {
  JitsiMeetExternalAPI? _api;

  String stringifyPayload(Object? payload) {
    if (payload == null) {
      return 'null';
    }

    if (payload is String || payload is num || payload is bool) {
      return payload.toString();
    }

    try {
      return _jsonStringify(payload as JSAny);
    } catch (_) {
      return payload.toString();
    }
  }

  void attachApi(JitsiMeetExternalAPI api) {
    _api = api;
  }

  JSAny? _toJSAny(Object? value) {
    if (value == null) {
      return null;
    }
    if (value is String) {
      return value.toJS;
    }
    if (value is bool) {
      return value.toJS;
    }
    if (value is int) {
      return value.toJS;
    }
    if (value is double) {
      return value.toJS;
    }
    if (value is num) {
      return value.toDouble().toJS;
    }
    if (value is Map || value is List) {
      return _jsonParse(jsonEncode(value));
    }
    return _jsonParse(jsonEncode(value.toString()));
  }

  Object? _fromJSAny(JSAny? value) {
    if (value == null) {
      return null;
    }
    try {
      return jsonDecode(_jsonStringify(value));
    } catch (_) {
      return value.toString();
    }
  }

  Future<Object?> invokeFunction(
    String functionName, [
    List<Object?> args = const <Object?>[],
  ]) async {
    final api = _api;
    if (api == null) {
      throw StateError('Jitsi API is not attached');
    }

    switch (functionName) {
      case JitsiIFrameFunctions.captureCameraPicture:
        final res = await api.captureCameraPicture(
          args.isNotEmpty ? args[0] as String? : null,
          args.length > 1 ? args[1] as String? : null,
          args.length > 2 ? args[2] as String? : null,
        ).toDart;
        return _fromJSAny(res);
      case JitsiIFrameFunctions.captureLargeVideoScreenshot:
        return _fromJSAny(await api.captureLargeVideoScreenshot().toDart);
      case JitsiIFrameFunctions.getAvailableDevices:
        return _fromJSAny(await api.getAvailableDevices().toDart);
      case JitsiIFrameFunctions.getContentSharingParticipants:
        return _fromJSAny(await api.getContentSharingParticipants().toDart);
      case JitsiIFrameFunctions.getCurrentDevices:
        return _fromJSAny(await api.getCurrentDevices().toDart);
      case JitsiIFrameFunctions.getDeploymentInfo:
        return _fromJSAny(await api.getDeploymentInfo().toDart);
      case JitsiIFrameFunctions.getLivestreamUrl:
        return _fromJSAny(await api.getLivestreamUrl().toDart);
      case JitsiIFrameFunctions.getParticipantsInfo:
        return _fromJSAny(api.getParticipantsInfo());
      case JitsiIFrameFunctions.getRoomsInfo:
        return _fromJSAny(await api.getRoomsInfo().toDart);
      case JitsiIFrameFunctions.getSessionId:
        return _fromJSAny(await api.getSessionId().toDart);
      case JitsiIFrameFunctions.getSharedDocumentUrl:
        return _fromJSAny(await api.getSharedDocumentUrl().toDart);
      case JitsiIFrameFunctions.getVideoQuality:
        return _fromJSAny(api.getVideoQuality());
      case JitsiIFrameFunctions.getSupportedCommands:
        return _fromJSAny(api.getSupportedCommands());
      case JitsiIFrameFunctions.getSupportedEvents:
        return _fromJSAny(api.getSupportedEvents());
      case JitsiIFrameFunctions.isDeviceChangeAvailable:
        return (await api
                .isDeviceChangeAvailable(
                  args.isNotEmpty ? args[0] as String? : null,
                )
                .toDart)
            .toDart;
      case JitsiIFrameFunctions.isDeviceListAvailable:
        return (await api.isDeviceListAvailable().toDart).toDart;
      case JitsiIFrameFunctions.isMultipleAudioInputSupported:
        return (await api.isMultipleAudioInputSupported().toDart).toDart;
      case JitsiIFrameFunctions.pinParticipant:
        api.pinParticipant(
          args[0] as String,
          args.length > 1 ? args[1] as String? : null,
        );
        return null;
      case JitsiIFrameFunctions.resizeLargeVideo:
        api.resizeLargeVideo(args[0] as num, args[1] as num);
        return null;
      case JitsiIFrameFunctions.setAudioInputDevice:
        return _fromJSAny(
          await api.setAudioInputDevice(args[0] as String, args[1] as String).toDart,
        );
      case JitsiIFrameFunctions.setAudioOutputDevice:
        return _fromJSAny(
          await api.setAudioOutputDevice(args[0] as String, args[1] as String).toDart,
        );
      case JitsiIFrameFunctions.setLargeVideoParticipant:
        api.setLargeVideoParticipant(
          args.isNotEmpty ? args[0] as String? : null,
        );
        return null;
      case JitsiIFrameFunctions.setVideoInputDevice:
        return _fromJSAny(
          await api.setVideoInputDevice(args[0] as String, args[1] as String).toDart,
        );
      case JitsiIFrameFunctions.setVirtualBackground:
        api.setVirtualBackground(args[0] as bool, args[1] as String);
        return null;
      case JitsiIFrameFunctions.startRecording:
        api.startRecording(_toJSAny(args[0])!);
        return null;
      case JitsiIFrameFunctions.stopRecording:
        api.stopRecording(
          args[0] as String,
          args.length > 1 ? args[1] as bool? : null,
        );
        return null;
      case JitsiIFrameFunctions.getNumberOfParticipants:
        return api.getNumberOfParticipants();
      case JitsiIFrameFunctions.getAvatarURL:
        return _fromJSAny(api.getAvatarURL(args[0] as String));
      case JitsiIFrameFunctions.getDisplayName:
        return _fromJSAny(api.getDisplayName(args[0] as String));
      case JitsiIFrameFunctions.getEmail:
        return _fromJSAny(api.getEmail(args[0] as String));
      case JitsiIFrameFunctions.getIFrame:
        return api.getIFrame();
      case JitsiIFrameFunctions.isAudioDisabled:
        return (await api.isAudioDisabled().toDart).toDart;
      case JitsiIFrameFunctions.isAudioMuted:
        return (await api.isAudioMuted().toDart).toDart;
      case JitsiIFrameFunctions.isVideoMuted:
        return (await api.isVideoMuted().toDart).toDart;
      case JitsiIFrameFunctions.isAudioAvailable:
        return (await api.isAudioAvailable().toDart).toDart;
      case JitsiIFrameFunctions.isVideoAvailable:
        return (await api.isVideoAvailable().toDart).toDart;
      case JitsiIFrameFunctions.isVisitor:
        return api.isVisitor();
      case JitsiIFrameFunctions.isModerationOn:
        return (await api
                .isModerationOn(args.isNotEmpty ? args[0] as String? : null)
                .toDart)
            .toDart;
      case JitsiIFrameFunctions.isP2pActive:
        return _fromJSAny(await api.isP2pActive().toDart);
      case JitsiIFrameFunctions.isParticipantForceMuted:
        return (await api
                .isParticipantForceMuted(
                  args[0] as String,
                  args.length > 1 ? args[1] as String? : null,
                )
                .toDart)
            .toDart;
      case JitsiIFrameFunctions.isParticipantsPaneOpen:
        return (await api.isParticipantsPaneOpen().toDart).toDart;
      case JitsiIFrameFunctions.isStartSilent:
        return (await api.isStartSilent().toDart).toDart;
      case JitsiIFrameFunctions.listBreakoutRooms:
        return _fromJSAny(await api.listBreakoutRooms().toDart);
      case JitsiIFrameFunctions.invite:
        return _fromJSAny(await api.invite(_toJSAny(args[0])!).toDart);
      case JitsiIFrameFunctions.dispose:
        api.dispose();
        return null;
      default:
        throw UnsupportedError('Unsupported function: $functionName');
    }
  }

  Future<Map<String, Object?>> invokeFunctions(
    Map<String, List<Object?>> functions,
  ) async {
    final result = <String, Object?>{};
    for (final entry in functions.entries) {
      result[entry.key] = await invokeFunction(entry.key, entry.value);
    }
    return result;
  }

  void execute(String command, [List<Object?> args = const <Object?>[]]) {
    final a = args.map(_toJSAny).toList();
    switch (a.length) {
      case 0:
        _api?.executeCommand(command);
        return;
      case 1:
        _api?.executeCommand(command, a[0]);
        return;
      case 2:
        _api?.executeCommand(command, a[0], a[1]);
        return;
      case 3:
        _api?.executeCommand(command, a[0], a[1], a[2]);
        return;
      case 4:
        _api?.executeCommand(command, a[0], a[1], a[2], a[3]);
        return;
      case 5:
        _api?.executeCommand(command, a[0], a[1], a[2], a[3], a[4]);
        return;
      default:
        throw UnsupportedError(
          'execute supports up to 5 args, got ${a.length} for $command',
        );
    }
  }

  void executeMany(Map<String, List<Object?>> commands) {
    _api?.executeCommands(_jsonParse(jsonEncode(commands)));
  }

  void toggleAudio() => execute(JitsiIFrameCommands.toggleAudio);
  void toggleVideo() => execute(JitsiIFrameCommands.toggleVideo);
  void toggleChat() => execute(JitsiIFrameCommands.toggleChat);
  void toggleRaiseHand() => execute(JitsiIFrameCommands.toggleRaiseHand);
  void toggleTileView() => execute(JitsiIFrameCommands.toggleTileView);
  void toggleShareScreen() => execute(JitsiIFrameCommands.toggleShareScreen);
  void hangup() => execute(JitsiIFrameCommands.hangup);
  void setDisplayName(String name) => execute(JitsiIFrameCommands.displayName, [
    name,
  ]);
  void setSubject(String subject) => execute(JitsiIFrameCommands.subject, [
    subject,
  ]);
  Future<Object?> getAvailableDevices() =>
      invokeFunction(JitsiIFrameFunctions.getAvailableDevices);
  Future<Object?> getCurrentDevices() =>
      invokeFunction(JitsiIFrameFunctions.getCurrentDevices);
  Future<int?> getNumberOfParticipants() async =>
      (await invokeFunction(JitsiIFrameFunctions.getNumberOfParticipants))
          as int?;
  Future<bool?> isAudioMuted() async =>
      (await invokeFunction(JitsiIFrameFunctions.isAudioMuted)) as bool?;
  Future<bool?> isVideoMuted() async =>
      (await invokeFunction(JitsiIFrameFunctions.isVideoMuted)) as bool?;

  void on(String eventName, JitsiEventPayloadCallback callback) {
    _api?.on(eventName, ((JSAny? payload) => callback(payload)).toJS);
  }

  void onMany(
    Iterable<String> eventNames,
    void Function(String eventName, Object? payload) callback,
  ) {
    for (final eventName in eventNames) {
      on(eventName, (payload) => callback(eventName, payload));
    }
  }

  void onKnockingParticipant(JitsiEventPayloadCallback callback) {
    _api?.on(
      'knockingParticipant',
      ((JSAny? payload) => callback(payload)).toJS,
    );
  }

  void onAudioMuteStatusChanged(JitsiEventPayloadCallback callback) {
    _api?.on(
      'audioMuteStatusChanged',
      ((JSAny? payload) => callback(payload)).toJS,
    );
  }

  void onVideoMuteStatusChanged(JitsiEventPayloadCallback callback) {
    _api?.on(
      'videoMuteStatusChanged',
      ((JSAny? payload) => callback(payload)).toJS,
    );
  }

  void onRaiseHandUpdated(JitsiEventPayloadCallback callback) {
    _api?.on('raiseHandUpdated', ((JSAny? payload) => callback(payload)).toJS);
  }

  void onTitleViewChanged(JitsiEventPayloadCallback callback) {
    _api?.on('titleViewChanged', ((JSAny? payload) => callback(payload)).toJS);
  }

  void onChatUpdated(JitsiEventPayloadCallback callback) {
    _api?.on('chatUpdated', ((JSAny? payload) => callback(payload)).toJS);
  }
}

typedef JitsiApiReadyCallback = void Function(JitsiMeetExternalAPI api);
typedef JitsiReadyToCloseCallback = void Function();
typedef JitsiIFrameRefCallback = void Function(web.HTMLIFrameElement? iframe);

class JitsiMeetingWidget extends StatefulWidget {
  const JitsiMeetingWidget({
    super.key,
    this.jitsiControllerCallback,
    this.domain,
    this.roomName,
    this.configOverwrite,
    this.interfaceConfigOverwrite,
    this.jwt,
    this.invitees,
    this.devices,
    this.userInfo,
    this.release,
    this.lang,
    this.onApiReady,
    this.onReadyToClose,
    this.getIFrameRef,
  });

  final JitsiControllerCallback? jitsiControllerCallback;
  final String? domain;
  final String? roomName;
  final JSAny? configOverwrite;
  final JSAny? interfaceConfigOverwrite;
  final String? jwt;
  final JSAny? invitees;
  final JSAny? devices;
  final JSAny? userInfo;
  final String? release;
  final String? lang;
  final JitsiApiReadyCallback? onApiReady;
  final JitsiReadyToCloseCallback? onReadyToClose;
  final JitsiIFrameRefCallback? getIFrameRef;

  @override
  State<JitsiMeetingWidget> createState() => _JitsiMeetingWidgetState();
}

class _JitsiMeetingWidgetState extends State<JitsiMeetingWidget>
    implements JitsiControllerCallback {
  static const String _viewType = 'jitsi_meeting_widget';
  static bool _factoryRegistered = false;
  JitsiMeetExternalAPI? _api;

  @override
  void initState() {
    if (!_factoryRegistered) {
      ui.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
        final div = web.HTMLDivElement()
          ..id = 'jitsi_meeting_widget_$viewId'
          ..style.width = '100%'
          ..style.height = '100%';
        return div;
      });
      _factoryRegistered = true;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(
      viewType: _viewType,
      onPlatformViewCreated: (int viewId) async {
        print('viewId: $viewId');
        final parentNodeStr = 'jitsi_meeting_widget_$viewId';
        await Future.delayed(const Duration(seconds: 1));
        await ensureJitsiApiLoaded(widget.domain);
        _api = createJitsiMeeting(
          parentNodeStr,
          domain: widget.domain,
          options: JitsiMeetingOptions(
            roomName: widget.roomName,
            configOverwrite: widget.configOverwrite,
            interfaceConfigOverwrite: widget.interfaceConfigOverwrite,
            jwt: widget.jwt,
            invitees: widget.invitees,
            devices: widget.devices,
            userInfo: widget.userInfo,
            release: widget.release,
            lang: widget.lang,
          ),
        );
        widget.onApiReady?.call(_api!);
        widget.getIFrameRef?.call(_api?.getIFrame());
        _api?.addEventListener(
          'readyToClose',
          (JSAny? _) {
            print('readyToClose');
            readyToClose();
          }.toJS,
        );
      },
    );
  }

  @override
  void readyToClose() {
    print('JitsiMeetingWidget readyToClose');
    widget.jitsiControllerCallback?.readyToClose();
    widget.onReadyToClose?.call();
  }

  @override
  void dispose() {
    _api?.dispose();
    _api = null;
    super.dispose();
  }
}
