import 'package:material_ui/material_ui.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../shared/widgets/press_surface.dart';

class HomeActions extends StatelessWidget {
  const HomeActions({required this.onAdd, required this.onScan, super.key});

  final VoidCallback onAdd;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final add = _QuickAction(
      label: strings.addWord,
      icon: Icons.add_rounded,
      background: colors.secondaryContainer,
      accent: colors.secondary,
      iconColor: colors.onSecondary,
      foreground: colors.onSecondaryContainer,
      onPressed: onAdd,
    );
    final scan = _QuickAction(
      label: strings.scanText,
      icon: Icons.document_scanner_outlined,
      background: colors.tertiaryContainer,
      accent: colors.primary,
      iconColor: colors.onPrimary,
      foreground: colors.onTertiaryContainer,
      onPressed: onScan,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        if (constraints.maxWidth < 130 + 142 * scale) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              add,
              const SizedBox(height: AppSpace.sm),
              scan,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: add),
            const SizedBox(width: AppSpace.md),
            Expanded(child: scan),
          ],
        );
      },
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.label,
    required this.icon,
    required this.background,
    required this.accent,
    required this.iconColor,
    required this.foreground,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color accent;
  final Color iconColor;
  final Color foreground;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => PressSurface(
    onPressed: onPressed,
    shape: const RoundedRectangleBorder(borderRadius: AppShape.quickAction),
    color: background,
    child: Padding(
      padding: const EdgeInsets.all(AppSpace.md),
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: accent,
              borderRadius: AppShape.primaryAction,
            ),
            child: SizedBox.square(
              dimension: 36,
              child: Icon(icon, color: iconColor, size: 21),
            ),
          ),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: foreground),
            ),
          ),
          Icon(Icons.arrow_outward_rounded, color: foreground, size: 15),
        ],
      ),
    ),
  );
}
