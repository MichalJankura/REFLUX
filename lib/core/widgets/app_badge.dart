import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import '../theme/app_theme.dart';

enum BadgeTone { neutral, info, positive, warning, danger }

/// Small status label. Always carries text, never colour alone.
class AppBadge extends StatelessWidget {
  const AppBadge(this.label, {this.tone = BadgeTone.neutral, this.icon, super.key});

  /// Marks sample records so they cannot be mistaken for real ones.
  factory AppBadge.demo() => AppBadge(tr('Ukážka'), tone: BadgeTone.info);

  final String label;
  final BadgeTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = switch (tone) {
      BadgeTone.neutral => c.label2,
      BadgeTone.info => c.accent,
      BadgeTone.positive => c.positive,
      BadgeTone.warning => c.warning,
      BadgeTone.danger => c.danger,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: tone == BadgeTone.neutral ? c.fill : c.tint(color),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: context.text.caption.copyWith(color: color, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

/// Symptom strength as number plus colour.
class IntensityBadge extends StatelessWidget {
  const IntensityBadge(this.value, {this.size = 38, super.key});

  final num value;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = context.colors.intensity(value);
    return Semantics(
      label: tr('Intenzita {n} z 10', {'n': value.round()}),
      excludeSemantics: true,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.13),
          borderRadius: BorderRadius.circular(size * 0.3),
        ),
        child: Text(
          '${value.round()}',
          style: context.text.headline.copyWith(color: color, fontSize: size * 0.42),
        ),
      ),
    );
  }
}
