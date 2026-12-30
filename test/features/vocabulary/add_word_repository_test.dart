import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocadexa/core/database/app_database.dart';
import 'package:vocadexa/features/collections/data/drift_collection_repository.dart';
import 'package:vocadexa/features/collections/domain/collection_repository.dart';
import 'package:vocadexa/features/profile/data/drift_profile_repository.dart';
import 'package:vocadexa/features/review/data/drift_review_repository.dart';
import 'package:vocadexa/features/vocabulary/data/drift_vocabulary_repository.dart';
import 'package:vocadexa/features/vocabulary/domain/add_word.dart';
import 'package:vocadexa/features/vocabulary/domain/vocabulary_repository.dart';

void main() {
  late AppDatabase db;
  late String profile;
  late DriftVocabularyRepository vocabulary;
  late DriftCollectionRepository collections;
  late AddWord addWord;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    profile = (await DriftProfileRepository(db).create(
      locale: 'en',
      sourceLanguage: 'fa',
      targetLanguage: 'en',
      timezone: 'UTC',
    )).id;
    vocabulary = DriftVocabularyRepository(db);
    collections = DriftCollectionRepository(db);
    addWord = AddWord(
      vocabulary,
      collections,
      DriftReviewRepository(db),
      db.transaction,
    );
  });

  const breeze = MeaningDraft(persian: 'نسیم', english: 'a light wind');
  const easy = MeaningDraft(persian: '', english: 'an easy task');

  Future<void> save({
    String spelling = 'Breeze',
    WordPartOfSpeech part = WordPartOfSpeech.noun,
    Iterable<MeaningDraft> meanings = const [breeze],
    bool favorite = false,
    String note = '',
    List<String> existing = const [],
    List<String> newCollections = const [],
  }) => addWord.save(
    profile,
    headword: spelling,
    part: part,
    meanings: meanings,
    favorite: favorite,
    note: note,
    collectionIds: existing,
    newCollectionNames: newCollections,
  );

  test(
    'writes the word, senses, cards, schedules, collections and outbox locally',
    () async {
      final existing = await collections.findOrCreateRoot(profile, 'Weather');
      await save(
        meanings: [breeze, easy],
        favorite: true,
        note: 'یادداشت',
        existing: [existing],
        newCollections: ['Idioms'],
      );
      final word = (await vocabulary.watchWords(profile).first).single;
      expect(word.content.favorite, isTrue);
      expect(word.content.personalNote, 'یادداشت');
      final senses = await vocabulary.listSenses(profile, word.id);
      expect(senses, hasLength(2));
      final cards = await db.select(db.cards).get();
      expect(
        cards.map((card) => card.senseId),
        unorderedEquals(senses.map((sense) => sense.id)),
      );
      expect(
        cards.map((card) => card.direction),
        unorderedEquals(['en-fa', 'en-en']),
      );
      expect(
        (await db.select(db.reviewState).get()).map((row) => row.phase),
        everyElement('new'),
      );
      expect(await db.select(db.collectionWords).get(), hasLength(2));
      expect(
        (await db.select(db.syncOutbox).get()).map((row) => row.entityType),
        unorderedEquals([
          'profile',
          'collection',
          'word',
          'word_sense',
          'card',
          'word_sense',
          'card',
          'collection',
          'collection_word',
          'collection_word',
        ]),
      );
    },
  );

  test('rejects a normalized duplicate, appends a distinct sense and preserves different parts', () async {
    await save(note: 'first note', favorite: true);
    final original = (await vocabulary.watchWords(profile).first).single;
    await expectLater(
      save(
        spelling: ' ＢＲＥＥＺＥ ',
        meanings: [
          const MeaningDraft(persian: 'نسيم', english: ' A  LIGHT WIND '),
        ],
      ),
      throwsA(
        isA<VocabularyWriteException>().having(
          (error) => error.failure,
          'failure',
          VocabularyWriteFailure.duplicateSense,
        ),
      ),
    );
    await save(
      spelling: 'breeze',
      meanings: [breeze, easy],
      note: 'second note',
    );
    final updated = (await vocabulary.watchWords(profile).first).single;
    expect(updated.id, original.id);
    expect(updated.content.headword, 'Breeze');
    expect(updated.content.favorite, isTrue);
    expect(updated.content.personalNote, 'first note\n\nsecond note');
    expect(await vocabulary.listSenses(profile, original.id), hasLength(2));
    await save(spelling: 'BREEZE', part: WordPartOfSpeech.verb);
    expect(
      (await vocabulary.watchWords(profile).first).map(
        (word) => word.content.partOfSpeech,
      ),
      unorderedEquals(['noun', 'verb']),
    );
    expect(await db.select(db.cards).get(), hasLength(3));
  });

  test(
    'responds to concurrent retries without duplicating cards or changes',
    () async {
      final attempts = await Future.wait([
        for (var i = 0; i < 2; i++)
          save().then(
            (_) => true,
            onError: (Object error) {
              expect(error, isA<VocabularyWriteException>());
              return false;
            },
          ),
      ]);
      expect(attempts, unorderedEquals([true, false]));
      expect(await db.select(db.cards).get(), hasLength(1));
      expect(await db.select(db.syncOutbox).get(), hasLength(4));
    },
  );

  test('rolls back a complete save when a selected collection has a deleted ancestor', () async {
    final parent = await collections.findOrCreateRoot(profile, 'Root');
    await db
        .into(db.collections)
        .insert(
          CollectionsCompanion.insert(
            id: 'child',
            profileId: profile,
            name: 'Subfolder',
            parentId: Value(parent),
            createdAt: 1000,
            updatedAt: 1000,
          ),
        );
    expect(
      (await collections.watchCollections(profile).first).map((c) => c.label),
      ['Root', 'Root / Subfolder'],
    );
    await (db.update(db.collections)..where((row) => row.id.equals(parent)))
        .write(const CollectionsCompanion(deletedAt: Value(2000)));
    expect(await collections.watchCollections(profile).first, isEmpty);
    await expectLater(
      save(existing: ['child'], newCollections: ['Rolled back']),
      throwsA(isA<UnavailableCollection>()),
    );
    expect(await db.select(db.words).get(), isEmpty);
    expect(await db.select(db.wordSenses).get(), isEmpty);
    expect(await db.select(db.cards).get(), isEmpty);
    expect(await db.select(db.reviewState).get(), isEmpty);
    expect(await db.select(db.collections).get(), hasLength(2));
    expect(await db.select(db.syncOutbox).get(), hasLength(2));
  });
}
