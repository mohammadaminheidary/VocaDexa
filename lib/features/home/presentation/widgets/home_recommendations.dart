import 'package:material_ui/material_ui.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../shared/widgets/press_surface.dart';
import '../home_view_model.dart';

class HomeRecommendations extends StatelessWidget {
  const HomeRecommendations({
    required this.words,
    required this.onAdd,
    super.key,
  });

  final List<WordSuggestion> words;
  final ValueChanged<WordSuggestion> onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strings = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            strings.recommendations,
            style: theme.textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        for (final word in words) ...[
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: AppSpace.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(word.word, style: theme.textTheme.titleMedium),
                        Text(
                          word.pronunciation,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                PressSurface(
                  tooltip: strings.addSuggestion(word.word),
                  onPressed: () => onAdd(word),
                  shape: const CircleBorder(),
                  child: Center(
                    widthFactor: 1,
                    heightFactor: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.tertiaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: SizedBox.square(
                        dimension: 36,
                        child: Icon(
                          Icons.add_rounded,
                          color: theme.colorScheme.onTertiaryContainer,
                          size: 21,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
