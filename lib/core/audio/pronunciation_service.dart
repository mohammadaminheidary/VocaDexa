abstract interface class PronunciationService {
  Future<void> prepare();
  Future<void> speak(String text);
  Future<void> stop();
}

class PronunciationUnavailable implements Exception {
  const PronunciationUnavailable();
}
