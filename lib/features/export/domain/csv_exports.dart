import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/csv.dart';
import '../../../shared/models/nutrition.dart';
import '../../analytics/domain/analytics_models.dart';
import '../../food_diary/domain/meal.dart';
import '../../meal_planner/domain/planned_meal.dart';
import '../../symptoms/domain/symptom.dart';

enum CsvKind {
  meals('Jedlá', 'jedla'),
  symptoms('Symptómy', 'symptomy'),
  nutrition('Výživa po dňoch', 'vyziva'),
  history('Spoločná história', 'historia'),
  planner('Jedálniček', 'jedalnicek');

  const CsvKind(this._label, this.fileName);

  final String _label;
  final String fileName;

  String get label => tr(_label);
}

/// Spreadsheet exports. Missing values are left blank, never written as zero.
class CsvExporter {
  const CsvExporter({
    required this.meals,
    required this.symptoms,
    required this.plan,
    required this.range,
  });

  final List<Meal> meals;
  final List<SymptomEntry> symptoms;
  final List<PlannedMeal> plan;
  final DateRange range;

  static String _time(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  /// Decimal comma, as spreadsheets with a Slovak locale expect. Returned as
  /// an object so it is not mistaken for user text by the formula guard.
  static Object? _num(double? v, [int decimals = 1]) =>
      v == null ? null : _Number(v.toStringAsFixed(decimals).replaceAll('.', ','));

  List<Meal> get _meals => meals.where((m) => range.contains(m.consumedAt)).toList()
    ..sort((a, b) => a.consumedAt.compareTo(b.consumedAt));

  List<SymptomEntry> get _symptoms =>
      symptoms.where((s) => range.contains(s.startedAt)).toList()
        ..sort((a, b) => a.startedAt.compareTo(b.startedAt));

  static List<String> get _nutrientHeaders =>
      [for (final n in Nutrient.values) '${n.label} (${n.unit})'];

  static List<Object?> _nutrients(NutritionSummary n) =>
      [for (final x in Nutrient.values) _num(n[x], x.decimals)];

  static String _yesNo(bool v) => v ? tr('áno') : tr('nie');

  String build(CsvKind kind) => encodeCsv(switch (kind) {
        CsvKind.meals => _mealRows(),
        CsvKind.symptoms => _symptomRows(),
        CsvKind.nutrition => _nutritionRows(),
        CsvKind.history => _historyRows(),
        CsvKind.planner => _plannerRows(),
      });

  List<List<Object?>> _mealRows() => [
        [
          tr('Dátum'), tr('Čas'), tr('Kategória'), tr('Názov'), tr('Porcia'),
          tr('Príprava'), tr('Ingrediencie'), ..._nutrientHeaders,
          tr('Hodnoty úplné'), tr('Poznámka'), tr('Ukážka'),
        ],
        for (final m in _meals)
          [
            m.consumedAt.dayKey,
            _time(m.consumedAt),
            m.category.label,
            m.name,
            m.portionSize.label,
            m.preparationMethod?.label,
            [
              for (final i in m.ingredients)
                i.amount == null ? i.name : '${i.name} ${_num(i.amount)} ${i.unit.label}',
            ].join(', '),
            ..._nutrients(m.nutritionalValues),
            _yesNo(m.nutritionalValues.isComplete),
            m.notes,
            _yesNo(m.isDemo),
          ],
      ];

  List<List<Object?>> _symptomRows() => [
        [
          tr('Dátum'), tr('Čas'), tr('Symptóm'), tr('Intenzita (0–10)'), tr('Trvanie (min)'),
          tr('Liek'), tr('Úľava'), tr('Stres (1–5)'), tr('Spánok (1–5)'), tr('Spánok (h)'),
          tr('Aktivita'), tr('Poloha'), tr('Posledné jedlo'), tr('Zaspávanie'),
          tr('Poznámka'), tr('Ukážka'),
        ],
        for (final s in _symptoms)
          [
            s.startedAt.dayKey,
            _time(s.startedAt),
            s.typeName,
            s.intensity,
            s.duration?.inMinutes,
            s.medication,
            s.reliefAfterMedication?.label,
            s.context.stress,
            s.context.sleepQuality,
            _num(s.context.sleepHours),
            s.context.activity?.label,
            s.context.position?.label,
            _dateTime(s.context.lastMealAt),
            _dateTime(s.context.bedtimeAt),
            s.notes,
            _yesNo(s.isDemo),
          ],
      ];

  static String? _dateTime(DateTime? d) => d == null ? null : '${d.dayKey} ${_time(d)}';

  List<List<Object?>> _nutritionRows() {
    final days = <String, List<Meal>>{};
    for (final m in _meals) {
      days.putIfAbsent(m.consumedAt.dayKey, () => []).add(m);
    }
    return [
      [tr('Dátum'), tr('Počet jedál'), ..._nutrientHeaders, tr('Hodnoty úplné')],
      for (final MapEntry(key: day, value: meals) in days.entries)
        () {
          final sum = NutritionSummary.sum([
            for (final m in meals)
              for (final i in m.ingredients) i.nutrition,
          ]);
          final complete = sum.isComplete && meals.every((m) => m.ingredients.isNotEmpty);
          return [day, meals.length, ..._nutrients(sum), _yesNo(complete)];
        }(),
    ];
  }

  List<List<Object?>> _historyRows() {
    final rows = <(DateTime, List<Object?>)>[
      for (final m in _meals)
        (
          m.consumedAt,
          [m.consumedAt.dayKey, _time(m.consumedAt), tr('Jedlo'), m.name, null, m.notes]
        ),
      for (final s in _symptoms)
        (
          s.startedAt,
          [s.startedAt.dayKey, _time(s.startedAt), tr('Symptóm'), s.typeName, s.intensity, s.notes]
        ),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    return [
      [tr('Dátum'), tr('Čas'), tr('Druh'), tr('Názov'), tr('Intenzita'), tr('Poznámka')],
      for (final (_, row) in rows) row,
    ];
  }

  List<List<Object?>> _plannerRows() => [
        [
          tr('Dátum'), tr('Časť dňa'), tr('Názov'), tr('Porcie'), ..._nutrientHeaders,
          tr('Zjedené'), tr('Poznámka'),
        ],
        for (final p in plan.where((p) => range.contains(p.day)).toList()
          ..sort((a, b) {
            final day = a.day.compareTo(b.day);
            return day != 0 ? day : a.category.index.compareTo(b.category.index);
          }))
          [
            p.day.dayKey,
            p.category.label,
            p.name,
            _num(p.servings),
            ..._nutrients(p.nutrition),
            _yesNo(p.isConsumed),
            p.notes,
          ],
      ];
}

class _Number {
  const _Number(this.text);

  final String text;

  @override
  String toString() => text;
}
