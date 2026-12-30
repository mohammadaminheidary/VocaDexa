import 'package:flutter/services.dart';

import 'pronunciation_service.dart';

class PlatformPronunciationService implements PronunciationService {
  static const _channel = MethodChannel('vocadexa/pronunciation');

  @override
  Future<void> prepare() async {
    try {
      await _channel.invokeMethod<void>('prepare');
    } on MissingPluginException {
      throw const PronunciationUnavailable();
    } on PlatformException catch (error) {
      if (error.code == 'voice_unavailable') {
        throw const PronunciationUnavailable();
      }
      rethrow;
    }
  }

  @override
  Future<void> speak(String text) => _channel.invokeMethod<void>('speak', text);

  @override
  Future<void> stop() async {
    try {
      await _channel.invokeMethod<void>('stop');
    } on MissingPluginException {
      return;
    }
  }
}
