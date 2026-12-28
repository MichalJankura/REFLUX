import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';
import '../../symptoms/presentation/symptom_types_sheet.dart';
import '../domain/app_settings.dart';
import 'time_sheet.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  static const version = '1.0.0';

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppPage(
        title: tr('Nastavenia'),
        maxWidth: 760,
        spacing: Space.xl,
        children: [
          AsyncView(
            value: ref.watch(settingsProvider),
            builder: (settings) => _Content(settings),
          ),
        ],
      );
}

class _Content extends ConsumerWidget {
  const _Content(this.settings);

  final AppSettings settings;

  Future<bool> _save(WidgetRef ref, AppSettings s) =>
      runWithFeedback(() => ref.read(settingsRepositoryProvider).saveSettings(s));

  Future<void> _setReminder(WidgetRef ref, ReminderKind kind, ReminderSetting value) async {
    if (value.enabled && !settings.reminder(kind).enabled) {
      final granted = await ref.read(notificationServiceProvider).requestPermission();
      if (!granted) {
        showAppMessage(tr('Pripomienky sú v systéme vypnuté. Povoľ ich v nastaveniach zariadenia.'));
        return;
      }
    }
    await _save(ref, settings.copyWith(reminders: {...settings.reminders, kind: value}));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.read(dataControllerProvider);
    final hasDemo = (ref.watch(mealsProvider).value ?? const []).any((m) => m.isDemo) ||
        (ref.watch(symptomsProvider).value ?? const []).any((s) => s.isDemo) ||
        (ref.watch(plannedMealsProvider).value ?? const []).any((p) => p.isDemo);
    final background = ref.read(notificationServiceProvider).worksInBackground;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.xl,
      children: [
        AppSection(
          title: tr('Vzhľad a jazyk'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FieldLabel(tr('Vzhľad')),
              AppSegmentedControl(
                segments: {for (final m in AppThemeMode.values) m: m.label},
                selected: settings.themeMode,
                onChanged: (m) => _save(ref, settings.copyWith(themeMode: m)),
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Jazyk')),
              Wrap(
                spacing: Space.s,
                children: [
                  for (final l in AppLanguage.values)
                    AppChip(
                      label: l.label,
                      selected: settings.language == l,
                      onTap: () => _save(ref, settings.copyWith(language: l)),
                    ),
                ],
              ),
              const SizedBox(height: Space.s),
              Text(tr('Ďalšie jazyky pribudnú neskôr.'), style: context.text.footnote),
            ],
          ),
        ),
        AppSection(
          title: tr('Sledovanie'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FieldLabel(tr('Ako dlho po jedle priraďovať ťažkosti')),
              AppSegmentedControl(
                segments: {for (final h in const [2, 3, 4, 6]) h: '$h h'},
                selected: settings.symptomWindowHours,
                onChanged: (h) => _save(ref, settings.copyWith(symptomWindowHours: h)),
              ),
              const SizedBox(height: Space.s),
              Text(
                tr('Použije sa v analytike aj odporúčaniach. Dlhší čas zachytí viac záznamov, '
                    'ale aj viac náhodných zhôd.'),
                style: context.text.footnote,
              ),
              const SizedBox(height: Space.m),
              AppButton(
                label: tr('Sledované symptómy'),
                icon: Icons.tune_rounded,
                style: AppButtonStyle.secondary,
                small: true,
                onPressed: () => showSymptomTypes(context),
              ),
            ],
          ),
        ),
        AppListGroup(
          header: tr('Pripomienky'),
          footer: background
              ? tr('Čas je približný. Systém môže pripomienku doručiť aj o hodinu neskôr.')
              : tr('Na počítači prídu len vtedy, keď je aplikácia spustená.'),
          children: [
            for (final kind in ReminderKind.values)
              () {
                final r = settings.reminder(kind);
                final time = TimeOfDay(hour: r.hour, minute: r.minute);
                return AppListRow(
                  title: kind.title,
                  subtitle: switch (kind) {
                    ReminderKind.plannedMeal => tr('30 minút pred obvyklým časom jedla'),
                    ReminderKind.weeklySummary =>
                      tr('Každú nedeľu o {t}', {'t': formatTime(time)}),
                    _ => tr('Každý deň o {t}', {'t': formatTime(time)}),
                  },
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (kind.hasTime && r.enabled)
                        AppIconButton(
                          icon: Icons.schedule_rounded,
                          tooltip: tr('Zmeniť čas: {k}', {'k': kind.title}),
                          onPressed: () async {
                            final picked = await showTimeSheet(context, kind.title, time);
                            if (picked != null) {
                              await _setReminder(
                                ref,
                                kind,
                                r.copyWith(hour: picked.hour, minute: picked.minute),
                              );
                            }
                          },
                        ),
                      AppSwitch(
                        value: r.enabled,
                        label: kind.title,
                        onChanged: (v) => _setReminder(ref, kind, r.copyWith(enabled: v)),
                      ),
                    ],
                  ),
                );
              }(),
          ],
        ),
        AppListGroup(
          header: tr('Moje údaje'),
          footer: tr('Všetko je uložené len v tomto zariadení. Aplikácia nemá účet, neodosiela '
              'štatistiky ani nepoužíva internet.'),
          children: [
            AppListRow(
              leading: const IconTile(Icons.person_rounded),
              title: tr('Profil'),
              showChevron: true,
              onTap: () => context.push(Routes.profile),
            ),
            AppListRow(
              leading: const IconTile(Icons.ios_share_rounded),
              title: tr('Export a zálohy'),
              subtitle: tr('PDF, CSV a úplná záloha'),
              showChevron: true,
              onTap: () => context.push(Routes.export),
            ),
            if (hasDemo)
              AppListRow(
                leading: const IconTile(Icons.auto_delete_rounded),
                title: tr('Vymazať ukážkové záznamy'),
                subtitle: tr('Tvoje vlastné záznamy zostanú'),
                onTap: () async {
                  final yes = await confirmDialog(
                    context,
                    title: tr('Vymazať ukážkové záznamy?'),
                    message: tr('Odstránia sa všetky jedlá, symptómy a plány označené ako '
                        'Ukážka. Vlastné záznamy zostanú.'),
                    confirmLabel: tr('Vymazať'),
                    destructive: true,
                  );
                  if (yes) {
                    await runWithFeedback(
                      data.deleteDemoData,
                      success: tr('Ukážkové záznamy sú preč.'),
                    );
                  }
                },
              )
            else
              AppListRow(
                leading: const IconTile(Icons.science_rounded),
                title: tr('Pridať ukážkové záznamy'),
                subtitle: tr('Vymyslené údaje na vyskúšanie, dajú sa vymazať'),
                onTap: () => runWithFeedback(
                  data.loadDemoData,
                  success: tr('Ukážkové záznamy sú pridané.'),
                ),
              ),
            AppListRow(
              leading: IconTile(Icons.delete_forever_rounded, color: context.colors.danger),
              title: tr('Vymazať všetky údaje'),
              destructive: true,
              onTap: () async {
                final yes = await confirmDialog(
                  context,
                  title: tr('Vymazať všetky údaje?'),
                  message: tr('Natrvalo sa odstráni denník, profil, vlastné recepty a potraviny, '
                      'plán, nastavenia aj fotografie. Nedá sa to vrátiť, pokiaľ nemáš zálohu.'),
                  confirmLabel: tr('Vymazať všetko'),
                  destructive: true,
                );
                if (yes) {
                  await runWithFeedback(
                    data.deleteEverything,
                    success: tr('Všetky údaje boli vymazané.'),
                  );
                }
              },
            ),
          ],
        ),
        AppSection(
          title: tr('O aplikácii'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Space.m,
            children: [
              Text(
                tr('Reflux Diary je osobný denník. Neurčuje diagnózu, nenahrádza lekára a '
                    'neradí s liekmi. Predpísanú liečbu nemeň ani nevysadzuj bez porady.'),
                style: context.text.callout,
              ),
              Text(
                tr('Vyhľadaj lekársku pomoc, ak máš problém prehĺtať, vraciaš krv, máš čiernu '
                    'stolicu, nechcene chudneš alebo máš bolesť na hrudníku. Pri silnej alebo '
                    'náhlej bolesti na hrudníku volaj 112.'),
                style: context.text.callout,
              ),
              Text(
                tr('Hodnoty potravín a receptov sú orientačné ukážkové údaje. Rozpoznávanie '
                    'fotografií je v tejto verzii simulované.'),
                style: context.text.footnote,
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      tr('Verzia {v}', {'v': SettingsScreen.version}),
                      style: context.text.footnote,
                    ),
                  ),
                  AppButton(
                    label: tr('Licencie'),
                    small: true,
                    style: AppButtonStyle.plain,
                    onPressed: () => showLicensePage(
                      context: context,
                      applicationName: 'Reflux Diary',
                      applicationVersion: SettingsScreen.version,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
