import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';

String formatTime(TimeOfDay t) => '${t.hour}:${t.minute.toString().padLeft(2, '0')}';

/// Picks a time of day in five-minute steps.
Future<TimeOfDay?> showTimeSheet(BuildContext context, String title, TimeOfDay initial) =>
    showAppSheet<TimeOfDay>(
      context,
      maxWidth: 420,
      (_) => _TimeSheet(title: title, initial: initial),
    );

class _TimeSheet extends StatefulWidget {
  const _TimeSheet({required this.title, required this.initial});

  final String title;
  final TimeOfDay initial;

  @override
  State<_TimeSheet> createState() => _TimeSheetState();
}

class _TimeSheetState extends State<_TimeSheet> {
  late int _hour = widget.initial.hour;
  late int _minute = widget.initial.minute;

  Widget _stepper(String label, int value, int step, int count, ValueChanged<int> set) {
    int wrap(int v) => (v % count + count) % count;
    return Column(
      children: [
        AppIconButton(
          icon: Icons.keyboard_arrow_up_rounded,
          tooltip: tr('{l}: viac', {'l': label}),
          filled: true,
          onPressed: () => setState(() => set(wrap(value - value % step + step))),
        ),
        SizedBox(
          width: 74,
          child: Semantics(
            label: label,
            child: Text(
              value.toString().padLeft(2, '0'),
              style: context.text.largeTitle.tabular,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        AppIconButton(
          icon: Icons.keyboard_arrow_down_rounded,
          tooltip: tr('{l}: menej', {'l': label}),
          filled: true,
          onPressed: () => setState(
            () => set(wrap(value % step == 0 ? value - step : value - value % step)),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => AppBottomSheet(
        title: widget.title,
        footer: AppButton(
          label: tr('Potvrdiť'),
          expand: true,
          onPressed: () => Navigator.pop(context, TimeOfDay(hour: _hour, minute: _minute)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _stepper(tr('Hodina'), _hour, 1, 24, (v) => _hour = v),
            Text(':', style: context.text.largeTitle),
            _stepper(tr('Minúta'), _minute, 5, 60, (v) => _minute = v),
          ],
        ),
      );
}
