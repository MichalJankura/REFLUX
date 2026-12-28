import 'dart:math';
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/domain/analytics_models.dart';
import '../../profile/domain/user_profile.dart';

class ReportOptions {
  const ReportOptions({
    required this.range,
    this.includeName = true,
    this.includeNotes = true,
    this.includeList = true,
  });

  final DateRange range;
  final bool includeName;
  final bool includeNotes;

  /// Appends every symptom record.
  final bool includeList;
}

/// Printable summary, for example as a basis for a doctor's appointment.
/// It reports what was recorded and never interprets it medically.
class PdfReport {
  PdfReport({
    required this.engine,
    required this.profile,
    required this.options,
    required ByteData regular,
    required ByteData bold,
    DateTime? now,
  }) : _regular = pw.Font.ttf(regular),
       _bold = pw.Font.ttf(bold),
       _now = now ?? DateTime.now();

  final AnalyticsEngine engine;
  final UserProfile? profile;
  final ReportOptions options;
  final pw.Font _regular;
  final pw.Font _bold;
  final DateTime _now;

  static const _ink = PdfColor.fromInt(0xFF1D1D1F);
  static const _muted = PdfColor.fromInt(0xFF636368);
  static const _line = PdfColor.fromInt(0xFFDCDCE0);
  static const _blue = PdfColor.fromInt(0xFF257DE0);
  static const _orange = PdfColor.fromInt(0xFFF47230);
  static const _panel = PdfColor.fromInt(0xFFF5F5F7);

  late final AnalyticsFilter _filter = AnalyticsFilter(range: options.range);

  String get _period =>
      '${Fmt.date(options.range.from)} – ${Fmt.date(options.range.to.addDays(-1))}';

  Future<Uint8List> build() {
    final doc = pw.Document(
      title: tr('Reflux Diary – prehľad'),
      creator: 'Reflux Diary',
      theme: pw.ThemeData.withFont(base: _regular, bold: _bold),
    );
    doc.addPage(
      pw.MultiPage(
        maxPages: 200,
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.fromLTRB(44, 40, 44, 40),
          theme: pw.ThemeData.withFont(base: _regular, bold: _bold).copyWith(
            defaultTextStyle: pw.TextStyle(
              font: _regular,
              fontBold: _bold,
              fontSize: 9.5,
              color: _ink,
              lineSpacing: 2,
            ),
          ),
        ),
        footer: (context) => pw.Container(
          margin: const pw.EdgeInsets.only(top: 14),
          child: pw.Row(
            children: [
              pw.Expanded(
                child: pw.Text(
                  tr('Vlastné záznamy používateľky. Nejde o lekársku správu ani diagnózu.'),
                  style: const pw.TextStyle(fontSize: 7.5, color: _muted),
                ),
              ),
              pw.Text(
                '${context.pageNumber} / ${context.pagesCount}',
                style: const pw.TextStyle(fontSize: 7.5, color: _muted),
              ),
            ],
          ),
        ),
        build: (_) => [
          ..._header(),
          ..._overview(),
          ..._development(),
          ..._frequency(),
          ..._associations(),
          ..._onset(),
          ..._nutrition(),
          ..._medication(),
          if (options.includeNotes) ..._notes(),
          if (options.includeList) ..._list(),
          ..._limits(),
        ],
      ),
    );
    return doc.save();
  }

  /// Starts a new page when a title would be separated from its content.
  /// Only long tables may continue on the next page.
  static pw.Widget _keep(double height) => pw.NewPage(freeSpace: height);

  List<pw.Widget> _tableSection(
    String title,
    String? subtitle,
    List<String> headers,
    List<List<String>> rows, {
    Map<int, double>? flex,
  }) => [
    _keep(60 + 18.5 * (rows.length <= 14 ? rows.length + 1 : 5)),
    _title(title, subtitle),
    _table(headers, rows, flex: flex),
  ];

  static const _chartHeight = 190.0;

  pw.Widget _title(String text, [String? subtitle]) => pw.Container(
    margin: const pw.EdgeInsets.only(top: 20, bottom: 8),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(text, style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
        if (subtitle != null)
          pw.Text(subtitle, style: const pw.TextStyle(fontSize: 8.5, color: _muted)),
      ],
    ),
  );

  List<pw.Widget> _header() {
    final p = profile;
    final name = p == null || !options.includeName ? '' : p.nickname;
    final facts = [
      if (name.isNotEmpty) name,
      if (options.includeName && p?.age != null) plural(p!.age!, 'rok', 'roky', 'rokov'),
    ];
    return [
      pw.Text(
        tr('Denník jedál a ťažkostí'),
        style: pw.TextStyle(fontSize: 23, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 3),
      pw.Text(_period, style: const pw.TextStyle(fontSize: 12, color: _muted)),
      if (facts.isNotEmpty)
        pw.Text(facts.join(', '), style: const pw.TextStyle(fontSize: 10, color: _muted)),
      pw.Text(
        tr('Vytvorené {d}', {'d': Fmt.date(_now)}),
        style: const pw.TextStyle(fontSize: 8.5, color: _muted),
      ),
      pw.SizedBox(height: 14),
      if (_containsDemo)
        pw.Container(
          margin: const pw.EdgeInsets.only(bottom: 10),
          padding: const pw.EdgeInsets.all(8),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: _orange),
            borderRadius: pw.BorderRadius.circular(5),
          ),
          child: pw.Text(
            tr('Pozor: report obsahuje vymyslené ukážkové záznamy.'),
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ),
    ];
  }

  bool get _containsDemo =>
      engine.meals(_filter).any((m) => m.isDemo) || engine.symptoms(_filter).any((s) => s.isDemo);

  List<pw.Widget> _overview() {
    final s = engine.stats(_filter);
    final total = options.range.from.daysUntil(options.range.to);
    pw.Widget stat(String label, String value) => pw.Expanded(
      child: pw.Padding(
        padding: const pw.EdgeInsets.only(right: 8),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(value, style: pw.TextStyle(fontSize: 17, fontWeight: pw.FontWeight.bold)),
            pw.Text(label, style: const pw.TextStyle(fontSize: 8, color: _muted)),
          ],
        ),
      ),
    );
    return [
      pw.Container(
        padding: const pw.EdgeInsets.all(14),
        decoration: pw.BoxDecoration(color: _panel, borderRadius: pw.BorderRadius.circular(8)),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            stat(tr('záznamov ťažkostí'), '${s.symptomCount}'),
            stat(tr('priemerná intenzita z 10'), Fmt.number(s.averageIntensity)),
            stat(tr('dní s ťažkosťami'), '${s.symptomDays}'),
            stat(tr('zapísaných jedál'), '${s.mealCount}'),
            stat(tr('dní so záznamom'), '${s.loggedDays} / $total'),
          ],
        ),
      ),
    ];
  }

  List<pw.Widget> _development() {
    final days = engine.daily(_filter);
    if (days.every((d) => d.count == 0)) return const [];
    final weekly = days.length > 45;
    final bars = <(String, double?)>[];
    if (weekly) {
      final weeks = <String, List<IntensityPoint>>{};
      for (final d in days) {
        weeks.putIfAbsent(d.day!.startOfWeek.dayKey, () => []).add(d);
      }
      for (final MapEntry(:key, :value) in weeks.entries) {
        final entries = [for (final p in value) ...p.entries];
        bars.add((Fmt.dayMonth(dayFromKey(key)), IntensityPoint(entries: entries).average));
      }
    } else {
      bars.addAll([for (final d in days) (Fmt.dayMonth(d.day!), d.average)]);
    }
    return [
      _keep(_chartHeight),
      _title(
        tr('Vývoj intenzity'),
        weekly ? tr('Priemerná intenzita po týždňoch') : tr('Priemerná intenzita po dňoch'),
      ),
      _barChart(bars, 10),
    ];
  }

  pw.Widget _barChart(List<(String, double?)> bars, double top) {
    const height = 110.0;
    final every = max(1, (bars.length / 12).ceil());
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(
          width: 22,
          height: height,
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              for (final v in [top, top / 2, 0])
                pw.Text(
                  Fmt.number(v),
                  style: const pw.TextStyle(fontSize: 7, color: _muted, lineSpacing: 0),
                ),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Column(
            children: [
              pw.Container(
                height: height,
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    top: pw.BorderSide(color: _line, width: 0.5),
                    bottom: pw.BorderSide(color: _line, width: 0.8),
                  ),
                ),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    for (final (_, value) in bars)
                      pw.Expanded(
                        // Days without records stay empty.
                        child: (value ?? 0) == 0
                            ? pw.SizedBox()
                            : pw.Center(
                                heightFactor: 1,
                                child: pw.Container(
                                  width: min(16, 400 / bars.length * 0.65),
                                  height: value! / top * (height - 2),
                                  color: _blue,
                                ),
                              ),
                      ),
                  ],
                ),
              ),
              pw.SizedBox(height: 3),
              pw.Row(
                children: [
                  for (var i = 0; i < bars.length; i += every)
                    pw.Expanded(
                      flex: min(every, bars.length - i),
                      child: pw.Text(
                        bars[i].$1,
                        maxLines: 1,
                        textAlign: every == 1 ? pw.TextAlign.center : pw.TextAlign.left,
                        style: const pw.TextStyle(fontSize: 7, color: _muted),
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

  pw.Widget _table(List<String> headers, List<List<String>> rows, {Map<int, double>? flex}) =>
      pw.TableHelper.fromTextArray(
        headers: headers,
        data: rows,
        border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: _line, width: 0.5),
          bottom: pw.BorderSide(color: _line, width: 0.5),
        ),
        headerStyle: pw.TextStyle(fontSize: 8, color: _muted, fontWeight: pw.FontWeight.bold),
        cellStyle: const pw.TextStyle(fontSize: 9),
        cellPadding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        headerAlignment: pw.Alignment.centerLeft,
        cellAlignment: pw.Alignment.centerLeft,
        columnWidths: flex == null
            ? null
            : {for (final e in flex.entries) e.key: pw.FlexColumnWidth(e.value)},
      );

  List<pw.Widget> _frequency() {
    final data = engine.frequency(_filter);
    if (data.isEmpty) return const [];
    return _tableSection(
      tr('Prehľad ťažkostí'),
      null,
      [tr('Symptóm'), tr('Počet'), tr('Priemerná intenzita'), tr('Najvyššia')],
      [
        for (final f in data)
          [
            f.name,
            '${f.count}',
            Fmt.number(f.average),
            '${f.entries.map((e) => e.intensity).reduce(max)}',
          ],
      ],
      flex: const {0: 2.4, 1: 1, 2: 1.4, 3: 1},
    );
  }

  List<pw.Widget> _associations() {
    List<List<String>> rows(List<Association> data) => [
      for (final a in data)
        [
          a.factor.label,
          '${a.withFactorFollowed} / ${a.withFactor} (${Fmt.percent(a.rate)})',
          '${a.othersFollowed} / ${a.others} (${Fmt.percent(a.otherRate)})',
          a.evidence.label,
        ],
    ];
    final factors = engine.factorAssociations(_filter);
    final foods = engine
        .foodAssociations(_filter)
        .where((a) => a.evidence != EvidenceLevel.insufficient)
        .take(10)
        .toList();
    if (factors.isEmpty && foods.isEmpty) return const [];
    final note = tr(
      'Podiel jedál, po ktorých do {h} h nasledovali zaznamenané ťažkosti. '
      'Súvis v čase nie je dôkazom príčiny.',
      {'h': engine.window.inHours},
    );
    List<String> headers(String first) => [
      first,
      tr('Jedlá s touto zložkou'),
      tr('Ostatné jedlá'),
      tr('Množstvo údajov'),
    ];
    const flex = {0: 2.0, 1: 1.6, 2: 1.4, 3: 1.4};
    return [
      if (factors.isNotEmpty)
        ..._tableSection(
          tr('Vlastnosti jedál a ťažkosti'),
          note,
          headers(tr('Vlastnosť')),
          rows(factors),
          flex: flex,
        ),
      if (foods.isNotEmpty)
        ..._tableSection(
          tr('Potraviny a ťažkosti'),
          tr('Desať potravín s najväčším rozdielom.'),
          headers(tr('Potravina')),
          rows(foods),
          flex: flex,
        ),
    ];
  }

  List<pw.Widget> _onset() {
    final data = engine.onset(_filter);
    final total = data.fold(0, (s, b) => s + b.links.length);
    if (total == 0) return const [];
    final highest = data.map((b) => b.links.length).reduce(max);
    return [
      _keep(_chartHeight),
      _title(
        tr('Čas medzi jedlom a ťažkosťami'),
        tr('Počet záznamov podľa minút od posledného jedla, spolu {n}', {'n': total}),
      ),
      _barChart([
        for (final b in data) ('${b.fromMinutes}–${b.toMinutes}', b.links.length.toDouble()),
      ], highest.isOdd ? highest + 1.0 : highest.toDouble()),
    ];
  }

  List<pw.Widget> _nutrition() {
    final data = engine
        .nutrients(_filter)
        .where((n) => n.followed != null && n.others != null)
        .toList();
    if (data.isEmpty) return const [];
    return _tableSection(
      tr('Výživa jedál'),
      tr('Priemer na jedlo z orientačných hodnôt, v zátvorke počet jedál.'),
      [tr('Živina'), tr('Nasledovali ťažkosti'), tr('Bez ťažkostí')],
      [
        for (final n in data)
          [
            n.nutrient.label,
            '${Fmt.number(n.followed, decimals: n.nutrient.decimals)} ${n.nutrient.unit} (${n.followedCount})',
            '${Fmt.number(n.others, decimals: n.nutrient.decimals)} ${n.nutrient.unit} (${n.othersCount})',
          ],
      ],
    );
  }

  List<pw.Widget> _medication() {
    final groups = <String, List<String?>>{};
    for (final s in engine.symptoms(_filter)) {
      if (s.medication.isEmpty) continue;
      groups.putIfAbsent(s.medication, () => []).add(s.reliefAfterMedication?.label);
    }
    if (groups.isEmpty) return const [];
    return _tableSection(
      tr('Užité lieky a prípravky'),
      tr('Podľa vlastného záznamu pri ťažkostiach.'),
      [tr('Názov'), tr('Počet záznamov'), tr('Zaznamenaná úľava')],
      [
        for (final MapEntry(:key, :value) in groups.entries)
          [
            key,
            '${value.length}',
            () {
              final counts = <String, int>{};
              for (final v in value.nonNulls) {
                counts[v] = (counts[v] ?? 0) + 1;
              }
              return counts.isEmpty
                  ? '–'
                  : counts.entries.map((e) => '${e.key} ${e.value}×').join(', ');
            }(),
          ],
      ],
      flex: const {0: 1.6, 1: 1, 2: 2.6},
    );
  }

  List<pw.Widget> _notes() {
    final notes = [
      for (final s in engine.symptoms(_filter))
        if (s.notes.isNotEmpty) (s.startedAt, '${s.typeName}: ${s.notes}'),
      for (final m in engine.meals(_filter))
        if (m.notes.isNotEmpty) (m.consumedAt, '${m.name}: ${m.notes}'),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    if (notes.isEmpty) return const [];
    return [
      _keep(90),
      _title(tr('Poznámky')),
      for (final (at, text) in notes)
        pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 4),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(
                width: 84,
                child: pw.Text(
                  '${Fmt.date(at)} ${Fmt.time(at)}',
                  style: const pw.TextStyle(fontSize: 8, color: _muted),
                ),
              ),
              pw.Expanded(child: pw.Text(text)),
            ],
          ),
        ),
    ];
  }

  List<pw.Widget> _list() {
    final entries = engine.symptoms(_filter);
    if (entries.isEmpty) return const [];
    return _tableSection(
      tr('Všetky záznamy ťažkostí'),
      null,
      [tr('Dátum'), tr('Čas'), tr('Symptóm'), tr('Intenzita'), tr('Trvanie'), tr('Liek')],
      [
        for (final s in entries)
          [
            Fmt.date(s.startedAt),
            Fmt.time(s.startedAt),
            s.typeName,
            '${s.intensity}',
            s.duration == null ? '–' : Fmt.duration(s.duration!),
            s.medication.isEmpty ? '–' : s.medication,
          ],
      ],
      flex: const {0: 1.2, 1: 0.8, 2: 2, 3: 0.9, 4: 1, 5: 1.6},
    );
  }

  List<pw.Widget> _limits() => [
    _keep(90),
    _title(tr('Ako čítať tento prehľad')),
    pw.Text(
      tr(
        'Údaje si používateľka zapisovala sama a môžu byť neúplné. Nutričné hodnoty sú '
        'orientačné. Častejší výskyt ťažkostí po niektorom jedle neznamená, že ich jedlo '
        'spôsobilo. Tolerancia je individuálna a ťažkosti môžu mať aj iné príčiny.',
      ),
      style: const pw.TextStyle(color: _muted),
    ),
  ];
}
