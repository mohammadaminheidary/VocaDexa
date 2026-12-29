class WordSuggestion {
  const WordSuggestion({
    required this.candidateId,
    required this.word,
    required this.score,
    required this.reasonCode,
  });

  final String candidateId;
  final String word;
  final double score;
  final String reasonCode;
}

enum SuggestionDecision { accepted, ignored, alreadyKnown }

abstract interface class RecommendationEngine {
  Future<List<WordSuggestion>> recommend({
    required String profileId,
    required int limit,
  });

  Future<void> recordFeedback({
    required String profileId,
    required String candidateId,
    required SuggestionDecision decision,
  });
}
