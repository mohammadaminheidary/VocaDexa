import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/local_sync_store.dart';

class DriftLocalSyncStore implements LocalSyncStore {
  DriftLocalSyncStore(this._db);

  final AppDatabase _db;

  @override
  Future<List<PendingLocalChange>> readOutbox(
    String profileId, {
    required int limit,
  }) async {
    if (limit < 1) throw ArgumentError('The outbox limit must be positive');
    final query = _db.select(_db.syncOutbox)
      ..where((row) => row.profileId.equals(profileId))
      ..orderBy([(row) => OrderingTerm.asc(row.queuePosition)])
      ..limit(limit);
    return [
      for (final row in await query.get())
        PendingLocalChange(
          id: row.id,
          entityType: row.entityType,
          entityId: row.entityId,
          operation: row.operation,
          baseRevision: row.baseRevision,
          payloadVersion: row.payloadVersion,
          payloadJson: row.payloadJson,
          createdAt: utcFromMillis(row.createdAt),
          retryCount: row.retryCount,
          nextRetryAt: utcFromMillis(row.nextRetryAt),
        ),
    ];
  }

  @override
  Future<LocalSyncCursor?> readCursor(String profileId) async {
    final row = await (_db.select(
      _db.syncCursor,
    )..where((row) => row.profileId.equals(profileId))).getSingleOrNull();
    if (row == null) return null;
    return LocalSyncCursor(
      value: row.serverCursor,
      lastSuccessAt: utcFromMillis(row.lastSuccessAt),
    );
  }
}
