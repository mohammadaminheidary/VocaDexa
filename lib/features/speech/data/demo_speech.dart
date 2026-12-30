import 'dart:async';
import 'dart:typed_data';

import '../domain/speech_capture.dart';
import '../domain/speech_recognizer.dart';

/// Exercises the streaming UI with neither hardware nor permission access.
class DemoSpeechCaptureSource implements SpeechCaptureSource {
  @override
  bool get isDemo => true;

  @override
  Future<SpeechCapture> start() async => _DemoCapture();
}

class _DemoCapture implements SpeechCapture {
  _DemoCapture() {
    _frames = StreamController<Uint8List>(
      onListen: () {
        _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
          _frames.add(Uint8List(3200));
        });
      },
      onCancel: () => _timer?.cancel(),
    );
  }

  late final StreamController<Uint8List> _frames;
  Timer? _timer;

  @override
  Stream<Uint8List> get frames => _frames.stream;

  @override
  Future<void> stop() async {
    _timer?.cancel();
    unawaited(_frames.close());
  }
}

class DemoSpeechRecognizer implements SpeechRecognizer {
  @override
  Future<void> prepare({required String languageCode}) async {}

  @override
  Stream<Transcription> transcribe(
    Stream<Uint8List> pcmFrames, {
    required String languageCode,
  }) async* {
    final persian = languageCode == 'fa';
    final sample = persian ? 'نسیم' : 'breeze';
    var count = 0;
    await for (final _ in pcmFrames) {
      count++;
      if (count == 4) {
        yield Transcription(text: persian ? 'نس' : 'br', isFinal: false);
      }
      if (count == 9) yield Transcription(text: sample, isFinal: false);
    }
    yield Transcription(text: count == 0 ? '' : sample, isFinal: true);
  }
}
