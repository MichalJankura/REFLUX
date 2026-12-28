import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../extensions/date_time_x.dart';
import '../l10n/tr.dart';
import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import '../utils/formatters.dart';
import 'app_bottom_sheet.dart';
import 'app_button.dart';
import 'app_chip.dart';
import 'app_text_field.dart';
import 'pressable.dart';

/// Field that opens [showAppDatePicker].
class AppDatePicker extends StatelessWidget {
  const AppDatePicker({
    required this.label,
    required this.value,
    required this.onChanged,
    this.withTime = true,
    this.allowFuture = false,
    this.onClear,
    this.placeholder,
    super.key,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final bool withTime;
  final bool allowFuture;
  final VoidCallback? onClear;
  final String? placeholder;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final text = value == null
        ? placeholder ?? tr('Nezadané')
        : withTime
            ? Fmt.dateTime(value!)
            : Fmt.relativeDay(value!);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(child: FieldLabel(label)),
        Pressable(
          semanticLabel: '$label: $text',
          onPressed: () async {
            final picked = await showAppDatePicker(
              context,
              title: label,
              initial: value ?? DateTime.now(),
              withTime: withTime,
              allowFuture: allowFuture,
            );
            if (picked != null) onChanged(picked);
          },
          builder: (context, {required hovered, required pressed}) => Container(
            constraints: const BoxConstraints(minHeight: 46),
            padding: const EdgeInsets.only(left: 14, right: 6),
            decoration: BoxDecoration(
              color: hovered ? c.fillStrong : c.fill,
              borderRadius: BorderRadius.circular(Radii.m),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today_rounded, size: 16, color: c.label3),
                const SizedBox(width: Space.m),
                Expanded(
                  child: Text(
                    text,
                    style: context.text.body.copyWith(color: value == null ? c.label3 : c.label),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (value != null && onClear != null)
                  IconButton(
                    tooltip: tr('Vymazať'),
                    onPressed: onClear,
                    icon: Icon(Icons.cancel_rounded, size: 18, color: c.label3),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Future<DateTime?> showAppDatePicker(
  BuildContext context, {
  required String title,
  required DateTime initial,
  bool withTime = true,
  bool allowFuture = false,
}) =>
    showAppSheet<DateTime>(
      context,
      maxWidth: 400,
      (_) => _PickerSheet(
        title: title,
        initial: initial,
        withTime: withTime,
        allowFuture: allowFuture,
      ),
    );

class _PickerSheet extends StatefulWidget {
  const _PickerSheet({
    required this.title,
    required this.initial,
    required this.withTime,
    required this.allowFuture,
  });

  final String title;
  final DateTime initial;
  final bool withTime;
  final bool allowFuture;

  @override
  State<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends State<_PickerSheet> {
  late DateTime _day = widget.initial.startOfDay;
  late DateTime _month = widget.initial.startOfMonth;
  late final _hour = TextEditingController(text: _two(widget.initial.hour));
  late final _minute = TextEditingController(text: _two(widget.initial.minute));
  String? _error;

  static String _two(int n) => n.toString().padLeft(2, '0');

  @override
  void dispose() {
    _hour.dispose();
    _minute.dispose();
    super.dispose();
  }

  void _setMoment(DateTime d) => setState(() {
        _day = d.startOfDay;
        _month = d.startOfMonth;
        _hour.text = _two(d.hour);
        _minute.text = _two(d.minute);
        _error = null;
      });

  void _submit() {
    final h = int.tryParse(_hour.text);
    final m = int.tryParse(_minute.text);
    if (widget.withTime && (h == null || m == null || h > 23 || m > 59)) {
      setState(() => _error = tr('Zadaj platný čas, napríklad 14:30.'));
      return;
    }
    final result = widget.withTime ? DateTime(_day.year, _day.month, _day.day, h!, m!) : _day;
    if (!widget.allowFuture && result.isAfter(DateTime.now())) {
      setState(() => _error = tr('Čas nemôže byť v budúcnosti.'));
      return;
    }
    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final today = DateTime.now().startOfDay;
    final firstCell = _month.startOfWeek;
    return AppBottomSheet(
      title: widget.title,
      footer: AppButton(label: tr('Potvrdiť'), expand: true, onPressed: _submit),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(Fmt.month(_month), style: context.text.headline)),
              AppIconButton(
                icon: Icons.chevron_left_rounded,
                tooltip: tr('Predchádzajúci mesiac'),
                onPressed: () => setState(() => _month = DateTime(_month.year, _month.month - 1)),
              ),
              AppIconButton(
                icon: Icons.chevron_right_rounded,
                tooltip: tr('Nasledujúci mesiac'),
                onPressed: () => setState(() => _month = DateTime(_month.year, _month.month + 1)),
              ),
            ],
          ),
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: Center(
                    child: Text(
                      Fmt.weekdayShort(DateTime(2024, 1, 1 + i)),
                      style: context.text.caption,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.xs),
          for (var week = 0; week < 6; week++)
            Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: () {
                      final day = firstCell.addDays(week * 7 + i);
                      final selected = day == _day;
                      final enabled = widget.allowFuture || !day.isAfter(today);
                      final color = selected
                          ? c.onAccent
                          : day == today
                              ? c.accent
                              : day.month == _month.month && enabled
                                  ? c.label
                                  : c.label3.withValues(alpha: enabled ? 0.8 : 0.4);
                      return Pressable(
                        radius: 20,
                        selected: selected,
                        semanticLabel: Fmt.fullDate(day),
                        onPressed: enabled
                            ? () => setState(() {
                                  _day = day;
                                  _month = day.startOfMonth;
                                  _error = null;
                                })
                            : null,
                        builder: (context, {required hovered, required pressed}) => Container(
                          height: 38,
                          alignment: Alignment.center,
                          margin: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selected
                                ? c.accent
                                : hovered
                                    ? c.fill
                                    : Colors.transparent,
                          ),
                          child: Text(
                            '${day.day}',
                            style: context.text.callout.tabular.copyWith(
                              color: color,
                              fontWeight: selected || day == today ? FontWeight.w600 : null,
                            ),
                          ),
                        ),
                      );
                    }(),
                  ),
              ],
            ),
          if (widget.withTime) ...[
            const SizedBox(height: Space.l),
            Row(
              children: [
                Expanded(child: Text(tr('Čas'), style: context.text.headline)),
                SizedBox(width: 64, child: _timeField(_hour, tr('Hodina'))),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(':', style: context.text.title3),
                ),
                SizedBox(width: 64, child: _timeField(_minute, tr('Minúta'))),
              ],
            ),
            const SizedBox(height: Space.m),
            Wrap(
              spacing: Space.s,
              runSpacing: Space.s,
              children: [
                AppChip(label: tr('Teraz'), onTap: () => _setMoment(DateTime.now())),
                for (final minutes in const [30, 60, 120])
                  AppChip(
                    label: tr('Pred {d}', {'d': Fmt.duration(Duration(minutes: minutes))}),
                    onTap: () =>
                        _setMoment(DateTime.now().subtract(Duration(minutes: minutes))),
                  ),
              ],
            ),
          ],
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: Space.m),
              child: Text(_error!, style: context.text.footnote.copyWith(color: c.danger)),
            ),
        ],
      ),
    );
  }

  Widget _timeField(TextEditingController controller, String label) => Semantics(
        label: label,
        child: TextField(
          controller: controller,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(2),
          ],
          onTap: () => controller.selection =
              TextSelection(baseOffset: 0, extentOffset: controller.text.length),
          onSubmitted: (_) => _submit(),
          style: context.text.title3.tabular,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: context.colors.fill,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Radii.m),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      );
}
