import 'dart:typed_data';

/// The cumulative transcript for the current input stream. A newer partial
/// replaces the previous one. A final transcript still requires confirmation.
class Transcription {
  const Transcription({required this.text, required this.isFinal});

  final String text;
  final bool isFinal;
}

/// Platform-independent port. Input uses mono little-endian PCM16 at 16 kHz.
/// Closing input finalizes recognition; cancelling output releases resources.
abstract interface class SpeechRecognizer {
  Future<void> prepare({required String languageCode});

  Stream<Transcription> transcribe(
    Stream<Uint8List> pcmFrames, {
    required String languageCode,
  });
}
