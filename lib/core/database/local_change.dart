import 'dart:convert';

import 'package:drift/drift.dart';

import 'package:uuid/uuid.dart';

import 'app_database.dart';

enum LocalOperation { upsert, delete, append }

/// Call from the transaction that writes the corresponding entity or event.
Future<void> enqueueLocalChange(
  AppDatabase db, {
  required String profileId,
  required String entityType,
  required String entityId,
  required LocalOperation operation,
  required int timestamp,
  required Map<String, Object?> payload,
  int? baseRevision,
}) async {
  await db
      .into(db.syncOutbox)
      .insert(
        SyncOutboxCompanion.insert(
          id: const Uuid().v4(),
          profileId: profileId,
          entityType: entityType,
          entityId: entityId,
          operation: operation.name,
          baseRevision: Value(baseRevision),
          payloadJson: jsonEncode(payload),
          createdAt: timestamp,
          nextRetryAt: timestamp,
        ),
      );
}
