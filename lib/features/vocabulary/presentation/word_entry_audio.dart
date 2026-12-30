import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers/word_entry_providers.dart';
import '../../../core/audio/pronunciation_service.dart';
import '../../speech/domain/speech_capture.dart';
import '../../speech/domain/speech_recognizer.dart';
import 'add_word_view_model.dart';

enum WordAudioPhase { idle, starting, listening, finishing, preparing, playing }

enum PronunciationProblem { voiceUnavailable, playbackFailed }

class WordAudioState {
  const WordAudioState(
    this.phase, {
    this.field,
    this.speechError,
    this.pronunciationError,
  });

  final WordAudioPhase phase;
  final EntryField? field;
  final SpeechFailure? speechError;
  final PronunciationProblem? pronunciationError;

  bool get busy => phase != WordAudioPhase.idle;
}

final wordEntryAudioProvider =
    NotifierProvider.autoDispose<WordEntryAudio, WordAudioState>(
      WordEntryAudio.new,
    );

class _Dictation {
  _Dictation(this.field, this.baseText, this.open);

  final EntryField field;
  final String baseText;
  final Future<SpeechCapture> open;
  StreamSubscription<Transcription>? transcript;
  Timer? timeout;
  bool ending = false;
  bool finalized = false;
}

class WordEntryAudio extends Notifier<WordAudioState> {
  _Dictation? _session;
  int _playback = 0;

  @override
  WordAudioState build() {
    final pronunciation = ref.read(pronunciationProvider);
    ref.onDispose(() {
      final session = _session;
      if (session != null && !session.ending) {
        session.ending = true;
        unawaited(_release(session));
      }
      if (_playback.isOdd) unawaited(_stopVoice(pronunciation));
    });
    return const WordAudioState(WordAudioPhase.idle);
  }

  Future<void> start(EntryField field, String language) async {
    if (state.busy) return;
    final form = ref.read(addWordViewModelProvider);
    final recognizer = ref.read(speechRecognizerProvider);
    final source = ref.read(speechCaptureProvider);
    late final _Dictation session;
    session = _Dictation(field, form.text(field), () async {
      await recognizer.prepare(languageCode: language);
      if (session.ending) {
        throw const SpeechException(SpeechFailure.interrupted);
      }
      return source.start();
    }());
    _session = session;
    state = WordAudioState(WordAudioPhase.starting, field: field);
    try {
      final capture = await session.open;
      if (!ref.mounted || session.ending) return;
      final frames = capture.frames.map((frame) {
        if (ref.mounted &&
            !session.ending &&
            state.phase == WordAudioPhase.starting) {
          state = WordAudioState(WordAudioPhase.listening, field: field);
        }
        return frame;
      });
      session.transcript = recognizer
          .transcribe(frames, languageCode: language)
          .listen(
            (result) {
              if (session.ending || session.finalized || !ref.mounted) return;
              session.finalized = result.isFinal;
              final text = result.text.trim();
              final prefix = session.baseText;
              final gap =
                  prefix.isEmpty || prefix.trimRight() != prefix || text.isEmpty
                  ? ''
                  : ' ';
              ref
                  .read(addWordViewModelProvider.notifier)
                  .updateText(field, '$prefix$gap$text');
            },
            onError: (Object error) {
              session.transcript = null;
              unawaited(_finish(session, failure: _speechFailure(error)));
            },
            onDone: () {
              session.transcript = null;
              unawaited(
                _finish(
                  session,
                  failure: session.finalized ? null : SpeechFailure.interrupted,
                ),
              );
            },
            cancelOnError: true,
          );
    } catch (error) {
      await _finish(session, failure: _speechFailure(error));
    }
  }

  Future<void> stopDictation() async {
    final session = _session;
    if (session == null || state.phase != WordAudioPhase.listening) return;
    state = WordAudioState(WordAudioPhase.finishing, field: session.field);
    session.timeout = Timer(const Duration(seconds: 5), () {
      unawaited(_finish(session, failure: SpeechFailure.interrupted));
    });
    try {
      await (await session.open).stop();
    } catch (error) {
      await _finish(session, failure: _speechFailure(error));
    }
  }

  Future<void> cancelDictation({bool keepText = false}) async {
    final session = _session;
    if (session != null) await _finish(session, restore: !keepText);
  }

  Future<void> _finish(
    _Dictation session, {
    SpeechFailure? failure,
    bool restore = false,
  }) async {
    if (!ref.mounted || session.ending) return;
    session.ending = true;
    session.timeout?.cancel();
    if (restore || failure != null) {
      ref
          .read(addWordViewModelProvider.notifier)
          .updateText(session.field, session.baseText);
    }
    state = WordAudioState(WordAudioPhase.finishing, field: session.field);
    await _release(session);
    if (!ref.mounted) return;
    _session = null;
    state = WordAudioState(
      WordAudioPhase.idle,
      field: session.field,
      speechError: failure,
    );
  }

  Future<void> _release(_Dictation session) async {
    session.timeout?.cancel();
    try {
      final capture = await session.open;
      await capture.stop();
    } catch (_) {
      // The start or recognition path reports the actual failure.
    } finally {
      try {
        await session.transcript?.cancel();
      } catch (_) {
        // Cancellation is best effort after closing capture.
      }
    }
  }

  SpeechFailure _speechFailure(Object error) => error is SpeechException
      ? error.failure
      : SpeechFailure.recognitionFailed;

  Future<void> play(String text) async {
    if (state.busy || text.trim().isEmpty) return;
    final pronunciation = ref.read(pronunciationProvider);
    final operation = ++_playback;
    state = const WordAudioState(WordAudioPhase.preparing);
    PronunciationProblem? error;
    try {
      await pronunciation.prepare().timeout(const Duration(seconds: 8));
      if (!ref.mounted || operation != _playback) return;
      state = const WordAudioState(WordAudioPhase.playing);
      await pronunciation
          .speak(text.trim())
          .timeout(const Duration(seconds: 30));
    } on PronunciationUnavailable {
      error = PronunciationProblem.voiceUnavailable;
    } catch (_) {
      error = PronunciationProblem.playbackFailed;
      if (ref.mounted && operation == _playback)
        await _stopVoice(pronunciation);
    } finally {
      if (ref.mounted && operation == _playback) {
        _playback++;
        state = WordAudioState(WordAudioPhase.idle, pronunciationError: error);
      }
    }
  }

  Future<void> stopPlayback() async {
    if (_playback.isEven || state.phase == WordAudioPhase.finishing) return;
    _playback++;
    state = const WordAudioState(WordAudioPhase.finishing);
    await _stopVoice(ref.read(pronunciationProvider));
    if (ref.mounted) state = const WordAudioState(WordAudioPhase.idle);
  }

  Future<void> _stopVoice(PronunciationService pronunciation) async {
    try {
      await pronunciation.stop().timeout(const Duration(seconds: 2));
    } catch (_) {
      // The service may already have stopped on interruption.
    }
  }
}
