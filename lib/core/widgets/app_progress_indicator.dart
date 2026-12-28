import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import '../theme/app_theme.dart';

/// Spinner, or a horizontal bar when [value] is given through [AppProgressBar].
class AppProgressIndicator extends StatelessWidget {
  const AppProgressIndicator({this.size = 24, this.color, super.key});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
        dimension: size,
        child: CircularProgressIndicator(
          strokeWidth: size < 20 ? 2 : 2.6,
          strokeCap: StrokeCap.round,
          color: color ?? context.colors.label3,
          semanticsLabel: tr('Načítava sa'),
        ),
      );
}

class AppProgressBar extends StatelessWidget {
  const AppProgressBar({required this.value, this.color, this.height = 6, super.key});

  /// 0–1.
  final double value;
  final Color? color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final fill = color ?? context.colors.accent;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1),
        minHeight: height,
        color: fill,
        backgroundColor: fill.withValues(alpha: 0.14),
      ),
    );
  }
}
