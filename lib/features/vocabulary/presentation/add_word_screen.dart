import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/localization/generated/app_localizations.dart';
import '../../../app/providers/word_entry_providers.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/theme/app_tokens.dart';
import '../domain/add_word.dart';
import 'add_word_view_model.dart';
import 'widgets/collection_picker.dart';
import 'widgets/word_entry_field.dart';
import 'word_entry_audio.dart';

class AddWordScreen extends ConsumerStatefulWidget {
  const AddWordScreen({super.key});

  static const routeName = 'addWord';

  @override
  ConsumerState<AddWordScreen> createState() => _AddWordScreenState();
}

class _AddWordScreenState extends ConsumerState<AddWordScreen>
    with WidgetsBindingObserver {
  final _wordFocus = FocusNode();
  final _wordSection = GlobalKey();
  final _meaningsSection = GlobalKey();
  var _noteLanguage = 'en';
  var _confirming = false;
  var _discarded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _wordFocus.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.hidden &&
        state != AppLifecycleState.paused &&
        state != AppLifecycleState.detached)
      return;
    final audio = ref.read(wordEntryAudioProvider.notifier);
    unawaited(audio.cancelDictation());
    unawaited(audio.stopPlayback());
  }

  Future<void> _confirmExit() async {
    final form = ref.read(addWordViewModelProvider);
    if (_confirming || form.phase != SavePhase.editing) return;
    _confirming = true;
    final strings = AppLocalizations.of(context)!;
    final actionColor = AppPalette.of(context).strongAccent;
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.discardTitle),
        content: Text(strings.discardMessage),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: actionColor),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(strings.keepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(strings.discardChanges),
          ),
        ],
      ),
    );
    _confirming = false;
    if (!mounted || discard != true) return;
    setState(() => _discarded = true);
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) context.pop();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final model = ref.read(addWordViewModelProvider.notifier);
    final saved = await model.save();
    if (!mounted) return;
    final form = ref.read(addWordViewModelProvider);
    if (!saved) {
      final key = switch (form.error) {
        SaveError.duplicate => _wordSection,
        _ =>
          !form.hasWord
              ? _wordSection
              : !form.hasMeaning
              ? _meaningsSection
              : null,
      };
      if (key?.currentContext case final section?) {
        await Scrollable.ensureVisible(
          section,
          alignment: .06,
          duration: AppMotion.duration(context, AppMotion.selection),
          curve: AppMotion.easeOut,
        );
        if (mounted && !form.hasWord) _wordFocus.requestFocus();
      }
      return;
    }

    final animation = AppMotion.duration(context, AppMotion.entrance);
    if (animation != Duration.zero) await Future<void>.delayed(animation);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    final strings = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final snackForeground = Theme.of(context).colorScheme.onInverseSurface;
    context.pop();
    messenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle_outline_rounded, color: snackForeground),
            const SizedBox(width: AppSpace.sm),
            Expanded(child: Text(strings.wordSaved)),
          ],
        ),
      ),
      snackBarAnimationStyle: animation == Duration.zero
          ? AnimationStyle.noAnimation
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final form = ref.watch(addWordViewModelProvider);
    final model = ref.read(addWordViewModelProvider.notifier);
    final audio = ref.watch(wordEntryAudioProvider);
    final media = ref.read(wordEntryAudioProvider.notifier);
    final demo = ref.watch(speechCaptureProvider).isDemo;
    final matches = ref.watch(wordMatchesProvider);
    final profile = ref.watch(wordEntryProfileProvider);
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final actionColor = AppPalette.of(context).strongAccent;
    final editing = form.phase == SavePhase.editing;
    final motion = AppMotion.duration(context, AppMotion.selection);
    final largeText = MediaQuery.textScalerOf(context).scale(24) >= 36;

    Widget field(
      EntryField target,
      String label, {
      TextDirection? direction,
      String? hint,
      String? error,
      FocusNode? focusNode,
      int lines = 1,
      Widget? trailing,
    }) => WordEntryField(
      key: ValueKey(target),
      field: target,
      value: form.text(target),
      label: label,
      direction: direction,
      hint: hint,
      error: error,
      focusNode: focusNode,
      minLines: lines,
      maxLines: lines == 1 ? 1 : 5,
      enabled: editing,
      audio: audio,
      demo: demo,
      trailing: trailing,
      onChanged: (text) {
        model.updateText(target, text);
        if (audio.field == target)
          unawaited(media.cancelDictation(keepText: true));
      },
      onMic: () {
        if (audio.field == target && audio.phase == WordAudioPhase.listening) {
          unawaited(media.stopDictation());
        } else {
          FocusScope.of(context).unfocus();
          unawaited(
            media.start(target, switch (target.kind) {
              EntryFieldKind.persian => 'fa',
              EntryFieldKind.note => _noteLanguage,
              _ => 'en',
            }),
          );
        }
      },
      onCancel: () => unawaited(media.cancelDictation()),
    );

    final voiceActive =
        audio.phase == WordAudioPhase.playing ||
        audio.phase == WordAudioPhase.preparing;
    final match = matches.asData?.value;
    final duplicate =
        form.error == SaveError.duplicate ||
        (match?.word != null &&
            form.hasMeaning &&
            match!.newMeanings(form.meanings).isEmpty);
    final matchMessage = switch (matches) {
      _ when !form.hasWord => null,
      _ when duplicate => strings.wordAlreadyHasMeaning,
      AsyncLoading() => strings.checkingSpelling,
      AsyncError() => strings.checkSpellingFailed,
      _ when match?.word != null => strings.wordHasExistingPart,
      _ when match?.hasOtherParts ?? false => strings.wordHasOtherPart,
      _ => strings.wordSpellingAvailable,
    };

    return PopScope(
      canPop: _discarded || (form.phase != SavePhase.saving && !form.dirty),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmExit());
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: largeText ? AppSpace.touchTarget * 2.5 : null,
          titleSpacing: AppSpace.sm,
          leading: BackButton(
            onPressed: editing ? () => Navigator.of(context).maybePop() : null,
          ),
          title: Text(
            strings.addNewWord,
            style: theme.textTheme.headlineSmall,
            maxLines: largeText ? 2 : 1,
            overflow: TextOverflow.ellipsis,
          ),
          scrolledUnderElevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSpace.md),
              child: IconButton.filledTonal(
                tooltip: form.favorite
                    ? strings.unfavoriteWord
                    : strings.favoriteWord,
                isSelected: form.favorite,
                onPressed: editing ? model.toggleFavorite : null,
                icon: AnimatedSwitcher(
                  duration: motion,
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    form.favorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    key: ValueKey(form.favorite),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          bottom: false,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.lg,
                  AppSpace.sm,
                  AppSpace.lg,
                  AppSpace.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DecoratedBox(
                      key: _wordSection,
                      decoration: BoxDecoration(
                        borderRadius: AppShape.hero,
                        gradient: LinearGradient(
                          begin: AlignmentDirectional.topStart,
                          end: AlignmentDirectional.bottomEnd,
                          colors: [
                            colors.secondaryContainer,
                            colors.primaryContainer,
                          ],
                        ),
                        border: Border.all(
                          color: colors.onSecondaryContainer.withValues(
                            alpha: .12,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpace.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            field(
                              wordField,
                              strings.englishWord,
                              direction: TextDirection.ltr,
                              hint: strings.wordHint,
                              error: form.validated && !form.hasWord
                                  ? strings.wordRequired
                                  : null,
                              focusNode: _wordFocus,
                              trailing: Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  end: AppSpace.xs,
                                ),
                                child: IconButton(
                                  tooltip: switch (audio.phase) {
                                    WordAudioPhase.preparing =>
                                      strings.loadingPronunciation,
                                    WordAudioPhase.playing =>
                                      strings.stopPronunciation,
                                    _ => strings.playPronunciation,
                                  },
                                  onPressed:
                                      editing &&
                                          form.hasWord &&
                                          (!audio.busy || voiceActive)
                                      ? () => voiceActive
                                            ? media.stopPlayback()
                                            : media.play(form.text(wordField))
                                      : null,
                                  icon: switch (audio.phase) {
                                    WordAudioPhase.preparing
                                        when motion == Duration.zero =>
                                      const Icon(Icons.hourglass_top_rounded),
                                    WordAudioPhase.preparing =>
                                      const SizedBox.square(
                                        dimension: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    WordAudioPhase.playing => const Icon(
                                      Icons.stop_rounded,
                                    ),
                                    _ => const Icon(Icons.volume_up_outlined),
                                  },
                                ),
                              ),
                            ),
                            EntryResize(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (demo)
                                    EntryMessage(
                                      strings.dictationDemo,
                                      icon: Icons.graphic_eq_rounded,
                                    ),
                                  if (matchMessage != null)
                                    EntryMessage(
                                      matchMessage,
                                      error: duplicate,
                                      icon: duplicate
                                          ? Icons.error_outline_rounded
                                          : match == null
                                          ? Icons.search_rounded
                                          : Icons.fact_check_outlined,
                                    ),
                                  if (audio.phase == WordAudioPhase.playing)
                                    EntryMessage(strings.playingPronunciation),
                                  if (audio.pronunciationError
                                      case final error?)
                                    EntryMessage(
                                      error ==
                                              PronunciationProblem
                                                  .voiceUnavailable
                                          ? strings.voiceUnavailable
                                          : strings.pronunciationFailed,
                                      error: true,
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpace.xl),
                    _SectionTitle(strings.partOfSpeech),
                    const SizedBox(height: AppSpace.sm),
                    Wrap(
                      spacing: AppSpace.sm,
                      children: [
                        for (final part in WordPartOfSpeech.values)
                          ChoiceChip(
                            label: Text(_partLabel(strings, part)),
                            selected: part == form.part,
                            onSelected: editing
                                ? (_) => model.selectPart(part)
                                : null,
                            showCheckmark: false,
                            shape: const RoundedRectangleBorder(
                              borderRadius: AppShape.pill,
                            ),
                            selectedColor: colors.secondaryContainer,
                            chipAnimationStyle: ChipAnimationStyle(
                              selectAnimation: AnimationStyle(
                                duration: motion,
                                reverseDuration: motion,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpace.xl),
                    _SectionTitle(strings.meanings, key: _meaningsSection),
                    if (form.validated && !form.hasMeaning)
                      EntryMessage(strings.meaningRequired, error: true),
                    const SizedBox(height: AppSpace.md),
                    EntryResize(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final (index, id) in form.meaningIds.indexed)
                            Padding(
                              key: ValueKey(id),
                              padding: const EdgeInsets.only(
                                bottom: AppSpace.md,
                              ),
                              child: _EntryPanel(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    if (form.meaningIds.length > 1)
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              strings.meaningNumber(index + 1),
                                              style: theme.textTheme.titleSmall,
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: strings.removeMeaning(
                                              index + 1,
                                            ),
                                            onPressed:
                                                !editing ||
                                                    (audio.busy &&
                                                        audio
                                                                .field
                                                                ?.meaningId ==
                                                            id)
                                                ? null
                                                : () => model.removeMeaning(id),
                                            icon: const Icon(
                                              Icons.close_rounded,
                                            ),
                                          ),
                                        ],
                                      ),
                                    field(
                                      (
                                        kind: EntryFieldKind.persian,
                                        meaningId: id,
                                      ),
                                      strings.persianMeaning,
                                      direction: TextDirection.rtl,
                                    ),
                                    const SizedBox(height: AppSpace.md),
                                    field(
                                      (
                                        kind: EntryFieldKind.definition,
                                        meaningId: id,
                                      ),
                                      strings.englishDefinition,
                                      direction: TextDirection.ltr,
                                      lines: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: actionColor,
                        ),
                        onPressed: editing ? model.addMeaning : null,
                        icon: const Icon(Icons.add_rounded),
                        label: Text(strings.addMeaning),
                      ),
                    ),
                    const SizedBox(height: AppSpace.xl),
                    _SectionTitle(strings.collections),
                    const SizedBox(height: AppSpace.sm),
                    EntryResize(
                      alignment: AlignmentDirectional.topStart,
                      child: Wrap(
                        spacing: AppSpace.sm,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          for (final collection in form.collections)
                            InputChip(
                              label: Text(collection.label),
                              onDeleted: editing
                                  ? () => model.toggleCollection(collection)
                                  : null,
                            ),
                          for (final name in form.newCollections)
                            InputChip(
                              label: Text(name),
                              onDeleted: editing
                                  ? () => model.removeNewCollection(name)
                                  : null,
                            ),
                          TextButton.icon(
                            style: TextButton.styleFrom(
                              foregroundColor: actionColor,
                            ),
                            onPressed: editing
                                ? () {
                                    FocusScope.of(context).unfocus();
                                    showModalBottomSheet<void>(
                                      context: context,
                                      showDragHandle: true,
                                      isScrollControlled: true,
                                      useSafeArea: true,
                                      sheetAnimationStyle:
                                          motion == Duration.zero
                                          ? AnimationStyle.noAnimation
                                          : null,
                                      builder: (_) => const CollectionPicker(),
                                    );
                                  }
                                : null,
                            icon: const Icon(Icons.create_new_folder_outlined),
                            label: Text(strings.chooseCollections),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpace.xl),
                    _EntryPanel(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          field(
                            noteField,
                            strings.personalNote,
                            hint: strings.noteHint,
                            lines: 3,
                          ),
                          const SizedBox(height: AppSpace.sm),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: DropdownButton<String>(
                              value: _noteLanguage,
                              isExpanded: true,
                              onChanged: editing && !audio.busy
                                  ? (value) =>
                                        setState(() => _noteLanguage = value!)
                                  : null,
                              items: [
                                DropdownMenuItem(
                                  value: 'en',
                                  child: Text(strings.speechEnglish),
                                ),
                                DropdownMenuItem(
                                  value: 'fa',
                                  child: Text(strings.speechPersian),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            strings.dictationLanguage,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Material(
            color: colors.surfaceContainerLow,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.lg,
                  AppSpace.sm,
                  AppSpace.lg,
                  AppSpace.md,
                ),
                child: Center(
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 568),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (form.error == SaveError.failed ||
                            form.error == SaveError.unavailableCollection)
                          EntryMessage(
                            form.error == SaveError.failed
                                ? strings.saveWordFailed
                                : strings.selectionUnavailable,
                            error: true,
                          ),
                        if (profile.hasError)
                          TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: actionColor,
                            ),
                            onPressed: () =>
                                ref.invalidate(wordEntryProfileProvider),
                            child: Text(strings.retry),
                          ),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            minimumSize: const Size(double.infinity, 54),
                            shape: const RoundedRectangleBorder(
                              borderRadius: AppShape.primaryAction,
                            ),
                          ),
                          onPressed: editing && !audio.busy ? _save : null,
                          child: AnimatedSwitcher(
                            duration: motion,
                            child: switch (form.phase) {
                              SavePhase.editing => Text(strings.saveWord),
                              SavePhase.saving => Text(strings.savingWord),
                              SavePhase.saved => Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.check_rounded),
                                  const SizedBox(width: AppSpace.sm),
                                  Flexible(child: Text(strings.wordSaved)),
                                ],
                              ),
                            },
                          ),
                        ),
                      ],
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

  String _partLabel(AppLocalizations strings, WordPartOfSpeech part) =>
      switch (part) {
        WordPartOfSpeech.noun => strings.posNoun,
        WordPartOfSpeech.verb => strings.posVerb,
        WordPartOfSpeech.adjective => strings.posAdjective,
        WordPartOfSpeech.adverb => strings.posAdverb,
        WordPartOfSpeech.pronoun => strings.posPronoun,
        WordPartOfSpeech.preposition => strings.posPreposition,
        WordPartOfSpeech.conjunction => strings.posConjunction,
        WordPartOfSpeech.interjection => strings.posInterjection,
        WordPartOfSpeech.other => strings.posOther,
      };
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(title, style: Theme.of(context).textTheme.titleLarge),
  );
}

class _EntryPanel extends StatelessWidget {
  const _EntryPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainer,
      borderRadius: AppShape.quickAction,
    ),
    child: Padding(padding: const EdgeInsets.all(AppSpace.lg), child: child),
  );
}
