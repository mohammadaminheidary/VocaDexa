import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:vocadexa/app/providers/database_providers.dart';
import 'package:vocadexa/core/database/app_database.dart';
import 'package:vocadexa/core/database/database_connection.dart';
import 'package:vocadexa/features/vocabulary/domain/vocabulary_repository.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'opens the app-private database and persists a word and its outbox',
    (tester) async {
      final db = AppDatabase(openAppDatabase());
      final container = ProviderContainer(
        overrides: [databaseProvider.overrideWithValue(db)],
      );
      final appSupport = await getApplicationSupportDirectory();
      final expectedFile = File(
        path.join(appSupport.path, 'database', 'vocadexa.sqlite'),
      );
      String? profileId;
      late String wordId;

      try {
        try {
          await container.read(databaseInitializationProvider.future);
          final dbFiles = await db.customSelect('PRAGMA database_list').get();
          final mainFile = dbFiles.singleWhere(
            (row) => row.read<String>('name') == 'main',
          );
          expect(
            await File(mainFile.read<String>('file')).resolveSymbolicLinks(),
            await expectedFile.resolveSymbolicLinks(),
          );
          expect(
            (await db.customSelect('PRAGMA foreign_keys').getSingle())
                .read<int>('foreign_keys'),
            1,
          );

          final profile = await container
              .read(profileRepositoryProvider)
              .create(
                locale: 'fa',
                sourceLanguage: 'fa',
                targetLanguage: 'en',
                timezone: 'Asia/Tehran',
              );
          profileId = profile.id;
          wordId =
              (await container
                      .read(vocabularyRepositoryProvider)
                      .addWord(
                        profile.id,
                        const WordDraft(
                          language: 'fa',
                          headword: 'آزمایش',
                          partOfSpeech: 'noun',
                        ),
                      ))
                  .id;
        } finally {
          container.dispose();
          await db.close();
        }

        final reopened = AppDatabase(openDatabaseFile(expectedFile));
        try {
          final query = reopened.select(reopened.words)
            ..where((row) => row.id.equals(wordId));
          expect((await query.getSingle()).headword, 'آزمایش');
          final outbox = reopened.select(reopened.syncOutbox)
            ..where((row) => row.profileId.equals(profileId!));
          expect(await outbox.get(), hasLength(2));
        } finally {
          await reopened.close();
        }
      } finally {
        final fixtureId = profileId;
        if (fixtureId != null) {
          final cleanup = AppDatabase(openDatabaseFile(expectedFile));
          try {
            await (cleanup.delete(
              cleanup.profiles,
            )..where((row) => row.id.equals(fixtureId))).go();
          } finally {
            await cleanup.close();
          }
        }
      }
    },
  );
}
