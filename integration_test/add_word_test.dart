import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:vocadexa/app/app.dart';
import 'package:vocadexa/app/providers/database_providers.dart';
import 'package:vocadexa/core/audio/platform_pronunciation_service.dart';
import 'package:vocadexa/core/audio/pronunciation_service.dart';
import 'package:vocadexa/core/database/app_database.dart';
import 'package:vocadexa/core/database/database_connection.dart';
import 'package:vocadexa/features/vocabulary/presentation/add_word_view_model.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('saves an offline draft and restores its flashcard from disk', (
    tester,
  ) async {
    final cache = await getTemporaryDirectory();
    final folder = await cache.createTemp('add-word-test-');
    final file = File(path.join(folder.path, 'vocabulary.sqlite'));
    addTearDown(() => folder.delete(recursive: true));
    final db = AppDatabase(openDatabaseFile(file));
    try {
      await db.initialize();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: const VocaDexaApp(),
        ),
      );
      await tester.pumpAndSettle();
      final add = find.text('Add word');
      await tester.ensureVisible(add);
      await tester.pumpAndSettle();
      await tester.tap(add.hitTestable());
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();
      expect(find.text('Add new word'), findsOneWidget);

      final input = find.byWidgetPredicate(
        (widget) =>
            widget is TextField && widget.key == const ValueKey(wordField),
      );
      await tester.enterText(input, 'Breeze');
      const EntryField firstMeaning = (
        kind: EntryFieldKind.persian,
        meaningId: 0,
      );
      final meaning = find.byWidgetPredicate(
        (widget) =>
            widget is TextField && widget.key == const ValueKey(firstMeaning),
      );
      await tester.ensureVisible(meaning);
      await tester.enterText(meaning, 'نسیم');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save word'));
      for (
        var i = 0;
        i < 30 && find.text('Add new word').evaluate().isNotEmpty;
        i++
      ) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text('Add new word'), findsNothing);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    } finally {
      await db.close();
    }

    final reopened = AppDatabase(openDatabaseFile(file));
    try {
      final word = await reopened.select(reopened.words).getSingle();
      final sense = await reopened.select(reopened.wordSenses).getSingle();
      final card = await reopened.select(reopened.cards).getSingle();
      expect(word.headword, 'Breeze');
      expect(sense.meaningFa, 'نسیم');
      expect(card.senseId, sense.id);
      expect(await reopened.select(reopened.syncOutbox).get(), hasLength(4));
    } finally {
      await reopened.close();
    }
  });

  testWidgets(
    'Android TTS completes locally or reports a missing offline voice',
    (tester) async {
      final pronunciation = PlatformPronunciationService();
      try {
        await pronunciation.prepare().timeout(const Duration(seconds: 8));
      } on PronunciationUnavailable {
        debugPrint('Android offline voice unavailable.');
        return;
      }
      try {
        await pronunciation
            .speak('Breeze')
            .timeout(const Duration(seconds: 10));
        debugPrint('Android offline pronunciation completed.');
      } finally {
        await pronunciation.stop();
      }
    },
    skip: !Platform.isAndroid,
  );
}
