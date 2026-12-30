import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vocadexa/app/app.dart';
import 'package:vocadexa/app/providers/database_providers.dart';
import 'package:vocadexa/app/providers/word_entry_providers.dart';
import 'package:vocadexa/core/database/app_database.dart';
import 'package:vocadexa/features/speech/domain/speech_capture.dart';
import 'package:vocadexa/features/vocabulary/presentation/add_word_view_model.dart';
import 'package:vocadexa/features/vocabulary/presentation/word_entry_audio.dart';

Finder field(EntryField target) => find.byWidgetPredicate(
  (widget) => widget is TextField && widget.key == ValueKey(target),
);
const fa = (kind: EntryFieldKind.persian, meaningId: 0);
const en = (kind: EntryFieldKind.definition, meaningId: 0);

class DeniedCapture implements SpeechCaptureSource {
  @override
  bool get isDemo => false;

  @override
  Future<SpeechCapture> start() async =>
      throw const SpeechException(SpeechFailure.permissionDenied);
}

void main() {
  late AppDatabase db;

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
  }

  Future<void> open(
    WidgetTester tester, {
    SpeechCaptureSource? capture,
    bool accessible = false,
  }) async {
    tester.view.physicalSize = accessible
        ? const Size(320, 620)
        : const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    if (accessible) {
      final dispatcher = tester.platformDispatcher;
      dispatcher.platformBrightnessTestValue = Brightness.dark;
      dispatcher.textScaleFactorTestValue = 2;
      dispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(dispatcher.clearPlatformBrightnessTestValue);
      addTearDown(dispatcher.clearTextScaleFactorTestValue);
      addTearDown(dispatcher.clearAccessibilityFeaturesTestValue);
    }
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          if (capture != null) speechCaptureProvider.overrideWithValue(capture),
        ],
        child: const VocaDexaApp(),
      ),
    );
    await tester.pumpAndSettle();
    final add = find.text('Add word');
    await tester.ensureVisible(add);
    await tester.pumpAndSettle();
    await tester.tap(add);
    await tester.pump();
    await settle(tester);
    expect(find.text('Add new word'), findsOneWidget);
    expect(find.byTooltip('Practice'), findsNothing);
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.initialize();
  });

  testWidgets(
    'required inputs, meaning add/remove, directions and dirty back navigation',
    (tester) async {
      await open(tester);
      await tester.tap(find.text('Save word'));
      await tester.pumpAndSettle();
      expect(find.text('Enter an English word.'), findsOneWidget);
      expect(
        find.text('Enter a Persian meaning or an English definition.'),
        findsOneWidget,
      );

      expect(
        tester.widget<TextField>(field(wordField)).textDirection,
        TextDirection.ltr,
      );
      expect(
        tester.widget<TextField>(field(fa)).textDirection,
        TextDirection.rtl,
      );
      expect(
        tester.widget<TextField>(field(en)).textDirection,
        TextDirection.ltr,
      );
      await tester.enterText(field(wordField), 'Breeze');
      tester.testTextInput.hide();
      final addMeaning = find.text('Add another meaning');
      await tester.ensureVisible(addMeaning);
      await tester.tap(addMeaning);
      await tester.pumpAndSettle();
      expect(find.text('Meaning 2'), findsOneWidget);
      final remove = find.byTooltip('Remove meaning 2');
      await tester.ensureVisible(remove);
      await tester.tap(remove);
      await tester.pumpAndSettle();
      expect(find.text('Meaning 2'), findsNothing);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);
      await tester.tap(find.text('Keep editing'));
      await tester.pumpAndSettle();
      expect(find.text('Breeze'), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.text('Add new word'), findsNothing);
    },
  );

  testWidgets('creates a collection, saves and displays duplicate status', (
    tester,
  ) async {
    await open(tester);
    await tester.enterText(field(wordField), 'Breeze');
    await tester.enterText(field(fa), 'نسیم');
    final picker = find.text('Choose collections');
    await tester.ensureVisible(picker);
    await tester.tap(picker);
    await settle(tester);
    await tester.tap(find.text('Create collection'));
    await tester.pumpAndSettle();
    final name = find.widgetWithText(TextField, 'Collection name');
    await tester.ensureVisible(name);
    await tester.enterText(name, 'Weather');
    final create = find.text('Create collection');
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(CheckboxListTile, 'Weather'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(InputChip, 'Weather'), findsOneWidget);

    await tester.tap(find.text('Save word'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await settle(tester);
    expect(find.text('Word saved'), findsOneWidget);
    final cards = await tester.runAsync(() => db.select(db.cards).get());
    expect(cards, hasLength(1));

    final add = find.text('Add word');
    await tester.ensureVisible(add);
    await tester.tap(add);
    await settle(tester);
    await tester.enterText(field(wordField), ' ＢＲＥＥＺＥ ');
    await tester.enterText(field(fa), 'نسيم');
    await tester.pump(const Duration(milliseconds: 220));
    await settle(tester);
    expect(find.text('This word already has these meanings.'), findsOneWidget);
  });

  testWidgets('streams partials, preserves existing text and supports cancel', (
    tester,
  ) async {
    await open(tester);
    await tester.enterText(field(wordField), 'a');
    await tester.tap(find.byTooltip('Start dictation for English word'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump();
    expect(find.text('a br'), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(
            find.byWidgetPredicate(
              (widget) =>
                  widget is IconButton &&
                  widget.tooltip == 'Play American pronunciation',
            ),
          )
          .onPressed,
      isNull,
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    expect(find.text('a breeze'), findsOneWidget);
    await tester.tap(find.byTooltip('Stop dictation'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('a breeze'), findsOneWidget);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold)),
    );
    expect(container.read(wordEntryAudioProvider).phase, WordAudioPhase.idle);

    await tester.tap(find.byTooltip('Start dictation for English word'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump();
    expect(find.text('a breeze br'), findsOneWidget);
    await tester.tap(find.byTooltip('Cancel dictation'));
    await tester.pumpAndSettle();
    expect(find.text('a breeze'), findsOneWidget);
  });

  testWidgets(
    'reports permission denial and stays usable in dark at 200% text',
    (tester) async {
      await open(tester, capture: DeniedCapture(), accessible: true);
      final mic = find.byTooltip('Start dictation for English word');
      await tester.ensureVisible(mic);
      await tester.tap(mic);
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Microphone access was denied. You can still type in this field.',
        ),
        findsOneWidget,
      );
      await tester.enterText(field(wordField), 'Breeze');
      expect(find.text('Breeze'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
