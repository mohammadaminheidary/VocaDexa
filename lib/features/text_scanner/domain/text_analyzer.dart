enum VocabularyMatch { registered, possibleVariant, notRegistered }

/// Offsets refer to UTF-16 indices in the original Dart string.
class ScannedToken {
  const ScannedToken({
    required this.start,
    required this.end,
    required this.surface,
    required this.normalized,
    required this.match,
  });

  final int start;
  final int end;
  final String surface;
  final String normalized;
  final VocabularyMatch match;
}

abstract interface class TextAnalyzer {
  Future<List<ScannedToken>> analyze(String text, {required String profileId});
}
