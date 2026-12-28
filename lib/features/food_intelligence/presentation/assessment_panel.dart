import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../domain/food_assessment.dart';

BadgeTone assessmentTone(AssessmentLevel level) => switch (level) {
      AssessmentLevel.personalTrigger => BadgeTone.danger,
      AssessmentLevel.attention => BadgeTone.warning,
      AssessmentLevel.incomplete => BadgeTone.neutral,
      AssessmentLevel.low => BadgeTone.positive,
    };

IconData assessmentIcon(AssessmentLevel level) => switch (level) {
      AssessmentLevel.personalTrigger => Icons.person_pin_circle_rounded,
      AssessmentLevel.attention => Icons.info_rounded,
      AssessmentLevel.incomplete => Icons.help_rounded,
      AssessmentLevel.low => Icons.check_circle_rounded,
    };

/// Transparent list of properties with the reason for each of them.
class AssessmentPanel extends ConsumerStatefulWidget {
  const AssessmentPanel({required this.ingredients, this.preparation, super.key});

  final List<Ingredient> ingredients;
  final PreparationMethod? preparation;

  @override
  ConsumerState<AssessmentPanel> createState() => _AssessmentPanelState();
}

class _AssessmentPanelState extends ConsumerState<AssessmentPanel> {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final a = FoodPropertyEvaluator.evaluate(
      widget.ingredients,
      preparation: widget.preparation,
      profile: ref.watch(profileProvider).value,
    );
    final visible = _showAll
        ? a.findings
        : a.findings.where((f) => f.status == FindingStatus.present).toList();
    return AppSection(
      title: tr('Vlastnosti pri refluxe'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppBadge(a.level.label, tone: assessmentTone(a.level), icon: assessmentIcon(a.level)),
          const SizedBox(height: Space.s),
          Text(a.summary, style: context.text.callout),
          const SizedBox(height: Space.s),
          for (final f in visible) _FindingRow(f),
          const SizedBox(height: Space.s),
          AppButton(
            label: _showAll
                ? tr('Zobraziť menej')
                : tr('Zobraziť všetky posudzované vlastnosti'),
            small: true,
            style: AppButtonStyle.secondary,
            onPressed: () => setState(() => _showAll = !_showAll),
          ),
          const SizedBox(height: Space.m),
          Text(
            tr('Prehľad vlastností, nie zdravotné hodnotenie. Tolerancia jedál je individuálna.'),
            style: context.text.footnote,
          ),
        ],
      ),
    );
  }
}

class _FindingRow extends StatelessWidget {
  const _FindingRow(this.finding);

  final PropertyFinding finding;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final (icon, color, status) = switch (finding.status) {
      FindingStatus.present when finding.isInformational => (
          Icons.info_outline_rounded,
          c.accent,
          tr('informácia')
        ),
      FindingStatus.present => (
          Icons.circle,
          finding.isPersonalTrigger ? c.danger : c.warning,
          tr('prítomné')
        ),
      FindingStatus.absent => (Icons.check_rounded, c.positive, tr('nezistené')),
      FindingStatus.unknown => (Icons.question_mark_rounded, c.label3, tr('neznáme')),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 26,
            height: 21,
            child: Icon(icon, size: icon == Icons.circle ? 10 : 16, color: color),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        finding.label,
                        style: context.text.callout.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                    Text(status, style: context.text.caption),
                  ],
                ),
                Text(finding.explanation, style: context.text.footnote),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
