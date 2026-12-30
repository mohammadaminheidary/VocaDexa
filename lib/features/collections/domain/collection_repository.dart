class WordCollection {
  const WordCollection({required this.id, required this.label});

  final String id;
  final String label;
}

class UnavailableCollection implements Exception {
  const UnavailableCollection();
}

abstract interface class CollectionRepository {
  Stream<List<WordCollection>> watchCollections(String profileId);

  Future<String> findOrCreateRoot(String profileId, String name);

  Future<void> addWord(String profileId, String collectionId, String wordId);
}
