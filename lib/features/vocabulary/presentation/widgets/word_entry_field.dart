import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart' show Bidi;

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../speech/domain/speech_capture.dart';
import '../add_word_view_model.dart';
import '../word_entry_audio.dart';

class WordEntryField extends StatefulWidget {
  const WordEntryField({
    super.key,
    required this.field,
    required this.value,
    required this.label,
    required this.onChanged,
    required this.onMic,
    required this.onCancel,
    required this.audio,
    required this.demo,
    this.direction,
    this.hint,
    this.error,
    this.focusNode,
    this.minLines = 1,
    this.maxLines = 1,
    this.enabled = true,
    this.trailing,
  });

  final EntryField field;
  final String value;
  final String label;
  final ValueChanged<String> onChanged;
  final VoidCallback onMic;
  final VoidCallback onCancel;
  final WordAudioState audio;
  final bool demo;
  final TextDirection? direction;
  final String? hint;
  final String? error;
  final FocusNode? focusNode;
  final int minLines;
  final int maxLines;
  final bool enabled;
  final Widget? trailing;

  @override
  State<WordEntryField> createState() => _WordEntryFieldState();
}

class _WordEntryFieldState extends State<WordEntryField> {
  late final _controller = TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(covariant WordEntryField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_controller.text == widget.value) return;
    _controller.value = TextEditingValue(
      text: widget.value,
      selection: TextSelection.collapsed(offset: widget.value.length),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final audio = widget.audio;
    final active = audio.busy && audio.field == widget.field;
    final listening = active && audio.phase == WordAudioPhase.listening;
    final failure = audio.field == widget.field ? audio.speechError : null;
    final textDirection =
        widget.direction ??
        (Bidi.startsWithRtl(widget.value)
            ? TextDirection.rtl
            : TextDirection.ltr);
    final corners = widget.field == wordField
        ? AppShape.quickAction
        : AppShape.primaryAction;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.label, style: theme.textTheme.labelLarge),
        const SizedBox(height: AppSpace.sm),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: corners,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Semantics(
                  label: widget.label,
                  child: TextField(
                    key: ValueKey(widget.field),
                    controller: _controller,
                    focusNode: widget.focusNode,
                    enabled: widget.enabled,
                    textDirection: textDirection,
                    textInputAction: widget.maxLines == 1
                        ? TextInputAction.next
                        : TextInputAction.newline,
                    minLines: widget.minLines,
                    maxLines: widget.maxLines,
                    onChanged: widget.onChanged,
                    style: widget.field == wordField
                        ? theme.textTheme.titleLarge
                        : theme.textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: widget.hint,
                      hintTextDirection: TextDirection.ltr,
                      contentPadding: const EdgeInsetsDirectional.fromSTEB(
                        AppSpace.lg,
                        AppSpace.md,
                        AppSpace.md,
                        AppSpace.md,
                      ),
                      border: InputBorder.none,
                      focusedBorder: OutlineInputBorder(
                        borderRadius: corners.resolve(
                          Directionality.of(context),
                        ),
                        borderSide: BorderSide(
                          color: AppPalette.of(context).strongAccent,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpace.xs),
                child: IconButton(
                  tooltip: listening
                      ? strings.stopDictation
                      : active
                      ? strings.cancelDictation
                      : strings.startDictation(widget.label),
                  isSelected: active,
                  onPressed: !widget.enabled || (audio.busy && !active)
                      ? null
                      : listening || !active
                      ? widget.onMic
                      : widget.onCancel,
                  icon: const Icon(Icons.mic_none_rounded),
                  selectedIcon: const Icon(Icons.stop_circle_rounded),
                  style: IconButton.styleFrom(
                    foregroundColor: colors.onSecondaryContainer,
                    minimumSize: const Size.square(AppSpace.touchTarget),
                  ),
                ),
              ),
              if (widget.trailing case final trailing?) trailing,
            ],
          ),
        ),
        EntryResize(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (active)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpace.xs),
                  child: Row(
                    children: [
                      if (listening) const _Waveform(),
                      if (listening) const SizedBox(width: AppSpace.sm),
                      Expanded(
                        child: Semantics(
                          liveRegion: true,
                          child: Text(switch (audio.phase) {
                            WordAudioPhase.starting =>
                              strings.dictationStarting,
                            WordAudioPhase.listening =>
                              widget.demo
                                  ? strings.dictationPreview
                                  : strings.dictationListening,
                            _ => strings.dictationFinishing,
                          }, style: theme.textTheme.bodySmall),
                        ),
                      ),
                      IconButton(
                        tooltip: strings.cancelDictation,
                        onPressed: widget.onCancel,
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
              if (widget.error case final error?)
                EntryMessage(error, error: true),
              if (failure != null)
                EntryMessage(switch (failure) {
                  SpeechFailure.permissionDenied => strings.micPermissionDenied,
                  SpeechFailure.unavailable => strings.micUnavailable,
                  SpeechFailure.modelMissing => strings.speechModelMissing,
                  SpeechFailure.modelInvalid => strings.speechModelInvalid,
                  SpeechFailure.interrupted => strings.speechInterrupted,
                  SpeechFailure.insufficientResources =>
                    strings.speechInsufficientResources,
                  SpeechFailure.recognitionFailed => strings.speechFailed,
                }, error: true),
            ],
          ),
        ),
      ],
    );
  }
}

class EntryMessage extends StatelessWidget {
  const EntryMessage(this.text, {super.key, this.error = false, this.icon});

  final String text;
  final bool error;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = error
        ? theme.colorScheme.error
        : theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.sm),
      child: Semantics(
        liveRegion: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (icon != null) ...[
              Icon(icon, size: AppSpace.lg, color: color),
              const SizedBox(width: AppSpace.sm),
            ],
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.bodySmall?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Waveform extends StatefulWidget {
  const _Waveform();

  @override
  State<_Waveform> createState() => _WaveformState();
}

class _WaveformState extends State<_Waveform>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: AppMotion.revealProgress,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: AppSpace.xl,
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 5; i++)
              Container(
                width: 3,
                height:
                    5 +
                    (i.isEven ? _pulse.value : 1 - _pulse.value) *
                        (i == 2 ? 17 : 10),
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                decoration: BoxDecoration(
                  color: AppPalette.of(context).strongAccent,
                  borderRadius: AppShape.pill,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// Skips layout animation entirely when the platform requests reduced motion.
class EntryResize extends StatelessWidget {
  const EntryResize({
    super.key,
    this.alignment = Alignment.topCenter,
    required this.child,
  });

  final AlignmentGeometry alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? child
      : AnimatedSize(
          alignment: alignment,
          duration: AppMotion.selection,
          curve: AppMotion.easeOut,
          child: child,
        );
}
