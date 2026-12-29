import 'package:drift/drift.dart';

MigrationStrategy databaseMigrations(GeneratedDatabase database) {
  return MigrationStrategy(
    onCreate: (migrator) => database.transaction(migrator.createAll),
    onUpgrade: (migrator, from, to) async {
      // v1 is the first persisted schema. Add explicit steps when introducing v2.
      throw UnsupportedError(
        'Unsupported database migration from $from to $to',
      );
    },
    beforeOpen: (_) async {
      await database.customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
