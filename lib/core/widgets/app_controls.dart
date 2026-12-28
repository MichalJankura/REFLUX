import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoSwitch;
import 'package:material_ui/material_ui.dart';

import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'pressable.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({required this.value, required this.onChanged, this.label, super.key});

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;

  @override
  Widget build(BuildContext context) => Semantics(
        label: label,
        child: CupertinoSwitch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: context.colors.accent,
          inactiveTrackColor: context.colors.fillStrong,
        ),
      );
}

/// Row used in lists, settings and menus.
class AppListRow extends StatelessWidget {
  const AppListRow({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.onSecondaryTapAt,
    this.showChevron = false,
    this.destructive = false,
    this.padding = const EdgeInsets.symmetric(horizontal: Space.l, vertical: 11),
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final void Function(Offset)? onSecondaryTapAt;
  final bool showChevron;
  final bool destructive;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    Widget body({required bool hovered}) => AnimatedContainer(
          duration: Motion.fast,
          constraints: const BoxConstraints(minHeight: 52),
          padding: padding,
          color: hovered ? c.label.withValues(alpha: 0.035) : Colors.transparent,
          child: Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: Space.m + 2)],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: context.text.body.copyWith(
                        color: destructive ? c.danger : c.label,
                        fontWeight: subtitle == null ? null : FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: context.text.footnote,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: Space.m), trailing!],
              if (showChevron) ...[
                const SizedBox(width: Space.s),
                Icon(Icons.chevron_right_rounded, size: 20, color: c.label3),
              ],
            ],
          ),
        );
    return onTap == null
        ? body(hovered: false)
        : Pressable(
            onPressed: onTap,
            onSecondaryTapAt: onSecondaryTapAt,
            radius: Radii.s,
            scale: 1,
            builder: (context, {required hovered, required pressed}) =>
                body(hovered: hovered || pressed),
          );
  }
}

/// Rows in one card, separated by inset hairlines.
class AppListGroup extends StatelessWidget {
  const AppListGroup({required this.children, this.header, this.footer, this.indent = Space.l, super.key});

  final String? header;
  final String? footer;
  final List<Widget> children;
  final double indent;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (header != null)
          Padding(
            padding: const EdgeInsets.only(left: Space.l, bottom: Space.s),
            child: Semantics(
              header: true,
              child: Text(
                header!,
                style: context.text.footnote.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(Radii.l),
            border:
                Border.all(color: c.separator.withValues(alpha: c.separator.a * 0.55), width: 0.7),
          ),
          child: Column(
            children: [
              for (final (index, child) in children.indexed) ...[
                if (index > 0) Divider(height: 1, thickness: 0.7, indent: indent),
                child,
              ],
            ],
          ),
        ),
        if (footer != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.l, Space.s, Space.l, 0),
            child: Text(footer!, style: context.text.footnote),
          ),
      ],
    );
  }
}

/// Rounded icon tile used as a leading element.
class IconTile extends StatelessWidget {
  const IconTile(this.icon, {this.color, this.size = 38, super.key});

  final IconData icon;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tone = color ?? context.colors.accent;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, size: size * 0.52, color: tone),
    );
  }
}

class MenuAction {
  const MenuAction(this.label, this.icon, this.onSelected, {this.destructive = false});

  final String label;
  final IconData icon;
  final VoidCallback onSelected;
  final bool destructive;
}

/// Context menu at [position]; used for right click and "more" buttons.
Future<void> showAppMenu(BuildContext context, Offset position, List<MenuAction> actions) async {
  final c = context.colors;
  final overlay = Overlay.of(context).context.findRenderObject()! as RenderBox;
  final selected = await showMenu<MenuAction>(
    context: context,
    position: RelativeRect.fromRect(
      overlay.globalToLocal(position) & const Size(1, 1),
      Offset.zero & overlay.size,
    ),
    color: c.raised,
    elevation: 12,
    shadowColor: const Color(0x55000000),
    menuPadding: const EdgeInsets.symmetric(vertical: 6),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(Radii.m),
      side: BorderSide(color: c.separator, width: 0.7),
    ),
    items: [
      for (final action in actions)
        PopupMenuItem(
          value: action,
          height: 42,
          child: Row(
            children: [
              Icon(action.icon, size: 18, color: action.destructive ? c.danger : c.label2),
              const SizedBox(width: Space.m),
              Flexible(
                child: Text(
                  action.label,
                  style: context.text.callout
                      .copyWith(color: action.destructive ? c.danger : c.label),
                ),
              ),
            ],
          ),
        ),
    ],
  );
  selected?.onSelected();
}

/// Position just below the widget of [context].
Offset menuPositionBelow(BuildContext context) {
  final box = context.findRenderObject()! as RenderBox;
  return box.localToGlobal(Offset(box.size.width - 8, box.size.height));
}
