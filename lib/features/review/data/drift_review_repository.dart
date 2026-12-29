import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/local_change.dart';
import '../domain/review_repository.dart';

class DriftReviewRepository implements ReviewRepository {
  DriftReviewRepository(this._db);

  final AppDatabase _db;

  @override
  Future<String> createCard(
    String profileId,
    String wordId, {
    String? senseId,
    required String promptType,
    required String direction,
    required ReviewSchedule initialSchedule,
  }) {
    if (initialSchedule.phase != ReviewPhase.newCard ||
        initialSchedule.repetitions != 0 ||
        promptType.trim().isEmpty ||
        direction.trim().isEmpty) {
      throw ArgumentError(
        'A new card requires a prompt, direction and an initial schedule',
      );
    }
    return _db.transaction(() async {
      final id = const Uuid().v4();
      final now = utcMillis(DateTime.now());
      await _db
          .into(_db.cards)
          .insert(
            CardsCompanion.insert(
              id: id,
              profileId: profileId,
              wordId: wordId,
              senseId: Value(senseId),
              promptType: promptType,
              direction: direction,
              createdAt: now,
              updatedAt: now,
            ),
          );
      if (!await _isAvailable(profileId, id)) {
        throw const ReviewWriteException(ReviewWriteFailure.unavailableCard);
      }
      await _db
          .into(_db.reviewState)
          .insert(
            _state(profileId, id, initialSchedule, version: 0, updatedAt: now),
          );
      await enqueueLocalChange(
        _db,
        profileId: profileId,
        entityType: 'card',
        entityId: id,
        operation: LocalOperation.upsert,
        timestamp: now,
        payload: {
          'id': id,
          'word_id': wordId,
          'sense_id': senseId,
          'prompt_type': promptType,
          'direction': direction,
          'initial_due_at': utcMillis(initialSchedule.dueAt),
          'initial_stability': initialSchedule.stability,
          'initial_difficulty': initialSchedule.difficulty,
          'initial_learning_step': initialSchedule.learningStep,
          'algorithm_version': initialSchedule.algorithmVersion,
          'parameters_version': initialSchedule.parametersVersion,
          'created_at': now,
          'updated_at': now,
          'revision': 1,
        },
      );
      return id;
    });
  }

  @override
  Future<CardSchedule?> readSchedule(String profileId, String cardId) {
    return _db.transaction(() async {
      if (!await _isAvailable(profileId, cardId)) return null;
      final row = await _stateRow(profileId, cardId);
      if (row == null) return null;
      final lastReview = row.lastReviewAt;
      return CardSchedule(
        version: row.stateVersion,
        lastReviewAt: lastReview == null ? null : utcFromMillis(lastReview),
        schedule: ReviewSchedule(
          dueAt: utcFromMillis(row.dueAt),
          stability: row.stability,
          difficulty: row.difficulty,
          repetitions: row.repetitions,
          lapses: row.lapses,
          phase: row.phase == 'new'
              ? ReviewPhase.newCard
              : ReviewPhase.values.byName(row.phase),
          algorithmVersion: row.algorithmVersion,
          parametersVersion: row.parametersVersion,
          learningStep: row.learningStep,
        ),
      );
    });
  }

  @override
  Future<void> recordReview(
    String profileId,
    String cardId,
    ReviewSubmission review,
  ) {
    final studyDay = DateTime.tryParse(review.studyDay);
    if (!Uuid.isValidUUID(fromString: review.eventId) ||
        studyDay == null ||
        studyDay.toIso8601String().split('T').first != review.studyDay ||
        review.timezone.trim().isEmpty ||
        review.nextSchedule.phase == ReviewPhase.newCard) {
      throw ArgumentError(
        'Invalid review event ID, study date, timezone or phase',
      );
    }
    return _db.transaction(() async {
      final now = utcMillis(DateTime.now());
      final reviewedAt = utcMillis(review.reviewedAt);
      final next = _state(
        profileId,
        cardId,
        review.nextSchedule,
        version: review.priorStateVersion + 1,
        updatedAt: now,
        lastReviewAt: reviewedAt,
      );
      final event = ReviewEventRow(
        id: review.eventId,
        profileId: profileId,
        cardId: cardId,
        rating: review.rating.index + 1,
        reviewedAt: reviewedAt,
        studyDay: review.studyDay,
        timezone: review.timezone,
        durationMs: review.durationMs,
        priorStateVersion: review.priorStateVersion,
        resultingDueAt: next.dueAt,
        resultingStability: next.stability,
        resultingDifficulty: next.difficulty,
        resultingRepetitions: next.repetitions,
        resultingLapses: next.lapses,
        resultingPhase: next.phase,
        resultingLearningStep: next.learningStep,
        algorithmVersion: next.algorithmVersion,
        parametersVersion: next.parametersVersion,
      );
      final previousEvent = await (_db.select(
        _db.reviewEvents,
      )..where((row) => row.id.equals(event.id))).getSingleOrNull();
      if (previousEvent != null) {
        if (previousEvent == event) return;
        throw const ReviewWriteException(ReviewWriteFailure.eventIdConflict);
      }
      if (!await _isAvailable(profileId, cardId)) {
        throw const ReviewWriteException(ReviewWriteFailure.unavailableCard);
      }
      final current = await _stateRow(profileId, cardId);
      final lastReview = current?.lastReviewAt;
      if (current == null ||
          current.stateVersion != review.priorStateVersion ||
          (lastReview != null && reviewedAt < lastReview)) {
        throw const ReviewWriteException(ReviewWriteFailure.staleState);
      }

      await _db.into(_db.reviewEvents).insert(event);
      await _db.update(_db.reviewState).replace(next);
      await enqueueLocalChange(
        _db,
        profileId: profileId,
        entityType: 'review_event',
        entityId: event.id,
        operation: LocalOperation.append,
        timestamp: now,
        payload: {
          'id': event.id,
          'card_id': event.cardId,
          'rating': event.rating,
          'reviewed_at': event.reviewedAt,
          'study_day': event.studyDay,
          'timezone': event.timezone,
          'duration_ms': event.durationMs,
          'prior_state_version': event.priorStateVersion,
          'resulting_due_at': event.resultingDueAt,
          'resulting_stability': event.resultingStability,
          'resulting_difficulty': event.resultingDifficulty,
          'resulting_repetitions': event.resultingRepetitions,
          'resulting_lapses': event.resultingLapses,
          'resulting_phase': event.resultingPhase,
          'resulting_learning_step': event.resultingLearningStep,
          'algorithm_version': event.algorithmVersion,
          'parameters_version': event.parametersVersion,
        },
      );
    });
  }

  Future<ReviewStateRow?> _stateRow(String profileId, String cardId) =>
      (_db.select(_db.reviewState)..where(
            (row) =>
                row.profileId.equals(profileId) & row.cardId.equals(cardId),
          ))
          .getSingleOrNull();

  Future<bool> _isAvailable(String profileId, String cardId) async {
    final cards = _db.cards;
    final words = _db.words;
    final senses = _db.wordSenses;
    final query =
        _db.selectOnly(cards).join([
            innerJoin(words, words.id.equalsExp(cards.wordId)),
            leftOuterJoin(senses, senses.id.equalsExp(cards.senseId)),
          ])
          ..addColumns([cards.id])
          ..where(
            cards.profileId.equals(profileId) &
                cards.id.equals(cardId) &
                cards.deletedAt.isNull() &
                cards.suspended.equals(false) &
                words.deletedAt.isNull() &
                senses.deletedAt.isNull(),
          );
    return (await query.getSingleOrNull()) != null;
  }
}

ReviewStateRow _state(
  String profileId,
  String cardId,
  ReviewSchedule schedule, {
  required int version,
  required int updatedAt,
  int? lastReviewAt,
}) {
  if (!schedule.stability.isFinite ||
      !schedule.difficulty.isFinite ||
      schedule.algorithmVersion.trim().isEmpty ||
      schedule.parametersVersion.trim().isEmpty) {
    throw ArgumentError(
      'Review schedule requires finite values and version identifiers',
    );
  }
  return ReviewStateRow(
    profileId: profileId,
    cardId: cardId,
    dueAt: utcMillis(schedule.dueAt),
    stability: schedule.stability,
    difficulty: schedule.difficulty,
    lastReviewAt: lastReviewAt,
    repetitions: schedule.repetitions,
    lapses: schedule.lapses,
    phase: schedule.phase == ReviewPhase.newCard ? 'new' : schedule.phase.name,
    learningStep: schedule.learningStep,
    algorithmVersion: schedule.algorithmVersion,
    parametersVersion: schedule.parametersVersion,
    stateVersion: version,
    updatedAt: updatedAt,
  );
}
