import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/database/database_connection.dart';
import '../../features/profile/data/drift_profile_repository.dart';
import '../../features/profile/domain/profile_repository.dart';
import '../../features/review/data/drift_review_repository.dart';
import '../../features/review/domain/review_repository.dart';
import '../../features/sync/data/drift_local_sync_store.dart';
import '../../features/sync/domain/local_sync_store.dart';
import '../../features/vocabulary/data/drift_vocabulary_repository.dart';
import '../../features/vocabulary/domain/vocabulary_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase(openAppDatabase());
  ref.onDispose(() => unawaited(database.close()));
  return database;
});

final databaseInitializationProvider = FutureProvider<void>(
  (ref) => ref.watch(databaseProvider).initialize(),
);

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => DriftProfileRepository(ref.watch(databaseProvider)),
);

final vocabularyRepositoryProvider = Provider<VocabularyRepository>(
  (ref) => DriftVocabularyRepository(ref.watch(databaseProvider)),
);

final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) => DriftReviewRepository(ref.watch(databaseProvider)),
);

final localSyncStoreProvider = Provider<LocalSyncStore>(
  (ref) => DriftLocalSyncStore(ref.watch(databaseProvider)),
);
