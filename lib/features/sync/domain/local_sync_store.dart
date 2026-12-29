class PendingLocalChange {
  const PendingLocalChange({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.baseRevision,
    required this.payloadVersion,
    required this.payloadJson,
    required this.createdAt,
    required this.retryCount,
    required this.nextRetryAt,
  });

  final String id;
  final String entityType;
  final String entityId;
  final String operation;
  final int? baseRevision;
  final int payloadVersion;
  final String payloadJson;
  final DateTime createdAt;
  final int retryCount;
  final DateTime nextRetryAt;
}

class LocalSyncCursor {
  const LocalSyncCursor({required this.value, required this.lastSuccessAt});

  final String value;
  final DateTime lastSuccessAt;
}

/// Read access to the durable local queue and checkpoint for a future worker.
abstract interface class LocalSyncStore {
  Future<List<PendingLocalChange>> readOutbox(
    String profileId, {
    required int limit,
  });

  Future<LocalSyncCursor?> readCursor(String profileId);
}
