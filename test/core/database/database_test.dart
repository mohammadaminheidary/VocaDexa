import 'dart:convert';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';
import 'package:vocadexa/core/database/app_database.dart';
import 'package:vocadexa/features/profile/data/drift_profile_repository.dart';
import 'package:vocadexa/features/review/data/drift_review_repository.dart';
import 'package:vocadexa/features/review/domain/review_repository.dart';
import 'package:vocadexa/features/sync/data/drift_local_sync_store.dart';
import 'package:vocadexa/features/vocabulary/data/drift_vocabulary_repository.dart';
import 'package:vocadexa/features/vocabulary/domain/vocabulary_repository.dart';

const _englishWord = WordDraft(
  language: 'en',
  headword: 'Read',
  partOfSpeech: 'verb',
);

Future<String> _createProfile(AppDatabase db) async =>
    (await DriftProfileRepository(db).create(
      locale: 'fa',
      sourceLanguage: 'fa',
      targetLanguage: 'en',
      timezone: 'Asia/Tehran',
    )).id;

final _now = DateTime.utc(2026, 12, 29, 10);

ReviewSchedule _schedule({required bool initial}) => ReviewSchedule(
  dueAt: initial ? _now : _now.add(const Duration(days: 1)),
  stability: initial ? 0 : 1.5,
  difficulty: initial ? 0 : 5.5,
  repetitions: initial ? 0 : 1,
  lapses: 0,
  phase: initial ? ReviewPhase.newCard : ReviewPhase.review,
  algorithmVersion: 'fixture-engine',
  parametersVersion: 'fixture-parameters',
);

void main() {
  late AppDatabase db;
  late DriftVocabularyRepository words;
  late DriftLocalSyncStore sync;
  late String profileId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.initialize();
    words = DriftVocabularyRepository(db);
    sync = DriftLocalSyncStore(db);
    profileId = await _createProfile(db);
  });

  test('creates all v1 tables and enables foreign keys', () async {
    expect(
      (await db.customSelect('PRAGMA user_version').getSingle()).read<int>(
        'user_version',
      ),
      1,
    );
    expect(
      (await db.customSelect('PRAGMA foreign_keys').getSingle()).read<int>(
        'foreign_keys',
      ),
      1,
    );
    expect(await db.customSelect('PRAGMA foreign_key_check').get(), isEmpty);
    expect(
      db.allTables.map((table) => table.actualTableName),
      unorderedEquals([
        'profiles',
        'preferences',
        'words',
        'word_senses',
        'examples',
        'word_relations',
        'media',
        'word_media',
        'collections',
        'collection_words',
        'cards',
        'review_state',
        'review_events',
        'practice_sessions',
        'practice_attempts',
        'learning_events',
        'learner_features',
        'lexicon_entries',
        'recommendation_events',
        'reading_documents',
        'scan_sessions',
        'sync_outbox',
        'sync_cursor',
      ]),
    );
  });

  test(
    'stores Persian and English, updates revisions and queues a word tombstone',
    () async {
      final word = await words.addWord(profileId, _englishWord);
      final sense = await words.addSense(
        profileId,
        word.id,
        key: 'reading',
        meaningFa: 'خواندن',
        meaningEn: 'Interpret text',
      );
      final alternate = await words.addSense(
        profileId,
        word.id,
        key: 'reading-aloud',
        meaningEn: 'Say text aloud',
      );
      expect(
        (await words.watchSenses(profileId, word.id).first).map(
          (row) => row.id,
        ),
        unorderedEquals([sense.id, alternate.id]),
      );
      expect(sense.meaningFa, 'خواندن');

      final updated = await words.updateWord(
        profileId,
        word.id,
        const WordDraft(
          language: 'en',
          headword: 'Read',
          partOfSpeech: 'verb',
          favorite: true,
        ),
        expectedRevision: 1,
      );
      expect(updated.id, word.id);
      expect(updated.revision, 2);
      expect(updated.updatedAt.isUtc, isTrue);
      expect(
        (await words.watchWords(profileId).first).single.content.favorite,
        isTrue,
      );
      await expectLater(
        words.deleteWord(profileId, word.id, expectedRevision: 1),
        throwsA(
          isA<VocabularyWriteException>().having(
            (e) => e.failure,
            'failure',
            VocabularyWriteFailure.staleRevision,
          ),
        ),
      );

      await words.deleteWord(profileId, word.id, expectedRevision: 2);
      await words.deleteWord(profileId, word.id, expectedRevision: 2);
      expect(await words.watchWords(profileId).first, isEmpty);
      expect(await words.watchSenses(profileId, word.id).first, isEmpty);
      expect((await db.select(db.wordSenses).get()).length, 2);

      final entries = await sync.readOutbox(profileId, limit: 10);
      expect(entries.map((entry) => entry.entityType), [
        'profile',
        'word',
        'word_sense',
        'word_sense',
        'word',
        'word',
      ]);
      final tombstone = entries.last;
      expect(tombstone.operation, 'delete');
      expect(tombstone.baseRevision, 2);
      expect(jsonDecode(tombstone.payloadJson), containsPair('revision', 3));
      expect(await sync.readCursor(profileId), isNull);
      expect((await words.addWord(profileId, _englishWord)).id, isNot(word.id));
    },
  );

  test('normalizes spelling by language and enforces unique active identities and sense keys', () async {
    final word = await words.addWord(profileId, _englishWord);
    const duplicate = WordDraft(
      language: 'EN',
      headword: '  ＲＥＡＤ  ',
      partOfSpeech: 'VERB',
    );
    await expectLater(
      words.addWord(profileId, duplicate),
      throwsA(
        isA<VocabularyWriteException>().having(
          (e) => e.failure,
          'failure',
          VocabularyWriteFailure.duplicateWord,
        ),
      ),
    );
    final row = (await db.select(db.words).get()).single;
    await expectLater(
      db.into(db.words).insert(row.copyWith(id: const Uuid().v4())),
      throwsException,
    );

    await words.addWord(
      profileId,
      const WordDraft(language: 'en', headword: 'read', partOfSpeech: 'noun'),
    );
    expect(
      await words.findMatches(profileId, language: 'en', headword: 'READ'),
      hasLength(2),
    );
    await words.addSense(
      profileId,
      word.id,
      key: ' Meaning  1 ',
      meaningEn: 'First meaning',
    );
    await expectLater(
      words.addSense(profileId, word.id, key: 'meaning 1', meaningFa: 'معنی'),
      throwsA(
        isA<VocabularyWriteException>().having(
          (e) => e.failure,
          'failure',
          VocabularyWriteFailure.duplicateSense,
        ),
      ),
    );

    final persian = await words.addWord(
      profileId,
      const WordDraft(language: 'fa', headword: 'يك', partOfSpeech: 'noun'),
    );
    expect(
      (await words.findMatches(
        profileId,
        language: 'fa',
        headword: 'یک',
      )).single.id,
      persian.id,
    );
    final anotherProfile = await _createProfile(db);
    expect(
      await words.findMatches(anotherProfile, language: 'en', headword: 'read'),
      isEmpty,
    );
    await words.addWord(anotherProfile, _englishWord);
  });

  test('checks ownership, collection hierarchy, media keys and physical profile purge', () async {
    final word = await words.addWord(profileId, _englishWord);
    final otherProfile = await _createProfile(db);
    final otherWord = await words.addWord(otherProfile, _englishWord);
    final root = const Uuid().v4();
    final child = const Uuid().v4();
    final now = utcMillis(_now);
    await db
        .into(db.collections)
        .insert(
          CollectionsCompanion.insert(
            id: root,
            profileId: profileId,
            name: 'Root',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db
        .into(db.collections)
        .insert(
          CollectionsCompanion.insert(
            id: child,
            profileId: profileId,
            parentId: Value(root),
            name: 'Child',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await expectLater(
      (db.update(db.collections)..where((row) => row.id.equals(root))).write(
        CollectionsCompanion(parentId: Value(child)),
      ),
      throwsException,
    );
    final membership = CollectionWordsCompanion.insert(
      profileId: profileId,
      collectionId: child,
      wordId: word.id,
      addedAt: now,
      updatedAt: now,
    );
    await db.into(db.collectionWords).insert(membership);
    await expectLater(
      db.into(db.collectionWords).insert(membership),
      throwsException,
    );
    await expectLater(
      db
          .into(db.collectionWords)
          .insert(membership.copyWith(wordId: Value(otherWord.id))),
      throwsException,
    );
    await expectLater(
      db
          .into(db.media)
          .insert(
            MediaCompanion.insert(
              id: const Uuid().v4(),
              profileId: profileId,
              type: 'image',
              privateFileKey: '../image.png',
              mimeType: 'image/png',
              sizeBytes: 10,
              createdAt: now,
              updatedAt: now,
            ),
          ),
      throwsException,
    );

    final mediaId = const Uuid().v4();
    await db
        .into(db.media)
        .insert(
          MediaCompanion.insert(
            id: mediaId,
            profileId: profileId,
            type: 'image',
            privateFileKey: '$mediaId.png',
            mimeType: 'image/png',
            sizeBytes: 10,
            createdAt: now,
            updatedAt: now,
          ),
        );
    final attachment = WordMediaCompanion.insert(
      profileId: profileId,
      wordId: word.id,
      mediaId: mediaId,
      role: 'image',
      createdAt: now,
      updatedAt: now,
    );
    await db.into(db.wordMedia).insert(attachment);
    await expectLater(
      db
          .into(db.wordMedia)
          .insert(attachment.copyWith(role: const Value('audio'))),
      throwsException,
    );

    await (db.delete(
      db.profiles,
    )..where((row) => row.id.equals(profileId))).go();
    expect(await db.select(db.collections).get(), isEmpty);
    expect(await db.select(db.collectionWords).get(), isEmpty);
    expect(await sync.readOutbox(profileId, limit: 20), isEmpty);
    expect((await db.select(db.words).get()).single.id, otherWord.id);
    expect(await db.customSelect('PRAGMA foreign_key_check').get(), isEmpty);
  });

  test(
    'links recommendation decisions to the shown candidate and profile',
    () async {
      final otherProfile = await _createProfile(db);
      final impressionId = const Uuid().v4();
      final candidateId = const Uuid().v4();
      final now = utcMillis(_now);
      final impression = RecommendationEventsCompanion.insert(
        id: impressionId,
        profileId: profileId,
        candidateId: candidateId,
        kind: 'shown',
        eventAt: now,
        engineVersion: 'fixture-ranker',
      );
      await db.into(db.recommendationEvents).insert(impression);
      final decision = RecommendationEventsCompanion.insert(
        id: const Uuid().v4(),
        profileId: profileId,
        candidateId: candidateId,
        impressionId: Value(impressionId),
        kind: 'accepted',
        eventAt: now + 1,
        engineVersion: 'fixture-ranker',
      );
      await expectLater(
        db
            .into(db.recommendationEvents)
            .insert(decision.copyWith(profileId: Value(otherProfile))),
        throwsException,
      );
      await expectLater(
        db
            .into(db.recommendationEvents)
            .insert(decision.copyWith(candidateId: Value(const Uuid().v4()))),
        throwsException,
      );
      await db.into(db.recommendationEvents).insert(decision);
      await expectLater(
        db
            .into(db.recommendationEvents)
            .insert(
              decision.copyWith(
                id: Value(const Uuid().v4()),
                kind: const Value('rejected'),
              ),
            ),
        throwsException,
      );
      await expectLater(
        db
            .into(db.recommendationEvents)
            .insert(
              decision.copyWith(
                id: Value(const Uuid().v4()),
                kind: const Value('rejected'),
              ),
              mode: InsertMode.insertOrReplace,
            ),
        throwsException,
      );
      expect(await db.select(db.recommendationEvents).get(), hasLength(2));
    },
  );

  test('rolls back a word when enqueue fails', () async {
    await db.customStatement("""
      CREATE TRIGGER fail_word_enqueue BEFORE INSERT ON sync_outbox
      WHEN NEW.entity_type = 'word'
      BEGIN SELECT RAISE(ABORT, 'fixture failure'); END
    """);
    await expectLater(words.addWord(profileId, _englishWord), throwsException);
    expect(await db.select(db.words).get(), isEmpty);
    expect(
      (await sync.readOutbox(profileId, limit: 10)).single.entityType,
      'profile',
    );
  });

  test(
    'records review and state once, then hides scheduling for tombstoned words',
    () async {
      final word = await words.addWord(profileId, _englishWord);
      final otherWord = await words.addWord(
        profileId,
        const WordDraft(
          language: 'en',
          headword: 'Write',
          partOfSpeech: 'verb',
        ),
      );
      final sense = await words.addSense(
        profileId,
        otherWord.id,
        key: 'writing',
        meaningEn: 'Compose text',
      );
      final reviews = DriftReviewRepository(db);
      await expectLater(
        reviews.createCard(
          profileId,
          word.id,
          senseId: sense.id,
          promptType: 'recall',
          direction: 'en-fa',
          initialSchedule: _schedule(initial: true),
        ),
        throwsException,
      );
      final card = await reviews.createCard(
        profileId,
        word.id,
        promptType: 'recall',
        direction: 'en-fa',
        initialSchedule: _schedule(initial: true),
      );
      final eventId = const Uuid().v4();
      final submission = ReviewSubmission(
        eventId: eventId,
        rating: ReviewRating.good,
        reviewedAt: _now,
        studyDay: '2026-12-29',
        timezone: 'Asia/Tehran',
        priorStateVersion: 0,
        nextSchedule: _schedule(initial: false),
        durationMs: 1200,
      );
      await reviews.recordReview(profileId, card, submission);
      await reviews.recordReview(profileId, card, submission);
      expect((await reviews.readSchedule(profileId, card))?.version, 1);
      final row = (await db.select(db.reviewEvents).get()).single;
      expect(row.durationMs, 1200);
      expect(row.resultingStability, 1.5);
      expect(
        (await sync.readOutbox(
          profileId,
          limit: 20,
        )).where((entry) => entry.entityId == eventId),
        hasLength(1),
      );
      await expectLater(
        db.into(db.reviewEvents).insert(row, mode: InsertMode.insertOrReplace),
        throwsException,
      );
      await expectLater(
        (db.update(db.reviewEvents)..where((row) => row.id.equals(eventId)))
            .write(const ReviewEventsCompanion(rating: Value(4))),
        throwsException,
      );

      await words.deleteWord(profileId, word.id, expectedRevision: 1);
      expect(await reviews.readSchedule(profileId, card), isNull);
      expect(await db.select(db.reviewEvents).get(), hasLength(1));
    },
  );

  test(
    'rolls back scheduling and review history if review enqueue fails',
    () async {
      final word = await words.addWord(profileId, _englishWord);
      final reviews = DriftReviewRepository(db);
      final card = await reviews.createCard(
        profileId,
        word.id,
        promptType: 'recall',
        direction: 'en-fa',
        initialSchedule: _schedule(initial: true),
      );
      await db.customStatement("""
      CREATE TRIGGER fail_review_enqueue BEFORE INSERT ON sync_outbox
      WHEN NEW.entity_type = 'review_event'
      BEGIN SELECT RAISE(ABORT, 'fixture failure'); END
    """);
      await expectLater(
        reviews.recordReview(
          profileId,
          card,
          ReviewSubmission(
            eventId: const Uuid().v4(),
            rating: ReviewRating.again,
            reviewedAt: _now,
            studyDay: '2026-12-29',
            timezone: 'Asia/Tehran',
            priorStateVersion: 0,
            nextSchedule: _schedule(initial: false),
          ),
        ),
        throwsException,
      );
      expect((await reviews.readSchedule(profileId, card))?.version, 0);
      expect(await db.select(db.reviewEvents).get(), isEmpty);
    },
  );
}
