import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';

/// Base of everything tappable: press feedback, hover, keyboard activation,
/// focus ring, right click and semantics in one place.
class Pressable extends StatefulWidget {
  const Pressable({
    required this.builder,
    this.onPressed,
    this.onSecondaryTapAt,
    this.radius = Radii.m,
    this.semanticLabel,
    this.selected,
    this.scale = 0.98,
    super.key,
  });

  final Widget Function(BuildContext context, {required bool hovered, required bool pressed})
      builder;
  final VoidCallback? onPressed;

  /// Right click or long press, with the global position for a menu.
  final void Function(Offset position)? onSecondaryTapAt;
  final double radius;
  final String? semanticLabel;
  final bool? selected;
  final double scale;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _enabled => widget.onPressed != null;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      button: true,
      enabled: _enabled,
      selected: widget.selected,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: _enabled,
        mouseCursor: _enabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowHoverHighlight: (v) => setState(() => _hovered = v),
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => widget.onPressed?.call(),
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: _enabled ? () => setState(() => _pressed = false) : null,
          onTap: widget.onPressed,
          onSecondaryTapUp: widget.onSecondaryTapAt == null
              ? null
              : (d) => widget.onSecondaryTapAt!(d.globalPosition),
          onLongPressStart: widget.onSecondaryTapAt == null
              ? null
              : (d) => widget.onSecondaryTapAt!(d.globalPosition),
          child: AnimatedScale(
            scale: _pressed && !reduceMotion ? widget.scale : 1,
            duration: Motion.fast,
            curve: Motion.curve,
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.radius),
                border: _focused
                    ? Border.all(color: context.colors.accent, width: 2)
                    : null,
              ),
              child: widget.builder(context, hovered: _hovered, pressed: _pressed),
            ),
          ),
        ),
      ),
    );
  }
}
