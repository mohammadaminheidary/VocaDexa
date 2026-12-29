import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:vocadexa/core/database/app_database.dart';
import 'package:vocadexa/core/database/database_connection.dart';
import 'package:vocadexa/features/profile/data/drift_profile_repository.dart';
import 'package:vocadexa/features/vocabulary/data/drift_vocabulary_repository.dart';
import 'package:vocadexa/features/vocabulary/domain/vocabulary_repository.dart';

Future<Map<String, String>> _schema(AppDatabase db) async {
  final rows = await db.customSelect("""
    SELECT name, sql FROM sqlite_schema
    WHERE sql IS NOT NULL AND name NOT LIKE 'sqlite_%'
  """).get();
  return {
    for (final row in rows) row.read<String>('name'): row.read<String>('sql'),
  };
}

void main() {
  test('fresh creation matches the frozen v1 SQLite schema', () async {
    final snapshot = await File('test/core/database/schema/v1.sql')
        .readAsString();
    final installed = AppDatabase(
      NativeDatabase.memory(
        setup: (native) {
          native.execute(snapshot);
          native.execute('PRAGMA user_version = 1');
        },
      ),
    );
    late Map<String, String> expected;
    try {
      expected = await _schema(installed);
    } finally {
      await installed.close();
    }
    final fresh = AppDatabase(NativeDatabase.memory());
    addTearDown(fresh.close);

    expect(await _schema(fresh), expected);
  });

  test(
    'reopening a v1 file preserves vocabulary, UUIDs and queued edits',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'vocadexa-database-',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File(path.join(directory.path, 'persistence.sqlite'));
      final first = AppDatabase(openDatabaseFile(file));
      late String profileId;
      late String wordId;
      try {
        final profile = await DriftProfileRepository(first).create(
          locale: 'fa',
          sourceLanguage: 'fa',
          targetLanguage: 'en',
          timezone: 'Asia/Tehran',
        );
        profileId = profile.id;
        wordId = (await DriftVocabularyRepository(first).addWord(
          profileId,
          const WordDraft(
            language: 'fa',
            headword: 'کتاب',
            partOfSpeech: 'noun',
          ),
        )).id;
      } finally {
        await first.close();
      }

      final reopened = AppDatabase(openDatabaseFile(file));
      addTearDown(reopened.close);
      final restored = (await DriftVocabularyRepository(
        reopened,
      ).watchWords(profileId).first).single;
      expect(restored.id, wordId);
      expect(restored.content.headword, 'کتاب');
      expect(restored.createdAt.isUtc, isTrue);
      expect(await reopened.select(reopened.syncOutbox).get(), hasLength(2));
      expect(
        await reopened.customSelect('PRAGMA foreign_key_check').get(),
        isEmpty,
      );
    },
  );

  test('an unsupported newer schema is refused and its version stays intact', () async {
    final directory = await Directory.systemTemp.createTemp(
      'vocadexa-newer-schema-',
    );
    addTearDown(() => directory.delete(recursive: true));
    final file = File(path.join(directory.path, 'newer.sqlite'));
    final newer = AppDatabase(openDatabaseFile(file));
    try {
      await newer.customStatement(
        'CREATE TABLE newer_feature (id INTEGER PRIMARY KEY)',
      );
      await newer.customStatement('PRAGMA user_version = 2');
    } finally {
      await newer.close();
    }

    final oldApp = AppDatabase(openDatabaseFile(file));
    try {
      await expectLater(
        oldApp.initialize(),
        throwsA(
          predicate<Object>(
            (error) => error.toString().contains(
              'Unsupported database migration from 2 to 1',
            ),
          ),
        ),
      );
    } finally {
      await oldApp.close();
    }

    final verifier = AppDatabase(
      NativeDatabase(
        file,
        setup: (native) {
          expect(native.userVersion, 2);
          expect(
            native.select(
              "SELECT name FROM sqlite_schema WHERE name = 'newer_feature'",
            ),
            hasLength(1),
          );
          // Allow this test-only v1 reader to open after verifying no changes.
          native.userVersion = 1;
        },
      ),
    );
    addTearDown(verifier.close);
    await verifier.initialize();
  });
}
