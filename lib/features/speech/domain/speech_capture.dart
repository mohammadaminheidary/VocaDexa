import 'dart:typed_data';

enum SpeechFailure {
  permissionDenied,
  unavailable,
  modelMissing,
  modelInvalid,
  interrupted,
  insufficientResources,
  recognitionFailed,
}

class SpeechException implements Exception {
  const SpeechException(this.failure);

  final SpeechFailure failure;
}

abstract interface class SpeechCapture {
  /// Closing the source finalizes the recognizer's input.
  Stream<Uint8List> get frames;

  /// Stops capture and closes input. Safe to call again during cleanup.
  Future<void> stop();
}

abstract interface class SpeechCaptureSource {
  bool get isDemo;

  /// A native source requests permission here, when the user starts dictation.
  Future<SpeechCapture> start();
}
