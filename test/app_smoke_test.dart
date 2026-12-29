import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vocadexa/app/app.dart';

void main() {
  const app = ProviderScope(child: VocaDexaApp());

  testWidgets('Home shows the mock review, goal, statistics and suggestions', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(app);
    await tester.pumpAndSettle();

    for (final label in [
      'VocaDexa',
      'Hey, Alex!',
      'Daily review',
      '24 words to review',
      'Start review',
      'Daily progress',
      '12 / 20 words',
      '248',
      '86',
      '7',
      'Add word',
      'Scan text',
      'Recommended for you',
      'luminous',
      '/ˈluː.mɪ.nəs/',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    for (final icon in [
      Icons.home_rounded,
      Icons.menu_book_rounded,
      Icons.center_focus_weak_rounded,
      Icons.bolt_rounded,
      Icons.bar_chart_rounded,
    ]) {
      expect(find.byIcon(icon).hitTestable(), findsOneWidget);
    }
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Start review'));
    await tester.pumpAndSettle();
    expect(find.text('Start review · Coming soon'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu_book_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Words · Coming soon'), findsOneWidget);
    expect(find.text('Hey, Alex!'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Scan text'));
    await tester.pumpAndSettle();
    expect(find.text('Scan text · Coming soon'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    final addSuggestion = find.byTooltip('Add breeze');
    await tester.ensureVisible(addSuggestion);
    await tester.pumpAndSettle();
    await tester.tap(addSuggestion);
    await tester.pumpAndSettle();
    expect(find.text('breeze selected for this preview.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Compact dark Home scrolls at large text size with reduced motion',
    (tester) async {
      tester.view.physicalSize = const Size(320, 620);
      tester.view.devicePixelRatio = 1;
      final dispatcher = tester.platformDispatcher;
      dispatcher.platformBrightnessTestValue = Brightness.dark;
      dispatcher.textScaleFactorTestValue = 2;
      dispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(dispatcher.clearPlatformBrightnessTestValue);
      addTearDown(dispatcher.clearTextScaleFactorTestValue);
      addTearDown(dispatcher.clearAccessibilityFeaturesTestValue);

      await tester.pumpWidget(app);
      await tester.pumpAndSettle();

      final scaffold = tester.element(find.byType(Scaffold));
      expect(Theme.of(scaffold).brightness, Brightness.dark);
      expect(find.text('Start review'), findsOneWidget);
      expect(find.byTooltip('Practice').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);

      final addSuggestion = find.byTooltip('Add breeze');
      await tester.ensureVisible(addSuggestion);
      await tester.pumpAndSettle();
      expect(addSuggestion.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Home'));
      await tester.pumpAndSettle();
      expect(find.text('Hey, Alex!').hitTestable(), findsOneWidget);
    },
  );
}
