import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/analytics/presentation/analytics_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/dashboard/presentation/more_screen.dart';
import '../features/export/presentation/export_screen.dart';
import '../features/food_database/presentation/foods_screen.dart';
import '../features/food_diary/domain/meal.dart';
import '../features/food_diary/presentation/diary_screen.dart';
import '../features/food_diary/presentation/meal_detail_screen.dart';
import '../features/food_diary/presentation/meal_editor_screen.dart';
import '../features/food_scanner/presentation/scanner_screen.dart';
import '../features/meal_planner/presentation/planner_screen.dart';
import '../features/profile/presentation/onboarding_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/recipes/domain/recipe.dart';
import '../features/recipes/presentation/recipe_detail_screen.dart';
import '../features/recipes/presentation/recipe_editor_screen.dart';
import '../features/recipes/presentation/recipes_screen.dart';
import '../features/recommendations/presentation/recommendations_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/symptoms/presentation/symptoms_screen.dart';
import 'app_providers.dart';
import 'app_shell.dart';
import 'navigation.dart';
import 'unsaved_changes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(
    settingsProvider.select((s) => s.value?.onboardingDone),
    (_, _) => refresh.value++,
  );

  GoRoute section(String path, Widget screen) => GoRoute(
        path: path,
        pageBuilder: (_, state) => NoTransitionPage(key: state.pageKey, child: screen),
      );

  final router = GoRouter(
    refreshListenable: refresh,
    redirect: (_, state) {
      final done = ref.read(settingsProvider).value?.onboardingDone ?? false;
      final onWelcome = state.matchedLocation == Routes.onboarding;
      if (!done) return onWelcome ? null : Routes.onboarding;
      return onWelcome ? Routes.home : null;
    },
    onException: (_, _, router) => router.go(Routes.home),
    routes: [
      GoRoute(path: Routes.onboarding, builder: (_, _) => const OnboardingScreen()),
      ShellRoute(
        builder: (_, state, child) => AppShell(location: state.uri.path, child: child),
        routes: [
          section(Routes.home, const DashboardScreen()),
          section(Routes.diary, const DiaryScreen()),
          section(Routes.symptoms, const SymptomsScreen()),
          section(Routes.scanner, const ScannerScreen()),
          section(Routes.foods, const FoodsScreen()),
          section(Routes.recipes, const RecipesScreen()),
          section(Routes.planner, const PlannerScreen()),
          section(Routes.analytics, const AnalyticsScreen()),
          section(Routes.recommendations, const RecommendationsScreen()),
          section(Routes.settings, const SettingsScreen()),
          section(Routes.more, const MoreScreen()),
          GoRoute(path: Routes.profile, builder: (_, _) => const ProfileScreen()),
          GoRoute(path: Routes.export, builder: (_, _) => const ExportScreen()),
          GoRoute(
            path: Routes.mealEdit,
            onExit: (context, _) => UnsavedChanges.confirmLeave(context),
            builder: (_, state) => MealEditorScreen(initial: state.extra as Meal?),
          ),
          GoRoute(
            path: '/diary/meal/:id',
            builder: (_, state) => MealDetailScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(
            path: Routes.recipeEdit,
            onExit: (context, _) => UnsavedChanges.confirmLeave(context),
            builder: (_, state) => RecipeEditorScreen(initial: state.extra as Recipe?),
          ),
          GoRoute(
            path: '/recipes/detail/:id',
            builder: (_, state) => RecipeDetailScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
