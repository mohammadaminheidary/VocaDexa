import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/app_tokens.dart';

class HomeStatistics extends StatelessWidget {
  const HomeStatistics({
    required this.total,
    required this.mastered,
    required this.streak,
    super.key,
  });

  final int total;
  final int mastered;
  final int streak;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final palette = AppPalette.of(context);
    final number = NumberFormat.decimalPattern(strings.localeName);
    final metrics = [
      _Statistic(
        label: strings.totalWords,
        value: number.format(total),
        icon: Icons.layers_outlined,
        color: palette.progressFill,
      ),
      _Statistic(
        label: strings.mastered,
        value: number.format(mastered),
        icon: Icons.verified_outlined,
        color: palette.coolAccent,
      ),
      _Statistic(
        label: strings.dayStreak,
        value: number.format(streak),
        icon: Icons.local_fire_department_outlined,
        color: palette.warmAccent,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(12) / 12;
        final stacked = constraints.maxWidth < 240 * scale;
        return Flex(
          direction: stacked ? Axis.vertical : Axis.horizontal,
          children: [
            for (final (index, metric) in metrics.indexed) ...[
              if (index > 0)
                if (stacked)
                  const Divider(height: AppSpace.lg)
                else
                  const SizedBox(height: 30, child: VerticalDivider(width: 1)),
              if (stacked)
                metric.buildLine(context)
              else
                Expanded(child: metric),
            ],
          ],
        );
      },
    );
  }
}

class _Statistic extends StatelessWidget {
  const _Statistic({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  Widget buildLine(BuildContext context) {
    final theme = Theme.of(context);
    return MergeSemantics(
      child: Row(
        children: [
          Icon(icon, color: color, size: 19),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: AppSpace.md),
          Text(value, style: theme.textTheme.headlineSmall),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.xs),
        child: Column(
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              children: [
                Icon(icon, color: color, size: 19),
                Text(
                  value,
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            const SizedBox(height: AppSpace.xs),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
