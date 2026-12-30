import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/local_change.dart';
import '../domain/collection_repository.dart';

class DriftCollectionRepository implements CollectionRepository {
  DriftCollectionRepository(this._db);

  final AppDatabase _db;

  // Traverse only from live roots, so descendants of deleted folders stay hidden.
  static const _liveCollections = '''
    WITH RECURSIVE live(id, label) AS (
      SELECT id, name FROM collections
      WHERE profile_id = ?1 AND parent_id IS NULL AND deleted_at IS NULL
      UNION ALL
      SELECT c.id, live.label || ' / ' || c.name
      FROM collections c JOIN live ON c.parent_id = live.id
      WHERE c.profile_id = ?1 AND c.deleted_at IS NULL
    )
  ''';

  @override
  Stream<List<WordCollection>> watchCollections(String profileId) => _db
      .customSelect(
        '$_liveCollections SELECT id, label FROM live ORDER BY label COLLATE NOCASE, id',
        variables: [Variable(profileId)],
        readsFrom: {_db.collections},
      )
      .watch()
      .map(
        (rows) => [
          for (final row in rows)
            WordCollection(id: row.read('id'), label: row.read('label')),
        ],
      );

  @override
  Future<String> findOrCreateRoot(String profileId, String name) {
    final label = name.trim();
    if (label.isEmpty) throw ArgumentError('A collection requires a name');
    return _db.transaction(() async {
      final roots =
          await (_db.select(_db.collections)
                ..where(
                  (row) =>
                      row.profileId.equals(profileId) &
                      row.deletedAt.isNull() &
                      row.parentId.isNull(),
                )
                ..orderBy([
                  (row) => OrderingTerm.asc(row.createdAt),
                  (row) => OrderingTerm.asc(row.id),
                ]))
              .get();
      for (final root in roots) {
        if (root.name.toLowerCase() == label.toLowerCase()) return root.id;
      }

      final id = const Uuid().v4();
      final now = utcMillis(DateTime.now());
      await _db
          .into(_db.collections)
          .insert(
            CollectionsCompanion.insert(
              id: id,
              profileId: profileId,
              name: label,
              createdAt: now,
              updatedAt: now,
            ),
          );
      await enqueueLocalChange(
        _db,
        profileId: profileId,
        entityType: 'collection',
        entityId: id,
        operation: LocalOperation.upsert,
        timestamp: now,
        payload: {
          'id': id,
          'name': label,
          'parent_id': null,
          'position': 0,
          'created_at': now,
          'updated_at': now,
          'revision': 1,
        },
      );
      return id;
    });
  }

  @override
  Future<void> addWord(String profileId, String collectionId, String wordId) =>
      _db.transaction(() async {
        final live = await _db
            .customSelect(
              '$_liveCollections SELECT id FROM live WHERE id = ?2',
              variables: [Variable(profileId), Variable(collectionId)],
              readsFrom: {_db.collections},
            )
            .getSingleOrNull();
        if (live == null) throw const UnavailableCollection();
        final word =
            await (_db.select(_db.words)..where(
                  (row) =>
                      row.profileId.equals(profileId) &
                      row.id.equals(wordId) &
                      row.deletedAt.isNull(),
                ))
                .getSingleOrNull();
        if (word == null) throw StateError('Collection requires a live word');

        final membership =
            await (_db.select(_db.collectionWords)..where(
                  (row) =>
                      row.profileId.equals(profileId) &
                      row.collectionId.equals(collectionId) &
                      row.wordId.equals(wordId),
                ))
                .getSingleOrNull();
        if (membership != null && membership.deletedAt == null) return;

        final now = utcMillis(DateTime.now());
        final row = CollectionWordRow(
          profileId: profileId,
          collectionId: collectionId,
          wordId: wordId,
          addedAt: membership?.addedAt ?? now,
          updatedAt: now,
          revision: (membership?.revision ?? 0) + 1,
        );
        await _db.into(_db.collectionWords).insertOnConflictUpdate(row);
        await enqueueLocalChange(
          _db,
          profileId: profileId,
          entityType: 'collection_word',
          entityId: '$collectionId:$wordId',
          operation: LocalOperation.upsert,
          timestamp: now,
          baseRevision: membership?.revision,
          payload: {
            'collection_id': collectionId,
            'word_id': wordId,
            'added_at': row.addedAt,
            'updated_at': now,
            'revision': row.revision,
            'deleted_at': null,
          },
        );
      });
}
