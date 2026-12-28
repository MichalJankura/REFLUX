import 'package:material_ui/material_ui.dart';

import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import 'app_progress_indicator.dart';
import 'pressable.dart';

enum AppButtonStyle { primary, tinted, secondary, plain, destructive }

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.style = AppButtonStyle.primary,
    this.isLoading = false,
    this.expand = false,
    this.small = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonStyle style;
  final bool isLoading;
  final bool expand;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final (background, foreground) = switch (style) {
      AppButtonStyle.primary => (c.accent, c.onAccent),
      AppButtonStyle.tinted => (c.tint(c.accent), c.accent),
      AppButtonStyle.secondary => (c.fill, c.label),
      AppButtonStyle.plain => (Colors.transparent, c.accent),
      AppButtonStyle.destructive => (c.tint(c.danger), c.danger),
    };
    final enabled = onPressed != null && !isLoading;
    final textStyle = (small ? context.text.callout : context.text.headline)
        .semibold
        .colored(foreground);

    return Pressable(
      onPressed: enabled ? onPressed : null,
      radius: small ? Radii.s + 2 : Radii.m,
      semanticLabel: label,
      builder: (context, {required hovered, required pressed}) => AnimatedOpacity(
        duration: Motion.fast,
        opacity: enabled || isLoading ? (pressed ? 0.8 : 1) : 0.4,
        child: AnimatedContainer(
          duration: Motion.fast,
          constraints: BoxConstraints(minHeight: small ? 36 : 46),
          padding: EdgeInsets.symmetric(horizontal: small ? 14 : 20),
          decoration: BoxDecoration(
            color: hovered && enabled
                ? Color.alphaBlend(c.label.withValues(alpha: 0.07), background)
                : background,
            borderRadius: BorderRadius.circular(small ? Radii.s + 2 : Radii.m),
          ),
          child: ExcludeSemantics(
            child: Row(
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading) ...[
                  AppProgressIndicator(size: 16, color: foreground),
                  const SizedBox(width: Space.s),
                ] else if (icon != null) ...[
                  Icon(icon, size: small ? 16 : 18, color: foreground),
                  const SizedBox(width: Space.s),
                ],
                Flexible(
                  child: Text(
                    label,
                    style: textStyle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.color,
    this.filled = false,
    this.size = 20,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? color;
  final bool filled;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Tooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: Pressable(
        onPressed: onPressed,
        radius: 22,
        scale: 0.92,
        semanticLabel: tooltip,
        builder: (context, {required hovered, required pressed}) => AnimatedContainer(
          duration: Motion.fast,
          width: 44,
          height: 44,
          padding: const EdgeInsets.all(3),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: hovered
                  ? c.fillStrong
                  : filled
                      ? c.fill
                      : Colors.transparent,
            ),
            child: Icon(
              icon,
              size: size,
              color: (color ?? c.accent).withValues(alpha: onPressed == null ? 0.35 : 1),
            ),
          ),
        ),
      ),
    );
  }
}
