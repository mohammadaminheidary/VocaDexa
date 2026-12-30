import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../app/localization/generated/app_localizations.dart';
import '../../../app/theme/app_tokens.dart';
import 'home_view_model.dart';
import 'widgets/daily_progress.dart';
import 'widgets/daily_review.dart';
import 'widgets/home_actions.dart';
import 'widgets/home_header.dart';
import 'widgets/home_navigation.dart';
import 'widgets/home_recommendations.dart';
import 'widgets/home_statistics.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _showFeedback(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
        snackBarAnimationStyle: MediaQuery.disableAnimationsOf(context)
            ? AnimationStyle.noAnimation
            : null,
      );
  }

  void _preview(String feature) =>
      _showFeedback(AppLocalizations.of(context)!.comingSoon(feature));

  void _scrollToTop() {
    if (MediaQuery.disableAnimationsOf(context)) {
      _scroll.jumpTo(0);
    } else {
      _scroll.animateTo(
        0,
        duration: AppMotion.entrance,
        curve: AppMotion.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final home = ref.watch(homeViewModelProvider);
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final brightness = dark ? Brightness.light : Brightness.dark;
    final systemStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: brightness,
      statusBarBrightness: theme.brightness,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: brightness,
      systemNavigationBarContrastEnforced: false,
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemStyle,
      child: Scaffold(
        extendBody: true,
        bottomNavigationBar: HomeNavigation(
          onHome: _scrollToTop,
          onPreview: _preview,
        ),
        body: SafeArea(
          bottom: false,
          child: Builder(
            builder: (context) {
              final bottomInset = MediaQuery.paddingOf(context).bottom;
              return LayoutBuilder(
                builder: (context, constraints) {
                  final wide =
                      constraints.maxWidth >= 800 &&
                      MediaQuery.textScalerOf(context).scale(14) <= 19;
                  final side = constraints.maxWidth < 360
                      ? AppSpace.lg
                      : AppSpace.xl;
                  return SingleChildScrollView(
                    controller: _scroll,
                    padding: EdgeInsets.fromLTRB(
                      side,
                      AppSpace.md,
                      side,
                      bottomInset + AppSpace.lg,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: wide ? 960 : 520),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: AppMotion.duration(
                            context,
                            AppMotion.entrance,
                          ),
                          curve: AppMotion.easeOut,
                          builder: (context, value, child) => Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, (1 - value) * 9),
                              child: child,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              HomeHeader(
                                name: home.name,
                                onNotifications: () =>
                                    _preview(strings.notifications),
                                onProfile: () => _preview(strings.profile),
                              ),
                              const SizedBox(height: AppSpace.lg),
                              Semantics(
                                header: true,
                                child: Text(
                                  strings.greeting(home.name),
                                  style: theme.textTheme.displaySmall,
                                ),
                              ),
                              const SizedBox(height: AppSpace.lg),
                              _HomeSections(
                                wide: wide,
                                overview: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    DailyReview(
                                      count: home.reviewCount,
                                      onStart: () =>
                                          _preview(strings.startReview),
                                    ),
                                    const SizedBox(height: AppSpace.xl),
                                    DailyProgress(
                                      completed: home.wordsToday,
                                      goal: home.dailyGoal,
                                      progress: home.progress,
                                    ),
                                    const SizedBox(height: AppSpace.lg),
                                    HomeStatistics(
                                      total: home.totalWords,
                                      mastered: home.masteredWords,
                                      streak: home.streakDays,
                                    ),
                                  ],
                                ),
                                actions: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    HomeActions(
                                      onAdd: () => context.pushNamed('addWord'),
                                      onScan: () => _preview(strings.scanText),
                                    ),
                                    const SizedBox(height: AppSpace.xl),
                                    HomeRecommendations(
                                      words: home.recommendations,
                                      onAdd: (word) => _showFeedback(
                                        strings.suggestionSelected(word.word),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HomeSections extends StatelessWidget {
  const _HomeSections({
    required this.wide,
    required this.overview,
    required this.actions,
  });

  final bool wide;
  final Widget overview;
  final Widget actions;

  @override
  Widget build(BuildContext context) => Flex(
    direction: wide ? Axis.horizontal : Axis.vertical,
    crossAxisAlignment: wide
        ? CrossAxisAlignment.start
        : CrossAxisAlignment.stretch,
    children: [
      if (wide) Expanded(flex: 6, child: overview) else overview,
      const SizedBox(width: AppSpace.xxl, height: AppSpace.xl),
      if (wide) Expanded(flex: 5, child: actions) else actions,
    ],
  );
}
