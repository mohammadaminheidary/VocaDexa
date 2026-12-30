import 'package:drift/drift.dart';

import 'database_migrations.dart';

part 'app_database.g.dart';

@DriftDatabase(
  include: {
    'schema/profiles.drift',
    'schema/vocabulary.drift',
    'schema/study.drift',
    'schema/learning.drift',
    'schema/reading.drift',
    'schema/sync.drift',
  },
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => databaseMigrations(this);

  /// Forces the lazy executor to open and finish its migrations.
  Future<void> initialize() async {
    await customSelect('SELECT 1').getSingle();
  }
}

int utcMillis(DateTime time) => time.millisecondsSinceEpoch;

DateTime utcFromMillis(int value) =>
    DateTime.fromMillisecondsSinceEpoch(value, isUtc: true);
