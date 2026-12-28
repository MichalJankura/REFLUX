import 'package:material_ui/material_ui.dart';

import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'pressable.dart';

class AppChip extends StatelessWidget {
  const AppChip({
    required this.label,
    this.selected = false,
    this.onTap,
    this.onRemove,
    this.icon,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final foreground = selected ? c.accent : c.label;
    return Pressable(
      onPressed: onTap ?? onRemove,
      radius: 18,
      selected: selected,
      semanticLabel: label,
      scale: 0.96,
      builder: (context, {required hovered, required pressed}) => AnimatedContainer(
        duration: Motion.fast,
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? c.tint(c.accent) : (hovered ? c.fillStrong : c.fill),
          borderRadius: BorderRadius.circular(18),
        ),
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected && icon == null) ...[
                Icon(Icons.check_rounded, size: 15, color: foreground),
                const SizedBox(width: 5),
              ] else if (icon != null) ...[
                Icon(icon, size: 15, color: foreground),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.callout.copyWith(
                    color: foreground,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
              if (onRemove != null) ...[
                const SizedBox(width: 6),
                Icon(Icons.close_rounded, size: 15, color: c.label3),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Wrapping set of chips for single or multiple choice.
class AppChipGroup<T> extends StatelessWidget {
  const AppChipGroup({
    required this.options,
    required this.selected,
    required this.labelOf,
    required this.onToggle,
    super.key,
  });

  final Iterable<T> options;
  final Set<T> selected;
  final String Function(T) labelOf;
  final ValueChanged<T> onToggle;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: Space.s,
        runSpacing: Space.s,
        children: [
          for (final option in options)
            AppChip(
              label: labelOf(option),
              selected: selected.contains(option),
              onTap: () => onToggle(option),
            ),
        ],
      );
}

/// Filter chips: wrapped on wide windows, one scrolling line on phones so the
/// list below stays visible.
class AppChipRow extends StatelessWidget {
  const AppChipRow({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => context.isCompact
      ? SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          // Lets chips scroll out to the screen edge.
          clipBehavior: Clip.none,
          child: Row(spacing: Space.s, children: children),
        )
      : Wrap(spacing: Space.s, runSpacing: Space.s, children: children);
}
