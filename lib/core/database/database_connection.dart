import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

/// Open only on first use. Directory resolution runs where plugins are available.
QueryExecutor openAppDatabase() {
  return LazyDatabase(() async {
    final support = await getApplicationSupportDirectory();
    final directory = await Directory(path.join(support.path, 'database'))
        .create(recursive: true);
    return openDatabaseFile(File(path.join(directory.path, 'vocadexa.sqlite')));
  });
}

QueryExecutor openDatabaseFile(File file) {
  return NativeDatabase.createInBackground(
    file,
    // SQLite errors and queries can include private data. Keep logging disabled.
    setup: (database) {
      database.execute('PRAGMA busy_timeout = 5000');
      database.execute('PRAGMA journal_mode = WAL');
    },
  );
}
