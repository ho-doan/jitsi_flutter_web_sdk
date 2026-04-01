import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:jitsu_sdk/jitsu_sdk.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> implements JitsiControllerCallback {
  String _platformVersion = 'Unknown';
  String _functionSnapshot = 'No function call yet';
  final _jitsuSdkPlugin = JitsuSdk();

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    // We also handle the message potentially returning null.
    try {
      platformVersion =
          await _jitsuSdkPlugin.getPlatformVersion() ??
          'Unknown platform version';
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _platformVersion = platformVersion;
    });
  }

  final jitsiController = JitsiController();

  void _bindDetailedJitsiEvents() {
    final trackedEvents = <String>[
      JitsiIFrameEvents.videoConferenceJoined,
      JitsiIFrameEvents.videoConferenceLeft,
      JitsiIFrameEvents.participantJoined,
      JitsiIFrameEvents.participantLeft,
      JitsiIFrameEvents.participantRoleChanged,
      JitsiIFrameEvents.audioMuteStatusChanged,
      JitsiIFrameEvents.videoMuteStatusChanged,
      JitsiIFrameEvents.audioAvailabilityChanged,
      JitsiIFrameEvents.videoAvailabilityChanged,
      JitsiIFrameEvents.chatUpdated,
      JitsiIFrameEvents.incomingMessage,
      JitsiIFrameEvents.raiseHandUpdated,
      JitsiIFrameEvents.recordingStatusChanged,
      JitsiIFrameEvents.errorOccurred,
      JitsiIFrameEvents.knockingParticipant,
      JitsiIFrameEvents.readyToClose,
    ];

    jitsiController.onMany(trackedEvents, (eventName, payload) {
      final normalizedPayload = jitsiController.stringifyPayload(payload);
      print('[$eventName] $normalizedPayload');
    });
  }

  Future<void> _readFunctionSnapshot() async {
    final results = await jitsiController.invokeFunctions({
      JitsiIFrameFunctions.getNumberOfParticipants: [],
      JitsiIFrameFunctions.isAudioMuted: [],
      JitsiIFrameFunctions.isVideoMuted: [],
      JitsiIFrameFunctions.getCurrentDevices: [],
    });
    final normalized = jitsiController.stringifyPayload(results);
    setState(() {
      _functionSnapshot = normalized;
    });
    print('[functions] $normalized');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plugin example app')),
        body: Column(
          children: [
            Center(child: Text('Running on: $_platformVersion\n')),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(
                  onPressed: jitsiController.toggleAudio,
                  child: const Text('Toggle Audio'),
                ),
                ElevatedButton(
                  onPressed: jitsiController.toggleVideo,
                  child: const Text('Toggle Video'),
                ),
                ElevatedButton(
                  onPressed: jitsiController.toggleChat,
                  child: const Text('Toggle Chat'),
                ),
                ElevatedButton(
                  onPressed: () {
                    jitsiController.executeMany({
                      JitsiIFrameCommands.displayName: ['Flutter SDK Demo'],
                      JitsiIFrameCommands.toggleRaiseHand: [],
                    });
                  },
                  child: const Text('Batch Commands'),
                ),
                ElevatedButton(
                  onPressed: _readFunctionSnapshot,
                  child: const Text('Read Functions'),
                ),
              ],
            ),
            Text('Functions: $_functionSnapshot'),
            Expanded(
              child: JitsiMeetingWidget(
                jitsiControllerCallback: this,
                domain: 'hcm-dkp-075.local:8443',
                roomName: 'TestingJitsiMeetingComponent',
                lang: 'vi',
                release: 'release-1234',
                jwt: '',
                configOverwrite: null,
                interfaceConfigOverwrite: null,
                devices: null,
                userInfo: null,
                invitees: null,
                onApiReady: (api) {
                  print('onApiReady');
                  jitsiController.attachApi(api);
                  _bindDetailedJitsiEvents();

                  // You can subscribe to every supported iframe event.
                  // jitsiController.onMany(JitsiIFrameEvents.all, (eventName, payload) {
                  //   final normalizedPayload = jitsiController.stringifyPayload(payload);
                  //   print('[ALL][$eventName] $normalizedPayload');
                  // });
                },
                onReadyToClose: () {
                  print('onReadyToClose callback');
                },
                getIFrameRef: (iframe) {
                  print('getIFrameRef: ${iframe?.src ?? 'null'}');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void readyToClose() {
    print('App readyToClose');
  }
}
