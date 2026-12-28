import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/tr.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/widgets.dart';
import '../features/settings/domain/app_settings.dart';
import 'app_providers.dart';
import 'router.dart';

class RefluxDiaryApp extends ConsumerStatefulWidget {
  const RefluxDiaryApp({super.key});

  @override
  ConsumerState<RefluxDiaryApp> createState() => _RefluxDiaryAppState();
}

class _RefluxDiaryAppState extends ConsumerState<RefluxDiaryApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Keeps reminders in step with settings and the weekly plan.
    ref.listenManual(
      Provider((ref) => (ref.watch(settingsProvider), ref.watch(plannedMealsProvider))),
      (_, next) {
        final (settings, plan) = next;
        if (settings.value == null || plan.value == null) return;
        ref.read(notificationServiceProvider).reschedule(settings.value!, plan.value!);
      },
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) ref.read(clockProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(settingsProvider.select((s) => s.value?.themeMode));
    return MaterialApp.router(
      title: 'Reflux Diary',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: appMessengerKey,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: switch (mode) {
        AppThemeMode.light => ThemeMode.light,
        AppThemeMode.dark => ThemeMode.dark,
        _ => ThemeMode.system,
      },
      locale: const Locale('sk'),
      supportedLocales: [for (final l in AppLanguage.values) Locale(l.code)],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: Theme.of(context).brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        // Packages built against the pre-split Material library (charts) still
        // look up the old theme types.
        // ignore: deprecated_member_use
        child: MaterialUiCompatibilityBridge(
          child: GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Minimal app shown while storage opens or when it fails to open.
Widget startupShell({required bool failed, required VoidCallback onRetry}) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: Builder(
        builder: (context) => Scaffold(
          body: failed
              ? AppEmptyState(
                  icon: Icons.storage_rounded,
                  title: tr('Denník sa nepodarilo otvoriť'),
                  message: tr('Tvoje údaje zostali nezmenené. Skontroluj voľné miesto '
                      'v zariadení a skús to znova.'),
                  actionLabel: tr('Skúsiť znova'),
                  onAction: onRetry,
                )
              : const AppLoadingState(),
        ),
      ),
    );
