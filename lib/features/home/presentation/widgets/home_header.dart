import 'package:material_ui/material_ui.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../shared/widgets/press_surface.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.name,
    required this.onNotifications,
    required this.onProfile,
    super.key,
  });

  final String name;
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = AppPalette.of(context);
    final identity = Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: palette.strongAccent,
            borderRadius: const BorderRadiusDirectional.only(
              topStart: Radius.circular(13),
              topEnd: Radius.circular(13),
              bottomStart: Radius.circular(13),
              bottomEnd: Radius.circular(5),
            ),
          ),
          child: SizedBox.square(
            dimension: 36,
            child: Icon(
              Icons.auto_stories_rounded,
              size: 21,
              color: palette.onStrongAccent,
            ),
          ),
        ),
        const SizedBox(width: AppSpace.sm),
        Flexible(
          child: Text(strings.appName, style: theme.textTheme.titleLarge),
        ),
      ],
    );
    final controls = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        PressSurface(
          tooltip: strings.notifications,
          onPressed: onNotifications,
          shape: CircleBorder(side: BorderSide(color: colors.outlineVariant)),
          color: colors.surface,
          child: Icon(
            Icons.notifications_none_rounded,
            color: colors.onSurface,
            size: 23,
          ),
        ),
        const SizedBox(width: AppSpace.sm),
        PressSurface(
          tooltip: strings.profile,
          onPressed: onProfile,
          shape: const CircleBorder(),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: ExcludeSemantics(
              child: CircleAvatar(
                radius: 21,
                backgroundColor: colors.secondary,
                foregroundColor: colors.onSecondary,
                child: Text(
                  name.characters.firstOrNull ?? '',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.onSecondary,
                  ),
                  textScaler: TextScaler.noScaling,
                ),
              ),
            ),
          ),
        ),
      ],
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(22) / 22;
        if (constraints.maxWidth < 154 + 110 * scale) {
          return Column(
            children: [
              identity,
              Align(alignment: AlignmentDirectional.centerEnd, child: controls),
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: identity),
            controls,
          ],
        );
      },
    );
  }
}
