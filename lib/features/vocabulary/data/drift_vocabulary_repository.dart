import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/local_change.dart';
import '../domain/vocabulary_repository.dart';
import '../domain/word_normalization.dart';

class DriftVocabularyRepository implements VocabularyRepository {
  DriftVocabularyRepository(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<Words, WordRow> _activeWords(String profileId) =>
      _db.select(_db.words)..where(
        (row) => row.profileId.equals(profileId) & row.deletedAt.isNull(),
      );

  @override
  Stream<List<VocabularyWord>> watchWords(String profileId) {
    final query = _activeWords(profileId)
      ..orderBy([
        (row) => OrderingTerm.desc(row.updatedAt),
        (row) => OrderingTerm.asc(row.id),
      ]);
    return query.watch().map((rows) => rows.map(_toWord).toList());
  }

  @override
  Future<List<VocabularyWord>> findMatches(
    String profileId, {
    required String language,
    required String headword,
  }) async {
    final languageKey = language.trim().toLowerCase();
    final key = normalizeWordKey(headword, language: languageKey);
    final query = _activeWords(profileId)
      ..where(
        (row) =>
            row.language.equals(languageKey) &
            row.normalizedHeadword.equals(key),
      )
      ..orderBy([(row) => OrderingTerm.asc(row.partOfSpeech)]);
    return (await query.get()).map(_toWord).toList();
  }

  @override
  Future<VocabularyWord> addWord(String profileId, WordDraft word) {
    return _db.transaction(() async {
      final now = utcMillis(DateTime.now());
      final row = _wordRow(
        id: const Uuid().v4(),
        profileId: profileId,
        draft: word,
        createdAt: now,
        updatedAt: now,
        revision: 1,
      );
      await _checkIdentity(row);
      await _db.into(_db.words).insert(row);
      await _enqueueWord(row, LocalOperation.upsert);
      return _toWord(row);
    });
  }

  @override
  Future<VocabularyWord> updateWord(
    String profileId,
    String wordId,
    WordDraft word, {
    required int expectedRevision,
  }) {
    return _db.transaction(() async {
      final previous = await _requireWord(profileId, wordId);
      _requireRevision(previous, expectedRevision);
      final row = _wordRow(
        id: wordId,
        profileId: profileId,
        draft: word,
        createdAt: previous.createdAt,
        updatedAt: utcMillis(DateTime.now()),
        revision: previous.revision + 1,
      );
      await _checkIdentity(row);
      await _db.update(_db.words).replace(row);
      await _enqueueWord(
        row,
        LocalOperation.upsert,
        baseRevision: previous.revision,
      );
      return _toWord(row);
    });
  }

  @override
  Future<void> deleteWord(
    String profileId,
    String wordId, {
    required int expectedRevision,
  }) {
    return _db.transaction(() async {
      final previous = await _getWord(profileId, wordId);
      if (previous == null) return;
      _requireRevision(previous, expectedRevision);
      final now = utcMillis(DateTime.now());
      final tombstone = previous.copyWith(
        revision: previous.revision + 1,
        updatedAt: now,
        deletedAt: Value(now),
      );
      await _db.update(_db.words).replace(tombstone);
      await _enqueueWord(
        tombstone,
        LocalOperation.delete,
        baseRevision: previous.revision,
      );
    });
  }

  @override
  Future<VocabularySense> addSense(
    String profileId,
    String wordId, {
    required String key,
    String? meaningFa,
    String? meaningEn,
    String? contextLabel,
  }) {
    return _db.transaction(() async {
      final word = await _requireWord(profileId, wordId);
      final senseKey = normalizeWordKey(key, language: word.language);
      final fa = _optionalText(meaningFa);
      final en = _optionalText(meaningEn);
      if (senseKey.isEmpty || (fa == null && en == null)) {
        throw ArgumentError('A sense requires a key and at least one meaning');
      }
      final existing =
          await (_db.select(_db.wordSenses)..where(
                (row) =>
                    row.profileId.equals(profileId) &
                    row.wordId.equals(wordId) &
                    row.senseKey.equals(senseKey) &
                    row.deletedAt.isNull(),
              ))
              .getSingleOrNull();
      if (existing != null) {
        throw const VocabularyWriteException(
          VocabularyWriteFailure.duplicateSense,
        );
      }

      final now = utcMillis(DateTime.now());
      final row = WordSenseRow(
        id: const Uuid().v4(),
        profileId: profileId,
        wordId: wordId,
        senseKey: senseKey,
        meaningFa: fa,
        meaningEn: en,
        contextLabel: _optionalText(contextLabel),
        createdAt: now,
        updatedAt: now,
        revision: 1,
      );
      await _db.into(_db.wordSenses).insert(row);
      await enqueueLocalChange(
        _db,
        profileId: profileId,
        entityType: 'word_sense',
        entityId: row.id,
        operation: LocalOperation.upsert,
        timestamp: now,
        payload: {
          'id': row.id,
          'word_id': row.wordId,
          'sense_key': row.senseKey,
          'meaning_fa': row.meaningFa,
          'meaning_en': row.meaningEn,
          'context_label': row.contextLabel,
          'created_at': now,
          'updated_at': now,
          'revision': row.revision,
        },
      );
      return _toSense(row);
    });
  }

  @override
  Stream<List<VocabularySense>> watchSenses(String profileId, String wordId) =>
      _senses(profileId, wordId).watch().map(_toSenses);

  @override
  Future<List<VocabularySense>> listSenses(
    String profileId,
    String wordId,
  ) async => _toSenses(await _senses(profileId, wordId).get());

  List<VocabularySense> _toSenses(List<TypedResult> rows) => [
    for (final row in rows) _toSense(row.readTable(_db.wordSenses)),
  ];

  JoinedSelectStatement<HasResultSet, dynamic> _senses(
    String profileId,
    String wordId,
  ) {
    final senses = _db.wordSenses;
    final words = _db.words;
    return _db.select(senses).join([
        innerJoin(
          words,
          words.id.equalsExp(senses.wordId) &
              words.profileId.equalsExp(senses.profileId),
        ),
      ])
      ..where(
        senses.profileId.equals(profileId) &
            senses.wordId.equals(wordId) &
            senses.deletedAt.isNull() &
            words.deletedAt.isNull(),
      )
      ..orderBy([
        OrderingTerm.asc(senses.createdAt),
        OrderingTerm.asc(senses.id),
      ]);
  }

  Future<WordRow?> _getWord(String profileId, String id) => (_activeWords(
    profileId,
  )..where((row) => row.id.equals(id))).getSingleOrNull();

  Future<WordRow> _requireWord(String profileId, String id) async =>
      await _getWord(profileId, id) ??
      (throw const VocabularyWriteException(
        VocabularyWriteFailure.missingWord,
      ));

  void _requireRevision(WordRow row, int expected) {
    if (row.revision != expected) {
      throw const VocabularyWriteException(
        VocabularyWriteFailure.staleRevision,
      );
    }
  }

  Future<void> _checkIdentity(WordRow word) async {
    final duplicate =
        await (_activeWords(word.profileId)..where(
              (row) =>
                  row.language.equals(word.language) &
                  row.normalizedHeadword.equals(word.normalizedHeadword) &
                  row.partOfSpeech.equals(word.partOfSpeech) &
                  row.id.equals(word.id).not(),
            ))
            .getSingleOrNull();
    if (duplicate != null) {
      throw const VocabularyWriteException(
        VocabularyWriteFailure.duplicateWord,
      );
    }
  }

  Future<void> _enqueueWord(
    WordRow row,
    LocalOperation operation, {
    int? baseRevision,
  }) {
    final payload = {
      'id': row.id,
      'updated_at': row.updatedAt,
      'revision': row.revision,
      'deleted_at': row.deletedAt,
      if (operation == LocalOperation.upsert) ...{
        'language': row.language,
        'headword': row.headword,
        'normalized_headword': row.normalizedHeadword,
        'part_of_speech': row.partOfSpeech,
        'status': row.status,
        'favorite': row.favorite,
        'personal_note': row.personalNote,
        'created_at': row.createdAt,
      },
    };
    return enqueueLocalChange(
      _db,
      profileId: row.profileId,
      entityType: 'word',
      entityId: row.id,
      operation: operation,
      timestamp: row.updatedAt,
      payload: payload,
      baseRevision: baseRevision,
    );
  }
}

WordRow _wordRow({
  required String id,
  required String profileId,
  required WordDraft draft,
  required int createdAt,
  required int updatedAt,
  required int revision,
}) {
  final language = draft.language.trim().toLowerCase();
  final headword = draft.headword.trim();
  final key = normalizeWordKey(headword, language: language);
  final partOfSpeech = draft.partOfSpeech.trim().toLowerCase();
  if (language.isEmpty || key.isEmpty || partOfSpeech.isEmpty) {
    throw ArgumentError(
      'A word requires a language, spelling and part of speech',
    );
  }
  return WordRow(
    id: id,
    profileId: profileId,
    language: language,
    headword: headword,
    normalizedHeadword: key,
    partOfSpeech: partOfSpeech,
    favorite: draft.favorite,
    personalNote: _optionalText(draft.personalNote),
    status: draft.status == VocabularyStatus.newWord
        ? 'new'
        : draft.status.name,
    createdAt: createdAt,
    updatedAt: updatedAt,
    revision: revision,
  );
}

VocabularyWord _toWord(WordRow row) => VocabularyWord(
  id: row.id,
  profileId: row.profileId,
  content: WordDraft(
    language: row.language,
    headword: row.headword,
    partOfSpeech: row.partOfSpeech,
    status: row.status == 'new'
        ? VocabularyStatus.newWord
        : VocabularyStatus.values.byName(row.status),
    favorite: row.favorite,
    personalNote: row.personalNote,
  ),
  createdAt: utcFromMillis(row.createdAt),
  updatedAt: utcFromMillis(row.updatedAt),
  revision: row.revision,
);

VocabularySense _toSense(WordSenseRow row) => VocabularySense(
  id: row.id,
  wordId: row.wordId,
  key: row.senseKey,
  meaningFa: row.meaningFa,
  meaningEn: row.meaningEn,
  contextLabel: row.contextLabel,
);

String? _optionalText(String? value) {
  final text = value?.trim();
  return text == '' ? null : text;
}
