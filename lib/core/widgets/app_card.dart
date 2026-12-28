import 'package:material_ui/material_ui.dart';

import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'pressable.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.padding = const EdgeInsets.all(Space.l + 2),
    this.onTap,
    this.onSecondaryTapAt,
    this.color,
    this.semanticLabel,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final void Function(Offset)? onSecondaryTapAt;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    if (onTap == null) return _body(context, hovered: false);
    return Pressable(
      onPressed: onTap,
      onSecondaryTapAt: onSecondaryTapAt,
      radius: Radii.l,
      scale: 0.99,
      semanticLabel: semanticLabel,
      builder: (context, {required hovered, required pressed}) =>
          _body(context, hovered: hovered),
    );
  }

  Widget _body(BuildContext context, {required bool hovered}) {
    final c = context.colors;
    final base = color ?? c.surface;
    return AnimatedContainer(
      duration: Motion.fast,
      clipBehavior: Clip.antiAlias,
      padding: padding,
      decoration: BoxDecoration(
        color: hovered ? Color.alphaBlend(c.label.withValues(alpha: 0.025), base) : base,
        borderRadius: BorderRadius.circular(Radii.l),
        border: Border.all(color: c.separator.withValues(alpha: c.separator.a * 0.55), width: 0.7),
        boxShadow: [
          BoxShadow(color: c.shadow, blurRadius: hovered ? 24 : 14, offset: const Offset(0, 4)),
        ],
      ),
      child: child,
    );
  }
}

/// Card with a heading and an optional action.
class AppSection extends StatelessWidget {
  const AppSection({
    required this.title,
    required this.child,
    this.subtitle,
    this.trailing,
    this.edgeToEdge = false,
    super.key,
  });

  final String title;
  final String? subtitle;

  /// Icon button or other control level with the title.
  final Widget? trailing;
  final Widget child;

  /// Lets rows that bring their own padding reach the card edges.
  final bool edgeToEdge;

  @override
  Widget build(BuildContext context) {
    const inset = Space.l + 2;
    // A trailing control is taller than the title; eating into the padding
    // keeps titles of neighbouring cards on one line.
    final shift = trailing == null ? 0.0 : 9.0;
    return AppCard(
      padding: EdgeInsets.only(top: inset - shift, bottom: edgeToEdge ? Space.s : inset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(left: inset, right: inset - shift),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(title, style: context.text.title3),
                      ),
                    ),
                    ?trailing,
                  ],
                ),
                if (subtitle != null)
                  Transform.translate(
                    offset: Offset(0, -shift),
                    child: Text(subtitle!, style: context.text.footnote),
                  ),
              ],
            ),
          ),
          SizedBox(height: edgeToEdge ? 0 : Space.m + 2 - shift),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edgeToEdge ? 0 : inset),
            // Children keep their natural width, as in a plain column.
            child: Align(
              alignment: Alignment.centerLeft,
              heightFactor: 1,
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
