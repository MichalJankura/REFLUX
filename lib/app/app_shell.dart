import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/tr.dart';
import '../core/widgets/widgets.dart';
import '../features/symptoms/presentation/symptom_editor.dart';
import 'app_providers.dart';
import 'navigation.dart';

/// Frame around all sections: sidebar on desktop, bottom bar on phones.
class AppShell extends ConsumerWidget {
  const AppShell({required this.location, required this.child, super.key});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = context.windowSize;
    final compact = size == WindowSize.compact;
    final section = sectionOf(location);
    final isTopLevel = section == location || location == Routes.more;
    void open(NavItem item) => context.go(item.route);

    final body = compact
        ? Scaffold(
            extendBody: true,
            body: child,
            bottomNavigationBar: isTopLevel
                ? AppBottomNavigation(
                    items: mobileNavigation,
                    selectedRoute: section,
                    onSelect: open,
                  )
                : null,
          )
        : Row(
            children: [
              AppSidebar(
                items: desktopNavigation,
                selectedRoute: section,
                onSelect: open,
                collapsed: size == WindowSize.medium,
                header: _SidebarHeader(collapsed: size == WindowSize.medium),
                footer: _QuickActions(collapsed: size == WindowSize.medium),
              ),
              Expanded(child: child),
            ],
          );

    return PopScope(
      // System back on a section returns home before leaving the app.
      canPop: location == Routes.home || !isTopLevel,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(Routes.home);
      },
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyN, control: true): () =>
              context.push(Routes.mealEdit),
          const SingleActivator(LogicalKeyboardKey.keyN, control: true, shift: true): () =>
              showSymptomEditor(context),
          for (final (i, item) in desktopNavigation.indexed)
            SingleActivator(_digits[i], control: true): () => context.go(item.route),
        },
        child: FocusScope(autofocus: true, child: Material(color: Colors.transparent, child: body)),
      ),
    );
  }

  static const _digits = [
    LogicalKeyboardKey.digit1,
    LogicalKeyboardKey.digit2,
    LogicalKeyboardKey.digit3,
    LogicalKeyboardKey.digit4,
    LogicalKeyboardKey.digit5,
    LogicalKeyboardKey.digit6,
    LogicalKeyboardKey.digit7,
    LogicalKeyboardKey.digit8,
    LogicalKeyboardKey.digit9,
    LogicalKeyboardKey.digit0,
  ];
}

class _SidebarHeader extends ConsumerWidget {
  const _SidebarHeader({required this.collapsed});

  final bool collapsed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(profileProvider).value?.nickname ?? '';
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.m, Space.l, Space.m, Space.s),
      child: Pressable(
        onPressed: () => context.go(Routes.profile),
        semanticLabel: tr('Profil'),
        builder: (context, {required hovered, required pressed}) => Container(
          padding: const EdgeInsets.all(Space.s),
          decoration: BoxDecoration(
            color: hovered ? context.colors.label.withValues(alpha: 0.05) : Colors.transparent,
            borderRadius: BorderRadius.circular(Radii.m),
          ),
          child: ExcludeSemantics(
            child: Row(
              mainAxisAlignment: collapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                ProfileAvatar(name: name, size: 36),
                if (!collapsed) ...[
                  const SizedBox(width: Space.m),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Reflux Diary', style: context.text.headline),
                        Text(
                          name.isEmpty ? tr('Môj profil') : name,
                          style: context.text.footnote,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({required this.name, this.size = 40, super.key});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.tint(c.accent), shape: BoxShape.circle),
      child: name.isEmpty
          ? Icon(Icons.person_rounded, size: size * 0.55, color: c.accent)
          : Text(
              name.characters.first.toUpperCase(),
              style: context.text.headline.copyWith(color: c.accent, fontSize: size * 0.42),
            ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.collapsed});

  final bool collapsed;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(Space.m),
        child: collapsed
            ? Column(
                children: [
                  AppIconButton(
                    icon: Icons.add_rounded,
                    tooltip: tr('Pridať jedlo (Ctrl+N)'),
                    filled: true,
                    onPressed: () => context.push(Routes.mealEdit),
                  ),
                  AppIconButton(
                    icon: Icons.favorite_rounded,
                    tooltip: tr('Zaznamenať symptóm (Ctrl+Shift+N)'),
                    filled: true,
                    onPressed: () => showSymptomEditor(context),
                  ),
                ],
              )
            : Column(
                children: [
                  Tooltip(
                    message: 'Ctrl+N',
                    child: AppButton(
                      label: tr('Pridať jedlo'),
                      icon: Icons.add_rounded,
                      expand: true,
                      small: true,
                      onPressed: () => context.push(Routes.mealEdit),
                    ),
                  ),
                  const SizedBox(height: Space.s),
                  Tooltip(
                    message: 'Ctrl+Shift+N',
                    child: AppButton(
                      label: tr('Pridať symptóm'),
                      icon: Icons.favorite_rounded,
                      style: AppButtonStyle.secondary,
                      expand: true,
                      small: true,
                      onPressed: () => showSymptomEditor(context),
                    ),
                  ),
                ],
              ),
      );
}
