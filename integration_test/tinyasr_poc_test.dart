import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:vocadexa/features/speech/data/android_speech_capture.dart';
import 'package:vocadexa/features/speech/data/tinyasr_recognizer.dart';
import 'package:vocadexa/features/speech/domain/speech_recognizer.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final enabled =
      Platform.isAndroid && const bool.fromEnvironment('VOCADEXA_TINYASR_POC');

  for (final (language, words) in [
    ('en', ['breeze', 'trees']),
    ('fa', ['سلام', 'فارسی']),
  ]) {
    testWidgets('Android microphone streams and finalizes TinyASR $language', (
      tester,
    ) async {
      await tester.pumpWidget(const SizedBox.expand());
      await tester.pump();
      final recognizer = TinyAsrRecognizer();
      await recognizer.prepare(languageCode: language);
      final capture = await AndroidSpeechCaptureSource().start();
      final started = Completer<void>();
      final matchingPartial = Completer<void>();
      final result = Completer<Transcription>();
      final elapsed = Stopwatch();
      var partials = 0;
      var firstPartialMs = -1;
      var pcmPeak = 0;
      var pcmFrames = 0;
      final frames = capture.frames.map((frame) {
        pcmFrames++;
        final samples = ByteData.sublistView(frame);
        for (var i = 0; i + 1 < samples.lengthInBytes; i += 8) {
          final value = samples.getInt16(i, Endian.little).abs();
          if (value > pcmPeak) pcmPeak = value;
        }
        if (!started.isCompleted) started.complete();
        return frame;
      });
      bool matches(String text) =>
          words.every(text.toLowerCase().replaceAll('ي', 'ی').contains);

      final subscription = recognizer
          .transcribe(frames, languageCode: language)
          .listen(
            (transcript) {
              if (transcript.isFinal) {
                result.complete(transcript);
              } else if (transcript.text.trim().isNotEmpty) {
                partials++;
                if (firstPartialMs < 0)
                  firstPartialMs = elapsed.elapsedMilliseconds;
                if (matches(transcript.text) && !matchingPartial.isCompleted)
                  matchingPartial.complete();
              }
            },
            onError: (Object error, StackTrace stack) {
              if (!started.isCompleted) started.completeError(error, stack);
              if (!matchingPartial.isCompleted)
                matchingPartial.completeError(error, stack);
              if (!result.isCompleted) result.completeError(error, stack);
            },
            onDone: () {
              if (!result.isCompleted)
                result.completeError(StateError('No final event'));
            },
          );
      // Keep errors observed even when a failure occurs before a later await.
      matchingPartial.future.ignore();
      result.future.ignore();
      try {
        await started.future.timeout(const Duration(seconds: 20));
        elapsed.start();
        debugPrint('TINYASR_AUDIO_READY $language');
        var matchedBeforeStop = true;
        try {
          await matchingPartial.future.timeout(const Duration(seconds: 14));
          await Future<void>.delayed(const Duration(seconds: 3));
        } on TimeoutException {
          matchedBeforeStop = false;
        }
        final stopped = Stopwatch()..start();
        await capture.stop();
        final finalTranscript = await result.future.timeout(
          const Duration(seconds: 10),
        );
        final matchedFinal = matches(finalTranscript.text);
        if (!matchedBeforeStop || !matchedFinal) {
          fail(
            '$language fixture did not match. '
            'Live=$matchedBeforeStop, final=$matchedFinal, updates=$partials, '
            'PCM frames=$pcmFrames, peak=$pcmPeak.',
          );
        }
        expect(partials, greaterThan(0));
        debugPrint(
          'TINYASR_AUDIO_PASSED $language partials=$partials '
          'firstPartialMs=$firstPartialMs finishMs=${stopped.elapsedMilliseconds}',
        );
      } finally {
        await capture.stop();
        await subscription.cancel();
      }
    }, skip: !enabled);
  }
}
