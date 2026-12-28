import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/app_shell.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/widgets/food_picker.dart';
import '../../symptoms/presentation/symptom_types_sheet.dart';
import '../domain/user_profile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    return AppPage(
      title: tr('Profil'),
      isDetail: true,
      fallbackRoute: Routes.settings,
      maxWidth: 760,
      children: [
        AsyncView(
          value: ref.watch(profileProvider),
          builder: (stored) => _ProfileView(
            stored ??
                UserProfile(
                  id: ref.read(authServiceProvider).currentUserId,
                  createdAt: now,
                  updatedAt: now,
                ),
          ),
        ),
      ],
    );
  }
}

class _ProfileView extends ConsumerWidget {
  const _ProfileView(this.profile);

  final UserProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final foods = ref.watch(foodByIdProvider);
    Future<bool> save(UserProfile p) => runWithFeedback(
          () => ref
              .read(profileRepositoryProvider)
              .saveProfile(p.copyWith(updatedAt: DateTime.now())),
        );
    Set<T> toggled<T>(Set<T> set, T value) =>
        set.contains(value) ? ({...set}..remove(value)) : {...set, value};

    Widget foodChips(Set<String> ids, void Function(Set<String>) apply) => Wrap(
          spacing: Space.s,
          runSpacing: Space.s,
          children: [
            for (final id in ids)
              AppChip(
                label: foods[id]?.name ?? tr('Odstránená potravina'),
                onRemove: () => apply(toggled(ids, id)),
              ),
            AppChip(
              label: tr('Pridať potravinu'),
              icon: Icons.add_rounded,
              onTap: () async {
                final choice = await showFoodPicker(context, allowFreeText: false);
                if (choice?.food case final food?) apply({...ids, food.id});
              },
            ),
          ],
        );

    Widget options<T>(
      List<T> values,
      Set<T> selected,
      String Function(T) label,
      void Function(Set<T>) apply,
    ) =>
        Wrap(
          spacing: Space.s,
          runSpacing: Space.s,
          children: [
            for (final v in values)
              AppChip(
                label: label(v),
                selected: selected.contains(v),
                onTap: () => apply(toggled(selected, v)),
              ),
          ],
        );

    final facts = [
      if (profile.age != null) plural(profile.age!, 'rok', 'roky', 'rokov'),
      if (profile.heightCm != null) '${Fmt.number(profile.heightCm)} cm',
      if (profile.weightKg != null) '${Fmt.number(profile.weightKg)} kg',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.l,
      children: [
        AppCard(
          child: Row(
            children: [
              ProfileAvatar(name: profile.nickname, size: 60),
              const SizedBox(width: Space.l),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.nickname.isEmpty ? tr('Bez prezývky') : profile.nickname,
                      style: context.text.title2,
                    ),
                    Text(
                      facts.isEmpty ? tr('Vek, výška a hmotnosť sú nepovinné') : facts.join(' · '),
                      style: context.text.subhead,
                    ),
                  ],
                ),
              ),
              AppButton(
                label: tr('Upraviť'),
                small: true,
                style: AppButtonStyle.tinted,
                onPressed: () => showAppSheet<void>(context, (_) => _BasicsSheet(profile)),
              ),
            ],
          ),
        ),
        Text(
          tr('Všetko je nepovinné a zostáva v zariadení. Zmeny sa ukladajú hneď.'),
          style: context.text.footnote,
        ),
        AppSection(
          title: tr('Ciele'),
          child: options(
            UserProfile.goalOptions,
            profile.goals,
            tr,
            (v) => save(profile.copyWith(goals: v)),
          ),
        ),
        AppSection(
          title: tr('Stravovanie'),
          subtitle: tr('Podľa toho sa vyberajú odporúčané recepty.'),
          child: options(
            UserProfile.dietaryOptions,
            profile.dietaryPreferences,
            tr,
            (v) => save(profile.copyWith(dietaryPreferences: v)),
          ),
        ),
        AppSection(
          title: tr('Alergie a intolerancie'),
          subtitle: tr('Recepty s označenými alergénmi sa neodporúčajú. '
              'Pri kúpených potravinách vždy skontroluj obal.'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              options(
                Allergen.values,
                profile.allergens,
                (a) => a.label,
                (v) => save(profile.copyWith(allergens: v)),
              ),
              if (profile.otherIntolerances.isNotEmpty) ...[
                const SizedBox(height: Space.m),
                Text(
                  tr('Iné: {t}', {'t': profile.otherIntolerances}),
                  style: context.text.callout,
                ),
              ],
            ],
          ),
        ),
        AppSection(
          title: tr('Moje známe spúšťače'),
          subtitle: tr('To, čo si už sama všimla. Jedlá s nimi budú zreteľne označené.'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldLabel(tr('Vlastnosti')),
              options(
                FoodTrait.values,
                profile.triggerTraits,
                (t) => t.label,
                (v) => save(profile.copyWith(triggerTraits: v)),
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Konkrétne potraviny')),
              foodChips(
                profile.triggerFoodIds,
                (v) => save(profile.copyWith(triggerFoodIds: v)),
              ),
            ],
          ),
        ),
        AppSection(
          title: tr('Potraviny, ktoré mám rada'),
          child: foodChips(
            profile.preferredFoodIds,
            (v) => save(profile.copyWith(preferredFoodIds: v)),
          ),
        ),
        AppListGroup(
          children: [
            AppListRow(
              leading: const IconTile(Icons.tune_rounded),
              title: tr('Sledované symptómy'),
              showChevron: true,
              onTap: () => showSymptomTypes(context),
            ),
            AppListRow(
              leading: const IconTile(Icons.settings_rounded),
              title: tr('Nastavenia aplikácie'),
              subtitle: tr('Vzhľad, jazyk, pripomienky, vymazanie údajov'),
              showChevron: true,
              onTap: () => context.go(Routes.settings),
            ),
            AppListRow(
              leading: const IconTile(Icons.ios_share_rounded),
              title: tr('Export a zálohy'),
              showChevron: true,
              onTap: () => context.push(Routes.export),
            ),
          ],
        ),
      ],
    );
  }
}

class _BasicsSheet extends ConsumerStatefulWidget {
  const _BasicsSheet(this.profile);

  final UserProfile profile;

  @override
  ConsumerState<_BasicsSheet> createState() => _BasicsSheetState();
}

class _BasicsSheetState extends ConsumerState<_BasicsSheet> {
  final _form = GlobalKey<FormState>();
  late final _nickname = TextEditingController(text: widget.profile.nickname);
  late final _age = TextEditingController(text: widget.profile.age?.toString());
  late final _height = _number(widget.profile.heightCm);
  late final _weight = _number(widget.profile.weightKg);
  late final _other = TextEditingController(text: widget.profile.otherIntolerances);

  static TextEditingController _number(double? v) =>
      TextEditingController(text: v == null ? '' : Fmt.number(v));

  @override
  void dispose() {
    for (final c in [_nickname, _age, _height, _weight, _other]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final ok = await runWithFeedback(
      () => ref.read(profileRepositoryProvider).saveProfile(widget.profile.copyWith(
            nickname: _nickname.text.trim(),
            age: () => int.tryParse(_age.text.trim()),
            heightCm: () => parseDecimal(_height.text),
            weightKg: () => parseDecimal(_weight.text),
            otherIntolerances: _other.text.trim(),
            updatedAt: DateTime.now(),
          )),
      success: tr('Profil je uložený.'),
    );
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => AppBottomSheet(
        title: tr('Upraviť profil'),
        footer: AppButton(label: tr('Uložiť'), expand: true, onPressed: _save),
        child: Form(
          key: _form,
          child: Column(
            spacing: Space.l,
            children: [
              AppTextField(controller: _nickname, label: tr('Prezývka'), maxLength: 40),
              AppTextField.number(
                controller: _age,
                label: tr('Vek'),
                unit: tr('rokov'),
                min: 1,
                max: 120,
                decimal: false,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppTextField.number(
                      controller: _height,
                      label: tr('Výška'),
                      unit: 'cm',
                      min: 50,
                      max: 250,
                    ),
                  ),
                  const SizedBox(width: Space.m),
                  Expanded(
                    child: AppTextField.number(
                      controller: _weight,
                      label: tr('Hmotnosť'),
                      unit: 'kg',
                      min: 20,
                      max: 400,
                    ),
                  ),
                ],
              ),
              AppTextField(
                controller: _other,
                label: tr('Iné intolerancie'),
                hint: tr('Napríklad histamín'),
                maxLength: 300,
                maxLines: 2,
              ),
            ],
          ),
        ),
      );
}
