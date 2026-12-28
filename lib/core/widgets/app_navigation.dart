import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'pressable.dart';

class NavItem {
  const NavItem({
    required this.route,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.shortLabel,
  });

  final String route;
  final String label;
  final String? shortLabel;
  final IconData icon;
  final IconData selectedIcon;
}

/// Side navigation for desktop; collapses to icons on medium windows.
class AppSidebar extends StatelessWidget {
  const AppSidebar({
    required this.items,
    required this.selectedRoute,
    required this.onSelect,
    required this.header,
    required this.collapsed,
    this.footer,
    super.key,
  });

  final List<NavItem> items;
  final String? selectedRoute;
  final ValueChanged<NavItem> onSelect;
  final Widget header;
  final Widget? footer;
  final bool collapsed;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AnimatedContainer(
      duration: Motion.normal,
      curve: Motion.curve,
      width: collapsed ? 76 : 236,
      decoration: BoxDecoration(
        color: Color.alphaBlend(c.label.withValues(alpha: 0.02), c.background),
        border: Border(right: BorderSide(color: c.separator, width: 0.7)),
      ),
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: Space.m, vertical: Space.s),
                children: [
                  for (final item in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: _tile(context, item),
                    ),
                ],
              ),
            ),
            ?footer,
          ],
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, NavItem item) {
    final c = context.colors;
    final selected = item.route == selectedRoute;
    final tile = Pressable(
      onPressed: () => onSelect(item),
      radius: Radii.s + 2,
      selected: selected,
      semanticLabel: item.label,
      builder: (context, {required hovered, required pressed}) => AnimatedContainer(
        duration: Motion.fast,
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: Space.m),
        decoration: BoxDecoration(
          color: selected
              ? c.tint(c.accent)
              : hovered
                  ? c.label.withValues(alpha: 0.05)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(Radii.s + 2),
        ),
        child: ExcludeSemantics(
          child: Row(
            mainAxisAlignment:
                collapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Icon(
                selected ? item.selectedIcon : item.icon,
                size: 20,
                color: selected ? c.accent : c.label2,
              ),
              if (!collapsed) ...[
                const SizedBox(width: Space.m),
                Expanded(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.callout.copyWith(
                      color: selected ? c.accent : c.label,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    return collapsed ? Tooltip(message: item.label, child: tile) : tile;
  }
}

/// Translucent bottom bar for phones.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    required this.items,
    required this.selectedRoute,
    required this.onSelect,
    super.key,
  });

  final List<NavItem> items;
  final String? selectedRoute;
  final ValueChanged<NavItem> onSelect;

  static const height = 62.0;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          decoration: BoxDecoration(
            color: c.surface.withValues(alpha: 0.86),
            border: Border(top: BorderSide(color: c.separator, width: 0.7)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: height,
              child: Row(
                children: [
                  for (final item in items)
                    Expanded(
                      child: Pressable(
                        onPressed: () => onSelect(item),
                        selected: item.route == selectedRoute,
                        semanticLabel: item.label,
                        scale: 0.94,
                        builder: (context, {required hovered, required pressed}) {
                          final selected = item.route == selectedRoute;
                          final color = selected ? c.accent : c.label2;
                          return ExcludeSemantics(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  selected ? item.selectedIcon : item.icon,
                                  size: 25,
                                  color: color,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  item.shortLabel ?? item.label,
                                  maxLines: 1,
                                  style: context.text.caption.copyWith(
                                    fontSize: 11,
                                    color: color,
                                    fontWeight:
                                        selected ? FontWeight.w600 : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
