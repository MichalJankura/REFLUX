import 'package:material_ui/material_ui.dart';

import '../core/l10n/tr.dart';
import '../core/widgets/app_navigation.dart';

abstract final class Routes {
  static const home = '/';
  static const diary = '/diary';
  static const symptoms = '/symptoms';
  static const scanner = '/scanner';
  static const foods = '/foods';
  static const recipes = '/recipes';
  static const planner = '/planner';
  static const analytics = '/analytics';
  static const recommendations = '/recommendations';
  static const settings = '/settings';

  static const more = '/more';
  static const profile = '/profile';
  static const export = '/export';
  static const onboarding = '/welcome';

  static const mealEdit = '/diary/edit';
  static String meal(String id) => '/diary/meal/$id';
  static const recipeEdit = '/recipes/edit';
  static String recipe(String id) => '/recipes/detail/$id';
}

List<NavItem> get desktopNavigation => [
      NavItem(
        route: Routes.home,
        label: tr('Domov'),
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
      ),
      NavItem(
        route: Routes.diary,
        label: tr('Denník jedál'),
        shortLabel: tr('Denník'),
        icon: Icons.menu_book_outlined,
        selectedIcon: Icons.menu_book_rounded,
      ),
      NavItem(
        route: Routes.symptoms,
        label: tr('Symptómy'),
        icon: Icons.favorite_border_rounded,
        selectedIcon: Icons.favorite_rounded,
      ),
      NavItem(
        route: Routes.scanner,
        label: tr('Skener'),
        icon: Icons.center_focus_weak_rounded,
        selectedIcon: Icons.center_focus_strong_rounded,
      ),
      NavItem(
        route: Routes.foods,
        label: tr('Potraviny'),
        icon: Icons.eco_outlined,
        selectedIcon: Icons.eco_rounded,
      ),
      NavItem(
        route: Routes.recipes,
        label: tr('Recepty'),
        icon: Icons.restaurant_outlined,
        selectedIcon: Icons.restaurant_rounded,
      ),
      NavItem(
        route: Routes.planner,
        label: tr('Jedálniček'),
        icon: Icons.calendar_month_outlined,
        selectedIcon: Icons.calendar_month_rounded,
      ),
      NavItem(
        route: Routes.analytics,
        label: tr('Analytika'),
        icon: Icons.insights_outlined,
        selectedIcon: Icons.insights_rounded,
      ),
      NavItem(
        route: Routes.recommendations,
        label: tr('Odporúčania'),
        icon: Icons.lightbulb_outline_rounded,
        selectedIcon: Icons.lightbulb_rounded,
      ),
      NavItem(
        route: Routes.settings,
        label: tr('Nastavenia'),
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings_rounded,
      ),
    ];

const _mobileRoutes = [
  Routes.home,
  Routes.diary,
  Routes.scanner,
  Routes.recipes,
  Routes.analytics,
];

List<NavItem> get mobileNavigation =>
    [for (final r in _mobileRoutes) desktopNavigation.firstWhere((i) => i.route == r)];

/// Sections reachable from the "more" screen on phones.
List<NavItem> get secondaryNavigation =>
    desktopNavigation.where((i) => !_mobileRoutes.contains(i.route)).toList();

/// Section a location belongs to, for highlighting in the navigation.
String? sectionOf(String location) {
  if (location == Routes.home) return Routes.home;
  if (location == Routes.profile || location == Routes.export) return Routes.settings;
  for (final item in desktopNavigation) {
    if (item.route != Routes.home && location.startsWith(item.route)) return item.route;
  }
  return null;
}
