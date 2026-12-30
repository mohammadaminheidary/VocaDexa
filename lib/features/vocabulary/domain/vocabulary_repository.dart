enum VocabularyStatus { newWord, learning, known }

class WordDraft {
  const WordDraft({
    required this.language,
    required this.headword,
    required this.partOfSpeech,
    this.status = VocabularyStatus.newWord,
    this.favorite = false,
    this.personalNote,
  });

  final String language;
  final String headword;
  final String partOfSpeech;
  final VocabularyStatus status;
  final bool favorite;
  final String? personalNote;
}

class VocabularyWord {
  const VocabularyWord({
    required this.id,
    required this.profileId,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
  });

  final String id;
  final String profileId;
  final WordDraft content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int revision;
}

class VocabularySense {
  const VocabularySense({
    required this.id,
    required this.wordId,
    required this.key,
    this.meaningFa,
    this.meaningEn,
    this.contextLabel,
  });

  final String id;
  final String wordId;
  final String key;
  final String? meaningFa;
  final String? meaningEn;
  final String? contextLabel;
}

enum VocabularyWriteFailure {
  duplicateWord,
  duplicateSense,
  missingWord,
  staleRevision,
}

class VocabularyWriteException implements Exception {
  const VocabularyWriteException(this.failure);

  final VocabularyWriteFailure failure;
}

abstract interface class VocabularyRepository {
  Stream<List<VocabularyWord>> watchWords(String profileId);

  Future<List<VocabularyWord>> findMatches(
    String profileId, {
    required String language,
    required String headword,
  });

  Future<VocabularyWord> addWord(String profileId, WordDraft word);

  Future<VocabularyWord> updateWord(
    String profileId,
    String wordId,
    WordDraft word, {
    required int expectedRevision,
  });

  Future<void> deleteWord(
    String profileId,
    String wordId, {
    required int expectedRevision,
  });

  Future<VocabularySense> addSense(
    String profileId,
    String wordId, {
    required String key,
    String? meaningFa,
    String? meaningEn,
    String? contextLabel,
  });

  Stream<List<VocabularySense>> watchSenses(String profileId, String wordId);

  Future<List<VocabularySense>> listSenses(String profileId, String wordId);
}
