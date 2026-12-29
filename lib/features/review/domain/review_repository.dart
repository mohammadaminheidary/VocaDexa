enum ReviewRating { again, hard, good, easy }

enum ReviewPhase { newCard, learning, review, relearning }

/// The output of a scheduling engine. The repository persists it as supplied.
class ReviewSchedule {
  const ReviewSchedule({
    required this.dueAt,
    required this.stability,
    required this.difficulty,
    required this.repetitions,
    required this.lapses,
    required this.phase,
    required this.algorithmVersion,
    required this.parametersVersion,
    this.learningStep,
  });

  final DateTime dueAt;
  final double stability;
  final double difficulty;
  final int repetitions;
  final int lapses;
  final ReviewPhase phase;
  final String algorithmVersion;
  final String parametersVersion;
  final int? learningStep;
}

class CardSchedule {
  const CardSchedule({
    required this.version,
    required this.schedule,
    this.lastReviewAt,
  });

  final int version;
  final ReviewSchedule schedule;
  final DateTime? lastReviewAt;
}

class ReviewSubmission {
  const ReviewSubmission({
    required this.eventId,
    required this.rating,
    required this.reviewedAt,
    required this.studyDay,
    required this.timezone,
    required this.priorStateVersion,
    required this.nextSchedule,
    this.durationMs,
  });

  /// Generate the UUID once and reuse it if the write is retried.
  final String eventId;
  final ReviewRating rating;
  final DateTime reviewedAt;
  final String studyDay;
  final String timezone;
  final int priorStateVersion;
  final ReviewSchedule nextSchedule;
  final int? durationMs;
}

enum ReviewWriteFailure { unavailableCard, staleState, eventIdConflict }

class ReviewWriteException implements Exception {
  const ReviewWriteException(this.failure);

  final ReviewWriteFailure failure;
}

abstract interface class ReviewRepository {
  Future<String> createCard(
    String profileId,
    String wordId, {
    String? senseId,
    required String promptType,
    required String direction,
    required ReviewSchedule initialSchedule,
  });

  Future<CardSchedule?> readSchedule(String profileId, String cardId);

  Future<void> recordReview(
    String profileId,
    String cardId,
    ReviewSubmission review,
  );
}
