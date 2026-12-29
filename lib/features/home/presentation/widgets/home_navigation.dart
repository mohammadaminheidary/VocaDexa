import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/app_tokens.dart';

class HomeNavigation extends StatelessWidget {
  const HomeNavigation({
    required this.onHome,
    required this.onPreview,
    super.key,
  });

  final VoidCallback onHome;
  final ValueChanged<String> onPreview;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final palette = AppPalette.of(context);
    final destinations = [
      (strings.home, Icons.home_rounded),
      (strings.words, Icons.menu_book_rounded),
      (strings.scan, Icons.center_focus_weak_rounded),
      (strings.practice, Icons.bolt_rounded),
      (strings.progress, Icons.bar_chart_rounded),
    ];
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpace.sm),
        child: Align(
          alignment: Alignment.bottomCenter,
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: AppShape.dock,
                boxShadow: [
                  BoxShadow(
                    color: palette.dockShadow,
                    blurRadius: 17,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: AppShape.dock,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surface.withValues(alpha: 0.94),
                      borderRadius: AppShape.dock,
                      border: Border.all(color: palette.dockBorder),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 5,
                      ),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final labelSpace =
                              constraints.maxWidth / destinations.length -
                              AppSpace.xs;
                          final painter = TextPainter(
                            maxLines: 1,
                            textDirection: Directionality.of(context),
                            textScaler: MediaQuery.textScalerOf(context),
                          );
                          final style = Theme.of(context).textTheme.labelSmall;
                          final showLabels = destinations.every((destination) {
                            painter.text = TextSpan(
                              text: destination.$1,
                              style: style,
                            );
                            painter.layout();
                            return painter.width <= labelSpace;
                          });
                          painter.dispose();
                          return Row(
                            children: [
                              for (final (index, (label, icon))
                                  in destinations.indexed)
                                Expanded(
                                  child: _Destination(
                                    label: label,
                                    icon: icon,
                                    showLabel: showLabels,
                                    selected: index == 0,
                                    onPressed: index == 0
                                        ? onHome
                                        : () => onPreview(label),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Destination extends StatefulWidget {
  const _Destination({
    required this.label,
    required this.icon,
    required this.showLabel,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool showLabel;
  final bool selected;
  final VoidCallback onPressed;

  @override
  State<_Destination> createState() => _DestinationState();
}

class _DestinationState extends State<_Destination> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final motion = AppMotion.duration(context, AppMotion.selection);
    final accent = widget.selected
        ? AppPalette.of(context).strongAccent
        : colors.onSurfaceVariant;
    final button = Semantics(
      button: true,
      selected: widget.selected,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: AppShape.dock,
          splashFactory: motion == Duration.zero
              ? NoSplash.splashFactory
              : null,
          onTap: widget.onPressed,
          onHighlightChanged: (pressed) => setState(() => _pressed = pressed),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: widget.showLabel ? AppSpace.xs : 9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: motion,
                  curve: AppMotion.easeOut,
                  width: _pressed ? 43 : 51,
                  height: 30,
                  decoration: BoxDecoration(
                    color: widget.selected || _pressed
                        ? colors.primaryContainer
                        : Colors.transparent,
                    borderRadius: AppShape.pill,
                  ),
                  child: Icon(
                    widget.icon,
                    color: widget.selected ? colors.onPrimaryContainer : accent,
                    size: 21,
                  ),
                ),
                if (widget.showLabel) ...[
                  const SizedBox(height: 2),
                  Text(
                    widget.label,
                    style: theme.textTheme.labelSmall?.copyWith(color: accent),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return widget.showLabel
        ? button
        : Tooltip(message: widget.label, child: button);
  }
}
