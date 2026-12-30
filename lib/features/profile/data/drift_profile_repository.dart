import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/local_change.dart';
import '../domain/profile_repository.dart';

class DriftProfileRepository implements ProfileRepository {
  DriftProfileRepository(this._db);

  final AppDatabase _db;

  @override
  Future<LocalProfile> create({
    required String locale,
    required String sourceLanguage,
    required String targetLanguage,
    required String timezone,
    int dailyGoal = 10,
  }) async {
    final profile = LocalProfile(
      id: const Uuid().v4(),
      locale: locale.trim(),
      sourceLanguage: sourceLanguage.trim(),
      targetLanguage: targetLanguage.trim(),
      timezone: timezone.trim(),
      dailyGoal: dailyGoal,
    );
    if ([
          profile.locale,
          profile.sourceLanguage,
          profile.targetLanguage,
          profile.timezone,
        ].any((value) => value.isEmpty) ||
        dailyGoal < 1) {
      throw ArgumentError('Profile settings must be valid and non-empty');
    }

    final now = utcMillis(DateTime.now());
    return _db.transaction(() async {
      await _db
          .into(_db.profiles)
          .insert(
            ProfilesCompanion.insert(
              id: profile.id,
              locale: profile.locale,
              sourceLanguage: profile.sourceLanguage,
              targetLanguage: profile.targetLanguage,
              timezone: profile.timezone,
              dailyGoal: Value(profile.dailyGoal),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await enqueueLocalChange(
        _db,
        profileId: profile.id,
        entityType: 'profile',
        entityId: profile.id,
        operation: LocalOperation.upsert,
        timestamp: now,
        payload: {
          'id': profile.id,
          'locale': profile.locale,
          'source_language': profile.sourceLanguage,
          'target_language': profile.targetLanguage,
          'timezone': profile.timezone,
          'daily_goal': profile.dailyGoal,
          'created_at': now,
          'updated_at': now,
          'revision': 1,
        },
      );
      return profile;
    });
  }

  @override
  Stream<List<LocalProfile>> watchAll() =>
      _orderedProfiles().watch().map((rows) => rows.map(_toProfile).toList());

  @override
  Future<LocalProfile?> findFirst() async {
    final row = await (_orderedProfiles()..limit(1)).getSingleOrNull();
    return row == null ? null : _toProfile(row);
  }

  SimpleSelectStatement<Profiles, ProfileRow> _orderedProfiles() =>
      _db.select(_db.profiles)..orderBy([
        (row) => OrderingTerm.asc(row.createdAt),
        (row) => OrderingTerm.asc(row.id),
      ]);

  LocalProfile _toProfile(ProfileRow row) => LocalProfile(
    id: row.id,
    locale: row.locale,
    sourceLanguage: row.sourceLanguage,
    targetLanguage: row.targetLanguage,
    timezone: row.timezone,
    dailyGoal: row.dailyGoal,
  );
}
