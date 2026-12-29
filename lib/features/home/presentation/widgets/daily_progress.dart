import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/app_tokens.dart';

class DailyProgress extends StatelessWidget {
  const DailyProgress({
    required this.completed,
    required this.goal,
    required this.progress,
    super.key,
  });

  final int completed;
  final int goal;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final palette = AppPalette.of(context);
    final count = strings.progressCount(completed, goal);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpace.md,
            runSpacing: AppSpace.xs,
            children: [
              Semantics(
                header: true,
                child: Text(
                  strings.dailyProgress,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              Text(
                count,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.md),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: AppMotion.duration(context, AppMotion.revealProgress),
          curve: AppMotion.easeOut,
          builder: (context, value, _) => SizedBox(
            height: 20,
            width: double.infinity,
            child: CustomPaint(
              painter: _ProgressPainter(
                value: value,
                track: palette.progressTrack,
                fill: palette.progressFill,
                direction: Directionality.of(context),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgressPainter extends CustomPainter {
  const _ProgressPainter({
    required this.value,
    required this.track,
    required this.fill,
    required this.direction,
  });

  final double value;
  final Color track;
  final Color fill;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 7.0;
    final width = size.width - stroke;
    if (width <= 0) return;
    final waves = math.max(1, (width / 53).round());
    final step = width / (waves * 2);
    final middle = size.height / 2;
    final path = Path()..moveTo(stroke / 2, middle);
    for (var segment = 0; segment < waves * 2; segment++) {
      final x = stroke / 2 + segment * step;
      final y = middle + (segment.isEven ? -5 : 5);
      path.cubicTo(x + step / 3, y, x + step * 2 / 3, y, x + step, middle);
    }
    final brush = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke;
    canvas.save();
    if (direction == TextDirection.rtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    canvas.drawPath(path, brush);
    if (value > 0) {
      final metric = path.computeMetrics().first;
      canvas.drawPath(
        metric.extractPath(0, metric.length * value),
        brush..color = fill,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ProgressPainter oldDelegate) =>
      oldDelegate.value != value ||
      oldDelegate.track != track ||
      oldDelegate.fill != fill ||
      oldDelegate.direction != direction;
}
