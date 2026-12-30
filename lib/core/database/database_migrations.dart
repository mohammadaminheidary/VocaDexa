import 'package:drift/drift.dart';

MigrationStrategy databaseMigrations(GeneratedDatabase database) {
  return MigrationStrategy(
    onCreate: (migrator) => database.transaction(migrator.createAll),
    onUpgrade: (migrator, from, to) async {
      if (from == 1 && to == 2) {
        await database.transaction(
          () => database.customStatement(
            'ALTER TABLE words ADD COLUMN personal_note TEXT',
          ),
        );
        return;
      }
      throw UnsupportedError(
        'Unsupported database migration from $from to $to',
      );
    },
    beforeOpen: (_) async {
      await database.customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
