import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/widgets/photo.dart';
import '../../food_diary/domain/meal.dart';
import '../domain/food_recognition.dart';
import 'scan_controller.dart';
import 'scan_steps.dart';

final _cameraAvailableProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(photoPickerProvider).isCameraAvailable(),
);

/// Takes a photo through recognition to the diary, one decision at a time.
class ScannerScreen extends ConsumerWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(scanControllerProvider);
    final controller = ref.read(scanControllerProvider.notifier);
    return PopScope(
      canPop: state.step == ScanStep.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) controller.back();
      },
      child: AppPage(
        // A new step starts at the top.
        key: ValueKey(state.step),
        title: switch (state.step) {
          ScanStep.home => tr('Skener jedla'),
          ScanStep.preview => tr('Tvoja fotografia'),
          ScanStep.analysis => tr('Rozpoznávanie'),
          ScanStep.dish => tr('Čo je na fotografii?'),
          ScanStep.ingredients => tr('Zloženie'),
          ScanStep.profile => tr('Hodnoty a reflux'),
          ScanStep.save => tr('Zápis do denníka'),
        },
        actions: [
          if (state.step.index > ScanStep.analysis.index)
            AppIconButton(
              icon: Icons.close_rounded,
              tooltip: tr('Zahodiť skenovanie'),
              onPressed: () => _confirmDiscard(context, controller),
            ),
        ],
        bottomBar: switch (state.step) {
          ScanStep.dish ||
          ScanStep.ingredients ||
          ScanStep.profile ||
          ScanStep.save =>
            const ScanStepBar(),
          _ => null,
        },
        children: switch (state.step) {
          ScanStep.home => const [_Home()],
          ScanStep.preview => [_Centered(child: _Preview(state.photo!))],
          ScanStep.analysis => [_Centered(child: _Analysis(state))],
          ScanStep.dish => const [DishStep()],
          ScanStep.ingredients => const [IngredientsStep()],
          ScanStep.profile => const [ProfileStep()],
          ScanStep.save => const [SaveStep()],
        },
      ),
    );
  }

  static Future<void> _confirmDiscard(BuildContext context, ScanController controller) async {
    final confirmed = await confirmDialog(
      context,
      title: tr('Zahodiť skenovanie?'),
      message: tr('Fotografia a doplnené údaje sa vymažú.'),
      confirmLabel: tr('Zahodiť'),
      destructive: true,
    );
    if (confirmed) controller.discard();
  }
}

class _Centered extends StatelessWidget {
  const _Centered({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 560), child: child),
      );
}

class _Home extends ConsumerStatefulWidget {
  const _Home();

  @override
  ConsumerState<_Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<_Home> {
  bool _choosing = false;

  Future<void> _choose({required bool fromCamera}) async {
    setState(() => _choosing = true);
    final photo = await importPhoto(context, ref, fromCamera: fromCamera);
    if (!mounted) return;
    setState(() => _choosing = false);
    if (photo != null) ref.read(scanControllerProvider.notifier).usePhoto(photo);
  }

  @override
  Widget build(BuildContext context) {
    final hasCamera = ref.watch(_cameraAvailableProvider).value ?? false;
    final recent = [
      for (final m in ref.watch(mealsProvider).value ?? const <Meal>[])
        if (m.source == MealSource.scanner) m,
    ].take(5).toList();
    return TwoPane(
      main: [
        AppCard(
          padding: const EdgeInsets.all(Space.xxl),
          child: Column(
            children: [
              const IconTile(Icons.center_focus_strong_rounded, size: 76),
              const SizedBox(height: Space.xl),
              Text(
                tr('Odfoť jedlo a potvrď návrh'),
                style: context.text.title2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.s),
              Text(
                tr('Aplikácia navrhne názov jedla. Zloženie a množstvo doplníš a potvrdíš ty.'),
                style: context.text.subhead,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.xl),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: Space.m,
                runSpacing: Space.m,
                children: [
                  if (hasCamera)
                    AppButton(
                      label: tr('Odfotiť jedlo'),
                      icon: Icons.camera_alt_rounded,
                      isLoading: _choosing,
                      onPressed: () => _choose(fromCamera: true),
                    ),
                  AppButton(
                    label: tr('Vybrať fotografiu'),
                    icon: Icons.photo_library_rounded,
                    style: hasCamera ? AppButtonStyle.secondary : AppButtonStyle.primary,
                    isLoading: _choosing && !hasCamera,
                    onPressed: _choosing ? null : () => _choose(fromCamera: false),
                  ),
                ],
              ),
              const SizedBox(height: Space.xl),
              const _ModelStatusView(),
            ],
          ),
        ),
        if (recent.isNotEmpty)
          AppSection(
            title: tr('Nedávno naskenované'),
            child: Column(
              children: [
                for (final m in recent)
                  AppListRow(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    leading: AppPhoto(name: m.photoPath, width: 48, height: 48),
                    title: m.name,
                    subtitle: Fmt.dateTime(m.consumedAt),
                    showChevron: true,
                    onTap: () => context.push(Routes.meal(m.id)),
                  ),
              ],
            ),
          ),
      ],
      side: [
        AppSection(
          title: tr('Ako to funguje'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (icon, text) in [
                (
                  Icons.lock_rounded,
                  tr('Fotografia zostáva v tomto zariadení. Rozpoznávanie funguje aj bez internetu.'),
                ),
                (
                  Icons.restaurant_rounded,
                  tr('Najlepšie funguje jedno jedlo zblízka, na dobrom svetle.'),
                ),
                (
                  Icons.help_rounded,
                  tr('Model pozná názvy jedál, nie zloženie, alergény ani hmotnosť. Môže sa '
                      'pomýliť, preto každý návrh skontroluj.'),
                ),
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.s),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(icon, size: 20, color: context.colors.accent),
                      const SizedBox(width: Space.m),
                      Expanded(child: Text(text, style: context.text.callout)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Says whether recognition works on this device, and why not.
class _ModelStatusView extends ConsumerWidget {
  const _ModelStatusView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(modelStatusProvider).value;
    if (status == null) {
      return AppBadge(tr('Pripravuje sa rozpoznávanie'), icon: Icons.hourglass_top_rounded);
    }
    if (status.isSimulated) return const SimulationNotice();
    if (status.availability == ModelAvailability.failed) {
      return NoticeBox(
        icon: Icons.error_outline_rounded,
        text: '${tr(status.error?.message ?? 'Rozpoznávanie nie je dostupné.')} '
            '${tr('Jedlo s fotografiou môžeš zapísať aj ručne.')}',
        actionLabel: tr('Skúsiť znova'),
        onAction: () => ref.invalidate(modelStatusProvider),
      );
    }
    return AppBadge(
      tr('Rozpoznávanie je pripravené v zariadení'),
      tone: BadgeTone.positive,
      icon: Icons.check_circle_rounded,
    );
  }
}

class _Preview extends ConsumerWidget {
  const _Preview(this.photo);

  final String photo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(scanControllerProvider.notifier);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppPhoto(name: photo, height: 320, width: double.infinity),
          const SizedBox(height: Space.l),
          Text(
            tr('Je jedlo celé, ostré a dobre viditeľné?'),
            style: context.text.callout,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Space.l),
          AppButton(
            label: tr('Rozpoznať jedlo'),
            icon: Icons.center_focus_strong_rounded,
            onPressed: controller.analyze,
          ),
          const SizedBox(height: Space.m),
          AppButton(
            label: tr('Použiť inú fotografiu'),
            style: AppButtonStyle.secondary,
            onPressed: () async {
              final other = await choosePhoto(context, ref);
              if (other != null) controller.usePhoto(other);
            },
          ),
          const SizedBox(height: Space.s),
          AppButton(
            label: tr('Zapísať bez rozpoznávania'),
            style: AppButtonStyle.plain,
            onPressed: controller.skipRecognition,
          ),
          AppButton(
            label: tr('Zrušiť'),
            style: AppButtonStyle.plain,
            onPressed: controller.discard,
          ),
        ],
      ),
    );
  }
}

class _Analysis extends ConsumerWidget {
  const _Analysis(this.state);

  final ScanState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(scanControllerProvider.notifier);
    final error = state.error;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppPhoto(name: state.photo, height: 280, width: double.infinity),
          if (error == null) ...[
            AppLoadingState(message: tr('Fotografia sa analyzuje v tomto zariadení')),
            AppButton(
              label: tr('Zrušiť'),
              style: AppButtonStyle.secondary,
              onPressed: controller.cancelAnalysis,
            ),
          ] else ...[
            AppErrorState(error: error, onRetry: controller.analyze),
            AppButton(
              label: tr('Zapísať bez rozpoznávania'),
              style: AppButtonStyle.secondary,
              onPressed: controller.skipRecognition,
            ),
            AppButton(
              label: tr('Späť na fotografiu'),
              style: AppButtonStyle.plain,
              onPressed: controller.cancelAnalysis,
            ),
          ],
        ],
      ),
    );
  }
}
