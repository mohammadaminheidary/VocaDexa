import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_tokens.dart';

/// A tonal surface with ink, keyboard focus, and a short press animation.
class PressSurface extends StatefulWidget {
  const PressSurface({
    required this.onPressed,
    required this.child,
    required this.shape,
    this.color,
    this.tooltip,
    super.key,
  });

  final VoidCallback onPressed;
  final Widget child;
  final OutlinedBorder shape;
  final Color? color;
  final String? tooltip;

  @override
  State<PressSurface> createState() => _PressSurfaceState();
}

class _PressSurfaceState extends State<PressSurface> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final button = Semantics(
      button: true,
      child: AnimatedScale(
        scale: _pressed && !reduceMotion ? 0.96 : 1,
        duration: AppMotion.duration(context, AppMotion.press),
        curve: AppMotion.easeOut,
        child: Material(
          color: widget.color ?? Colors.transparent,
          shape: widget.shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            customBorder: widget.shape,
            splashFactory: reduceMotion ? NoSplash.splashFactory : null,
            onHighlightChanged: (pressed) => setState(() => _pressed = pressed),
            onTap: widget.onPressed,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSpace.touchTarget,
                minWidth: AppSpace.touchTarget,
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
    final tooltip = widget.tooltip;
    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}
