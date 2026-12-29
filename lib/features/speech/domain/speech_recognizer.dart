import 'dart:typed_data';

/// Partial/final text. A final transcript still requires user confirmation.
class Transcription {
  const Transcription({required this.text, required this.isFinal});

  final String text;
  final bool isFinal;
}

/// Platform-independent port. Input uses mono little-endian PCM16 at 16 kHz.
/// Closing input finalizes recognition; cancelling output releases resources.
abstract interface class SpeechRecognizer {
  Stream<Transcription> transcribe(
    Stream<Uint8List> pcmFrames, {
    required String languageCode,
  });
}
