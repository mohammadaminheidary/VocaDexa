import 'package:uuid/uuid.dart';

import '../../collections/domain/collection_repository.dart';
import '../../review/domain/review_repository.dart';
import 'vocabulary_repository.dart';
import 'word_normalization.dart';

enum WordPartOfSpeech {
  noun,
  verb,
  adjective,
  adverb,
  pronoun,
  preposition,
  conjunction,
  interjection,
  other,
}

class MeaningDraft {
  const MeaningDraft({required this.persian, required this.english});

  final String persian;
  final String english;

  String get _fa => normalizeWordKey(persian, language: 'fa');
  String get _en => normalizeWordKey(english, language: 'en');
  bool get isEmpty => _fa.isEmpty && _en.isEmpty;

  bool includes(MeaningDraft other) =>
      (other._fa.isEmpty || other._fa == _fa) &&
      (other._en.isEmpty || other._en == _en);
}

class WordMatches {
  const WordMatches(this.word, this.hasOtherParts, this.meanings);

  final VocabularyWord? word;
  final bool hasOtherParts;
  final List<MeaningDraft> meanings;

  List<MeaningDraft> newMeanings(Iterable<MeaningDraft> input) {
    final candidates = input.where((meaning) => !meaning.isEmpty).toList();
    final distinct = <MeaningDraft>[];
    for (final candidate in candidates) {
      if (meanings.any((existing) => existing.includes(candidate)) ||
          distinct.any((existing) => existing.includes(candidate))) {
        continue;
      }
      // Prefer a bilingual entry over a redundant single-language entry.
      distinct.removeWhere(candidate.includes);
      distinct.add(candidate);
    }
    return distinct;
  }
}

typedef WordTransaction = Future<T> Function<T>(Future<T> Function() action);

class AddWord {
  AddWord(this._vocabulary, this._collections, this._review, this._transaction);

  final VocabularyRepository _vocabulary;
  final CollectionRepository _collections;
  final ReviewRepository _review;
  final WordTransaction _transaction;

  Future<WordMatches> findMatches(
    String profileId,
    String headword,
    WordPartOfSpeech part,
  ) async {
    final words = await _vocabulary.findMatches(
      profileId,
      language: 'en',
      headword: headword,
    );
    final samePart = words
        .where((word) => word.content.partOfSpeech == part.name)
        .firstOrNull;
    final senses = samePart == null
        ? const <VocabularySense>[]
        : await _vocabulary.listSenses(profileId, samePart.id);
    return WordMatches(samePart, words.any((word) => word.id != samePart?.id), [
      for (final sense in senses)
        MeaningDraft(
          persian: sense.meaningFa ?? '',
          english: sense.meaningEn ?? '',
        ),
    ]);
  }

  Future<void> save(
    String profileId, {
    required String headword,
    required WordPartOfSpeech part,
    required Iterable<MeaningDraft> meanings,
    required bool favorite,
    required String note,
    required Iterable<String> collectionIds,
    required Iterable<String> newCollectionNames,
  }) => _transaction(() async {
    if (normalizeWordKey(headword, language: 'en').isEmpty ||
        meanings.every((meaning) => meaning.isEmpty)) {
      throw ArgumentError('A word and at least one meaning are required');
    }
    final matches = await findMatches(profileId, headword, part);
    final additions = matches.newMeanings(meanings);
    if (additions.isEmpty) {
      throw const VocabularyWriteException(
        VocabularyWriteFailure.duplicateSense,
      );
    }

    final existing = matches.word;
    final previous = existing?.content;
    final extraNote = note.trim();
    final notes = [
      if (previous?.personalNote case final value?) value,
      if (extraNote.isNotEmpty && extraNote != previous?.personalNote)
        extraNote,
    ];
    final draft = WordDraft(
      language: 'en',
      headword: previous?.headword ?? headword,
      partOfSpeech: part.name,
      favorite: favorite || (previous?.favorite ?? false),
      status: previous?.status ?? VocabularyStatus.newWord,
      personalNote: notes.isEmpty ? null : notes.join('\n\n'),
    );
    final VocabularyWord word;
    if (existing == null) {
      word = await _vocabulary.addWord(profileId, draft);
    } else if (draft.favorite != previous!.favorite ||
        draft.personalNote != previous.personalNote) {
      word = await _vocabulary.updateWord(
        profileId,
        existing.id,
        draft,
        expectedRevision: existing.revision,
      );
    } else {
      word = existing;
    }

    final initialSchedule = ReviewSchedule(
      dueAt: DateTime.now().toUtc(),
      stability: 0,
      difficulty: 0,
      repetitions: 0,
      lapses: 0,
      phase: ReviewPhase.newCard,
      algorithmVersion: 'unreviewed',
      parametersVersion: 'unreviewed',
    );
    for (final meaning in additions) {
      final sense = await _vocabulary.addSense(
        profileId,
        word.id,
        key: const Uuid().v4(),
        meaningFa: meaning.persian,
        meaningEn: meaning.english,
      );
      await _review.createCard(
        profileId,
        word.id,
        senseId: sense.id,
        promptType: 'recall',
        direction: sense.meaningFa == null ? 'en-en' : 'en-fa',
        initialSchedule: initialSchedule,
      );
    }

    final selected = collectionIds.toSet();
    for (final name in newCollectionNames) {
      selected.add(await _collections.findOrCreateRoot(profileId, name));
    }
    for (final id in selected) {
      await _collections.addWord(profileId, id, word.id);
    }
  });
}
