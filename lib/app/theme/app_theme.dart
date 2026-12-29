import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';

abstract final class AppTheme {
  static final light = _build(dark: false);
  static final dark = _build(dark: true);

  static ThemeData _build({required bool dark}) {
    final background = dark ? const Color(0xFF111D30) : const Color(0xFFF9F5EB);
    final primary = dark ? const Color(0xFFA7E8BE) : const Color(0xFF89AA60);
    final container = dark ? const Color(0xFF20677B) : const Color(0xFFE1EAC8);
    final surface = dark ? const Color(0xFF1B2C40) : const Color(0xFFFFFCF5);
    final text = dark ? const Color(0xFFF5F7FA) : const Color(0xFF243B19);
    final muted = dark ? const Color(0xFFB6C4D1) : const Color(0xFF68705F);
    const yellow = Color(0xFFF8D96D);
    const deepGreen = Color(0xFF243B19);
    const paper = Color(0xFFFFFCF5);
    final outline = dark ? const Color(0xFF35485E) : const Color(0xFFDCDDD0);
    final ink = dark ? primary : deepGreen;
    final warmTone = dark ? const Color(0xFF463C2A) : const Color(0xFFF6E8BC);
    final coolTone = dark ? const Color(0xFF213D46) : const Color(0xFFE5EDDB);
    final brightness = dark ? Brightness.dark : Brightness.light;
    final scheme =
        ColorScheme.fromSeed(
          seedColor: primary,
          brightness: brightness,
        ).copyWith(
          primary: primary,
          onPrimary: deepGreen,
          primaryContainer: container,
          onPrimaryContainer: text,
          secondary: yellow,
          onSecondary: deepGreen,
          secondaryContainer: warmTone,
          onSecondaryContainer: dark ? yellow : deepGreen,
          tertiaryContainer: coolTone,
          onTertiaryContainer: dark ? primary : deepGreen,
          surface: surface,
          onSurface: text,
          onSurfaceVariant: muted,
          outlineVariant: outline,
          inverseSurface: dark ? paper : deepGreen,
          onInverseSurface: dark ? deepGreen : paper,
        );
    final typography = ThemeData(brightness: brightness).textTheme
        .apply(bodyColor: text, displayColor: text);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      textTheme: typography.copyWith(
        displaySmall: _display(43, 760, 1.02, -1.8),
        headlineMedium: _display(33, 745, 1.02, -0.95),
        headlineSmall: _display(25, 735, 1.10, -0.65),
        titleLarge: _display(22, 700, 1.10, -0.45),
        titleMedium: typography.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        labelLarge: typography.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        labelSmall: typography.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerTheme: DividerThemeData(color: outline, thickness: 1, space: 1),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        shape: const RoundedRectangleBorder(borderRadius: AppShape.dock),
      ),
      extensions: [
        AppPalette(
          strongAccent: ink,
          onStrongAccent: dark ? deepGreen : paper,
          progressFill: dark ? primary : const Color(0xFF61853E),
          progressTrack: dark
              ? const Color(0xFF33465B)
              : const Color(0xFFDFE6D5),
          warmAccent: dark ? yellow : const Color(0xFF8C591E),
          coolAccent: dark ? const Color(0xFF93D9DF) : const Color(0xFF3D7061),
          flashcardPaper: paper,
          flashcardInk: deepGreen,
          flashcardRear: dark
              ? const Color(0xFF94CBB4)
              : const Color(0xFFABC47D),
          flashcardMiddle: dark
              ? const Color(0xFF73B8C2)
              : const Color(0xFFC9D9A7),
          dockBorder: dark ? const Color(0xFF526378) : const Color(0xFFFFFFFF),
          dockShadow: dark ? const Color(0x44101622) : const Color(0x21243B19),
        ),
      ],
    );
  }

  static TextStyle _display(
    double size,
    double weight,
    double height,
    double spacing,
  ) => TextStyle(
    fontFamily: 'Bricolage Grotesque',
    fontSize: size,
    fontVariations: [FontVariation.weight(weight)],
    height: height,
    letterSpacing: spacing,
  );
}

class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.strongAccent,
    required this.onStrongAccent,
    required this.progressFill,
    required this.progressTrack,
    required this.warmAccent,
    required this.coolAccent,
    required this.flashcardPaper,
    required this.flashcardInk,
    required this.flashcardRear,
    required this.flashcardMiddle,
    required this.dockBorder,
    required this.dockShadow,
  });

  static AppPalette of(BuildContext context) =>
      Theme.of(context).extension<AppPalette>()!;

  final Color strongAccent;
  final Color onStrongAccent;
  final Color progressFill;
  final Color progressTrack;
  final Color warmAccent;
  final Color coolAccent;
  final Color flashcardPaper;
  final Color flashcardInk;
  final Color flashcardRear;
  final Color flashcardMiddle;
  final Color dockBorder;
  final Color dockShadow;

  @override
  AppPalette copyWith({
    Color? strongAccent,
    Color? onStrongAccent,
    Color? progressFill,
    Color? progressTrack,
    Color? warmAccent,
    Color? coolAccent,
    Color? flashcardPaper,
    Color? flashcardInk,
    Color? flashcardRear,
    Color? flashcardMiddle,
    Color? dockBorder,
    Color? dockShadow,
  }) => AppPalette(
    strongAccent: strongAccent ?? this.strongAccent,
    onStrongAccent: onStrongAccent ?? this.onStrongAccent,
    progressFill: progressFill ?? this.progressFill,
    progressTrack: progressTrack ?? this.progressTrack,
    warmAccent: warmAccent ?? this.warmAccent,
    coolAccent: coolAccent ?? this.coolAccent,
    flashcardPaper: flashcardPaper ?? this.flashcardPaper,
    flashcardInk: flashcardInk ?? this.flashcardInk,
    flashcardRear: flashcardRear ?? this.flashcardRear,
    flashcardMiddle: flashcardMiddle ?? this.flashcardMiddle,
    dockBorder: dockBorder ?? this.dockBorder,
    dockShadow: dockShadow ?? this.dockShadow,
  );

  @override
  AppPalette lerp(covariant AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      strongAccent: Color.lerp(strongAccent, other.strongAccent, t)!,
      onStrongAccent: Color.lerp(onStrongAccent, other.onStrongAccent, t)!,
      progressFill: Color.lerp(progressFill, other.progressFill, t)!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
      warmAccent: Color.lerp(warmAccent, other.warmAccent, t)!,
      coolAccent: Color.lerp(coolAccent, other.coolAccent, t)!,
      flashcardPaper: Color.lerp(flashcardPaper, other.flashcardPaper, t)!,
      flashcardInk: Color.lerp(flashcardInk, other.flashcardInk, t)!,
      flashcardRear: Color.lerp(flashcardRear, other.flashcardRear, t)!,
      flashcardMiddle: Color.lerp(flashcardMiddle, other.flashcardMiddle, t)!,
      dockBorder: Color.lerp(dockBorder, other.dockBorder, t)!,
      dockShadow: Color.lerp(dockShadow, other.dockShadow, t)!,
    );
  }
}
