import 'package:flutter/services.dart';

import '../domain/speech_capture.dart';

class AndroidSpeechCaptureSource implements SpeechCaptureSource {
  static const _methods = MethodChannel('vocadexa/speech_capture');
  static const _events = EventChannel('vocadexa/speech_frames');

  @override
  bool get isDemo => false;

  @override
  Future<SpeechCapture> start() async {
    await _request('permission');
    return _AndroidCapture(_events.receiveBroadcastStream().cast<Uint8List>());
  }

  static Future<void> _request(String method) async {
    try {
      await _methods.invokeMethod<void>(method);
    } on MissingPluginException {
      throw const SpeechException(SpeechFailure.unavailable);
    } on PlatformException catch (error) {
      throw _failure(error);
    }
  }

  static SpeechException _failure(PlatformException error) =>
      SpeechException(switch (error.code) {
        'permission_denied' => SpeechFailure.permissionDenied,
        'interrupted' => SpeechFailure.interrupted,
        'insufficient_resources' => SpeechFailure.insufficientResources,
        _ => SpeechFailure.unavailable,
      });
}

class _AndroidCapture implements SpeechCapture {
  _AndroidCapture(Stream<Uint8List> input)
    : _input = input.handleError(
        (Object error) => throw AndroidSpeechCaptureSource._failure(
          error as PlatformException,
        ),
        test: (error) => error is PlatformException,
      );

  final Stream<Uint8List> _input;
  Future<void>? _stopped;

  @override
  Stream<Uint8List> get frames async* {
    if (_stopped == null) yield* _input;
  }

  @override
  Future<void> stop() =>
      _stopped ??= AndroidSpeechCaptureSource._request('stop');
}
