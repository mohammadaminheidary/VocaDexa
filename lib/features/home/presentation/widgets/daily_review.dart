import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../shared/widgets/press_surface.dart';

class DailyReview extends StatelessWidget {
  const DailyReview({required this.count, required this.onStart, super.key});

  final int count;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = AppPalette.of(context);
    final textColor = colors.onPrimaryContainer;
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          child: Text(
            strings.dailyReview,
            style: theme.textTheme.labelLarge?.copyWith(color: textColor),
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: scale > 1.35 ? double.infinity : 158 * scale,
          ),
          child: Text(
            strings.reviewDue(count),
            style: theme.textTheme.headlineMedium?.copyWith(color: textColor),
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        PressSurface(
          onPressed: onStart,
          color: palette.strongAccent,
          shape: const RoundedRectangleBorder(
            borderRadius: AppShape.primaryAction,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.md),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    strings.startReview,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: palette.onStrongAccent,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpace.sm),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: palette.onStrongAccent,
                ),
              ],
            ),
          ),
        ),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: AppShape.hero,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 208),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(22, 22, 14, 22),
          child: LayoutBuilder(
            builder: (context, constraints) {
              const illustration = _FlashcardIllustration();
              if (constraints.maxWidth < 220 || scale > 1.35) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    content,
                    const Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: SizedBox(width: 128, child: illustration),
                    ),
                  ],
                );
              }
              final width = (constraints.maxWidth * 0.46).clamp(88.0, 190.0);
              return Row(
                children: [
                  Expanded(child: content),
                  SizedBox(width: width, child: illustration),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FlashcardIllustration extends StatelessWidget {
  const _FlashcardIllustration();

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 1,
    child: RepaintBoundary(
      child: CustomPaint(
        painter: _FlashcardPainter(
          palette: AppPalette.of(context),
          spark: Theme.of(context).colorScheme.secondary,
          lettering: Theme.of(context).textTheme.displaySmall!,
        ),
      ),
    ),
  );
}

class _FlashcardPainter extends CustomPainter {
  const _FlashcardPainter({
    required this.palette,
    required this.spark,
    required this.lettering,
  });

  final AppPalette palette;
  final Color spark;
  final TextStyle lettering;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 160);
    final ink = palette.flashcardInk;
    final fill = Paint();
    final orbit = Path()
      ..moveTo(14, 105)
      ..cubicTo(-1, 76, 16, 48, 39, 40)
      ..moveTo(127, 112)
      ..cubicTo(118, 135, 96, 146, 73, 146);
    canvas.drawPath(
      orbit,
      Paint()
        ..color = palette.strongAccent.withValues(alpha: 0.35)
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 1.6
        ..style = PaintingStyle.stroke,
    );

    _card(canvas, const Offset(94, 81), 0.34, palette.flashcardRear);
    _card(canvas, const Offset(80, 77), 0.06, palette.flashcardMiddle);

    canvas.save();
    canvas.translate(69, 81);
    canvas.rotate(-0.24);
    _card(canvas, Offset.zero, 0, palette.flashcardPaper);
    final letters = TextPainter(
      text: TextSpan(
        text: 'Aa',
        style: lettering.copyWith(fontSize: 42, color: ink),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    letters.paint(canvas, Offset(-letters.width / 2, -27));
    letters.dispose();
    fill.color = ink.withValues(alpha: 0.32);
    canvas.drawRRect(
      RRect.fromLTRBR(-23, 25, 21, 28, const Radius.circular(2)),
      fill,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(-23, 33, 5, 36, const Radius.circular(2)),
      fill,
    );
    canvas.restore();

    fill.color = spark;
    canvas.drawPath(_sparkle(const Offset(129, 35), 16), fill);
    canvas.drawPath(_sparkle(const Offset(23, 115), 10), fill);
    fill.color = palette.strongAccent;
    canvas.drawCircle(const Offset(144, 62), 2.6, fill);
    canvas.drawCircle(const Offset(42, 139), 2.2, fill);
    canvas.restore();
  }

  void _card(Canvas canvas, Offset center, double rotation, Color color) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    final card = RRect.fromLTRBR(-35, -47, 35, 47, const Radius.circular(11));
    canvas.drawRRect(
      card.shift(const Offset(0, 2.5)),
      Paint()..color = palette.flashcardInk.withValues(alpha: 0.16),
    );
    canvas.drawRRect(card, Paint()..color = color);
    canvas.drawRRect(
      card,
      Paint()
        ..color = palette.flashcardInk.withValues(alpha: 0.38)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.restore();
  }

  Path _sparkle(Offset center, double radius) {
    final path = Path()..moveTo(center.dx, center.dy - radius);
    for (var point = 0; point < 4; point++) {
      final angle = point * math.pi / 2;
      final controlAngle = angle - math.pi / 4;
      path.quadraticBezierTo(
        center.dx + math.cos(controlAngle) * radius * 0.22,
        center.dy + math.sin(controlAngle) * radius * 0.22,
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
    }
    return path..close();
  }

  @override
  bool shouldRepaint(_FlashcardPainter oldDelegate) =>
      oldDelegate.palette != palette ||
      oldDelegate.spark != spark ||
      oldDelegate.lettering != lettering;
}
