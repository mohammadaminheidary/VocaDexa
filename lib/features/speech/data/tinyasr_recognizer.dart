import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../domain/speech_capture.dart';
import '../domain/speech_recognizer.dart';
import 'tinyasr_session.dart';

class TinyAsrRecognizer implements SpeechRecognizer {
  static const _timeout = Duration(seconds: 15);

  late final _pins = rootBundle
      .loadString('assets/tinyasr/android-poc.json')
      .then((json) => jsonDecode(json) as Map<String, dynamic>);

  Future<_ModelFiles> _files(String languageCode) async {
    final pins = await _pins;
    if (!(pins['languages'] as List).contains(languageCode)) {
      throw const SpeechException(SpeechFailure.unavailable);
    }
    final support = await getApplicationSupportDirectory();
    final directory = path.join(
      support.path,
      'tinyasr',
      pins['modelRevision'] as String,
    );
    return _ModelFiles(
      apiVersion: pins['apiVersion'] as int,
      language: languageCode,
      files: {
        for (final file in pins['files'] as List)
          path.join(directory, file['name'] as String):
              file['sha256'] as String,
      },
    );
  }

  @override
  Future<void> prepare({required String languageCode}) async {
    final files = await _files(languageCode);
    await files.checkPresent();
  }

  @override
  Stream<Transcription> transcribe(
    Stream<Uint8List> pcmFrames, {
    required String languageCode,
  }) async* {
    final files = await _files(languageCode);
    final port = ReceivePort();
    final replies = StreamIterator<Object?>(port);
    SendPort? commands;
    try {
      await Isolate.spawn(
        _recognize,
        (files: files, reply: port.sendPort),
        onError: port.sendPort,
        onExit: port.sendPort,
        debugName: 'TinyASR',
      );
      commands = await _reply<SendPort>(replies);
      await _reply<bool>(replies);

      var previous = '';
      await for (final frame in pcmFrames) {
        if (frame.isEmpty) continue;
        commands.send(TransferableTypedData.fromList([frame]));
        final text = await _reply<String>(replies);
        if (text != previous) {
          previous = text;
          yield Transcription(text: text, isFinal: false);
        }
      }
      commands.send(_Command.finish);
      yield Transcription(text: await _reply<String>(replies), isFinal: true);
    } finally {
      commands?.send(_Command.close);
      await replies.cancel();
      port.close();
    }
  }

  static Future<T> _reply<T>(StreamIterator<Object?> replies) async {
    if (await replies.moveNext().timeout(
      _timeout,
      onTimeout: () =>
          throw const SpeechException(SpeechFailure.insufficientResources),
    )) {
      final response = replies.current;
      if (response is T) return response;
      if (response is SpeechFailure) throw SpeechException(response);
    }
    throw const SpeechException(SpeechFailure.recognitionFailed);
  }

  static Future<void> _recognize(
    ({_ModelFiles files, SendPort reply}) input,
  ) async {
    final commands = ReceivePort();
    input.reply.send(commands.sendPort);
    TinyAsrSession? session;
    try {
      final files = input.files;
      await files.verify();
      session = TinyAsrSession.open(
        model: files.files.keys.firstWhere((name) => name.endsWith('.tzf')),
        vad: files.files.keys.firstWhere((name) => name.endsWith('.onnx')),
        language: files.language,
        apiVersion: files.apiVersion,
      );
      input.reply.send(true);
      await for (final command in commands) {
        if (command == _Command.close) break;
        if (command == _Command.finish) {
          input.reply.send(session.finish());
          break;
        }
        final bytes = (command as TransferableTypedData)
            .materialize()
            .asUint8List();
        input.reply.send(session.push(bytes));
      }
    } on SpeechException catch (error) {
      input.reply.send(error.failure);
    } catch (_) {
      input.reply.send(SpeechFailure.recognitionFailed);
    } finally {
      session?.close();
      commands.close();
    }
  }
}

enum _Command { finish, close }

class _ModelFiles {
  const _ModelFiles({
    required this.files,
    required this.apiVersion,
    required this.language,
  });

  final Map<String, String> files;
  final int apiVersion;
  final String language;

  Future<void> checkPresent() async {
    for (final name in files.keys) {
      if (!await File(name).exists()) {
        throw const SpeechException(SpeechFailure.modelMissing);
      }
    }
  }

  Future<void> verify() async {
    await checkPresent();
    for (final file in files.entries) {
      final digest = await sha256.bind(File(file.key).openRead()).single;
      if (digest.toString() != file.value) {
        throw const SpeechException(SpeechFailure.modelInvalid);
      }
    }
  }
}
