import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _name = TextEditingController();
  bool _withDemo = false;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    setState(() => _busy = true);
    // On success the router leaves this screen by itself.
    final ok = await runWithFeedback(
      () => ref
          .read(dataControllerProvider)
          .completeOnboarding(nickname: _name.text.trim(), withDemo: _withDemo),
    );
    if (!ok && mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Space.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset('assets/images/logo.png', width: 84, height: 84),
                    ),
                  ),
                  const SizedBox(height: Space.xl),
                  Text(
                    tr('Vitaj v Reflux Diary'),
                    style: context.text.largeTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: Space.s),
                  Text(
                    tr('Zapisuj, čo ješ a ako sa cítiš. Postupne uvidíš, čo ti sedí a čo menej.'),
                    style: context.text.body.copyWith(color: c.label2),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: Space.xxl),
                  AppTextField(
                    controller: _name,
                    label: tr('Ako ťa máme oslovovať?'),
                    hint: tr('Prezývka (nepovinné)'),
                    maxLength: 40,
                  ),
                  const SizedBox(height: Space.xl),
                  FieldLabel(tr('Ako chceš začať?')),
                  _Option(
                    title: tr('S prázdnym denníkom'),
                    message: tr('Databáza potravín a recepty sú pripravené.'),
                    selected: !_withDemo,
                    onTap: () => setState(() => _withDemo = false),
                  ),
                  const SizedBox(height: Space.m),
                  _Option(
                    title: tr('S ukážkovými záznamami'),
                    message: tr('Dva mesiace vymyslených záznamov na vyskúšanie. Sú označené '
                        'a kedykoľvek ich vymažeš v nastaveniach.'),
                    selected: _withDemo,
                    onTap: () => setState(() => _withDemo = true),
                  ),
                  const SizedBox(height: Space.xl),
                  AppButton(
                    label: _busy ? tr('Pripravujem denník') : tr('Začať'),
                    isLoading: _busy,
                    onPressed: _finish,
                  ),
                  const SizedBox(height: Space.xl),
                  _Note(
                    Icons.lock_outline_rounded,
                    tr('Všetko zostáva v tomto zariadení. Aplikácia nič neodosiela.'),
                  ),
                  const SizedBox(height: Space.m),
                  _Note(
                    Icons.medical_information_outlined,
                    tr('Aplikácia neurčuje diagnózu a nenahrádza lekára. Predpísané lieky '
                        'neupravuj bez porady s ním.'),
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

class _Option extends StatelessWidget {
  const _Option({
    required this.title,
    required this.message,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String message;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Pressable(
      onPressed: onTap,
      radius: Radii.l,
      selected: selected,
      semanticLabel: '$title. $message',
      scale: 0.99,
      builder: (context, {required hovered, required pressed}) => AnimatedContainer(
        duration: Motion.fast,
        padding: const EdgeInsets.all(Space.l),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(Radii.l),
          border: Border.all(color: selected ? c.accent : c.separator, width: selected ? 2 : 1),
        ),
        child: ExcludeSemantics(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.text.headline),
                    const SizedBox(height: 2),
                    Text(message, style: context.text.footnote),
                  ],
                ),
              ),
              const SizedBox(width: Space.m),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                color: selected ? c.accent : c.label3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: context.colors.label2),
          const SizedBox(width: Space.m),
          Expanded(child: Text(text, style: context.text.footnote)),
        ],
      );
}
