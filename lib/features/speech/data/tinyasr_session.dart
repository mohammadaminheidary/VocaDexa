import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';

import '../domain/speech_capture.dart';

/// The small subset of the pinned TinyASR v10 C ABI used for live transcription.
class TinyAsrSession {
  TinyAsrSession._(this._api, this._model, this._session);

  final _TinyAsrBindings _api;
  final Pointer<Void> _model;
  final Pointer<Void> _session;
  final _committed = StringBuffer();
  String _partial = '';

  static TinyAsrSession open({
    required String model,
    required String vad,
    required String language,
    required int apiVersion,
  }) {
    final DynamicLibrary library;
    try {
      library = DynamicLibrary.open('libtinyasr.so');
    } on ArgumentError {
      throw const SpeechException(SpeechFailure.unavailable);
    }
    final api = _TinyAsrBindings(library);
    if (api.version() != apiVersion) {
      throw const SpeechException(SpeechFailure.unavailable);
    }
    return using((arena) {
      final loaded = api.loadFile(
        model.toNativeUtf8(allocator: arena),
        vad.toNativeUtf8(allocator: arena),
        nullptr,
        0,
      );
      if (loaded == nullptr) {
        throw const SpeechException(SpeechFailure.modelInvalid);
      }
      try {
        final session = api.sessionNew(
          loaded,
          language.toNativeUtf8(allocator: arena),
          nullptr,
          0,
          0,
          nullptr,
          0,
        );
        if (session == nullptr) {
          throw const SpeechException(SpeechFailure.recognitionFailed);
        }
        return TinyAsrSession._(api, loaded, session);
      } catch (_) {
        api.free(loaded);
        rethrow;
      }
    });
  }

  String push(Uint8List pcm16) => using((arena) {
    if (pcm16.length.isOdd) {
      throw const SpeechException(SpeechFailure.recognitionFailed);
    }
    final count = pcm16.length ~/ 2;
    final input = ByteData.sublistView(pcm16);
    final samples = arena<Float>(count);
    final normalized = samples.asTypedList(count);
    for (var i = 0; i < count; i++) {
      normalized[i] = input.getInt16(i * 2, Endian.little) / 32768;
    }
    _apply(_api.push(_session, samples, count));
    return '$_committed$_partial';
  });

  String finish() {
    _apply(_api.finish(_session));
    return _committed.toString();
  }

  void close() {
    _api.sessionFree(_session);
    _api.free(_model);
  }

  void _apply(Pointer<Utf8> result) {
    if (result == nullptr) {
      throw const SpeechException(SpeechFailure.recognitionFailed);
    }
    for (final event in jsonDecode(result.toDartString()) as List) {
      switch (event['type']) {
        case 'commit':
          _appendWords(_committed, event['words'] as List);
          _partial = '';
        case 'replace':
          _committed.clear();
          _appendWords(_committed, event['words'] as List);
          _partial = '';
        case 'partial':
          final words = StringBuffer();
          _appendWords(
            words,
            event['open'] as List,
            followsWord: _committed.isNotEmpty,
          );
          _appendWords(
            words,
            event['tail'] as List,
            followsWord: _committed.isNotEmpty,
          );
          _partial = words.toString();
      }
    }
  }

  void _appendWords(
    StringBuffer result,
    List<dynamic> words, {
    bool followsWord = false,
  }) {
    for (final word in words) {
      if ((followsWord || result.isNotEmpty) && word['join'] != true)
        result.write(' ');
      result.write(word['text'] as String);
    }
  }
}

class _TinyAsrBindings {
  _TinyAsrBindings(this.library);

  final DynamicLibrary library;
  late final version = library
      .lookupFunction<Uint32 Function(), int Function()>('tinyasr_version');
  late final loadFile = library
      .lookupFunction<
        Pointer<Void> Function(
          Pointer<Utf8>,
          Pointer<Utf8>,
          Pointer<Utf8>,
          Size,
        ),
        Pointer<Void> Function(Pointer<Utf8>, Pointer<Utf8>, Pointer<Utf8>, int)
      >('tinyasr_load_file');
  late final free = library
      .lookupFunction<
        Void Function(Pointer<Void>),
        void Function(Pointer<Void>)
      >('tinyasr_free');
  late final sessionNew = library
      .lookupFunction<
        Pointer<Void> Function(
          Pointer<Void>,
          Pointer<Utf8>,
          Pointer<NativeFunction<Double Function()>>,
          Uint32,
          Int,
          Pointer<Utf8>,
          Size,
        ),
        Pointer<Void> Function(
          Pointer<Void>,
          Pointer<Utf8>,
          Pointer<NativeFunction<Double Function()>>,
          int,
          int,
          Pointer<Utf8>,
          int,
        )
      >('tinyasr_session_new');
  late final sessionFree = library
      .lookupFunction<
        Void Function(Pointer<Void>),
        void Function(Pointer<Void>)
      >('tinyasr_session_free');
  late final push = library
      .lookupFunction<
        Pointer<Utf8> Function(Pointer<Void>, Pointer<Float>, Size),
        Pointer<Utf8> Function(Pointer<Void>, Pointer<Float>, int)
      >('tinyasr_session_push');
  late final finish = library
      .lookupFunction<
        Pointer<Utf8> Function(Pointer<Void>),
        Pointer<Utf8> Function(Pointer<Void>)
      >('tinyasr_session_finish');
}
