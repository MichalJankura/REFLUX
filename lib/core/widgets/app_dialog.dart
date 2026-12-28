import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';

/// Centred modal panel.
class AppDialog extends StatelessWidget {
  const AppDialog({
    required this.title,
    required this.child,
    this.actions = const [],
    this.maxWidth = 420,
    super.key,
  });

  final String title;
  final Widget child;
  final List<Widget> actions;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Dialog(
        backgroundColor: context.colors.raised,
        elevation: 24,
        insetPadding: const EdgeInsets.all(Space.xl),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.xl)),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: const EdgeInsets.all(Space.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.text.title2),
                const SizedBox(height: Space.s),
                Flexible(child: SingleChildScrollView(child: child)),
                if (actions.isNotEmpty) ...[
                  const SizedBox(height: Space.xl),
                  Row(
                    children: [
                      for (final (i, action) in actions.indexed) ...[
                        if (i > 0) const SizedBox(width: Space.m),
                        Expanded(child: action),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      );
}

Future<T?> showAppDialog<T>(BuildContext context, WidgetBuilder builder) => showDialog<T>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: builder(context),
      ),
    );

/// Returns true only when the user explicitly confirmed.
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async =>
    await showAppDialog<bool>(
      context,
      (context) => AppDialog(
        title: title,
        actions: [
          AppButton(
            label: tr('Zrušiť'),
            style: AppButtonStyle.secondary,
            onPressed: () => Navigator.pop(context, false),
          ),
          AppButton(
            label: confirmLabel,
            style: destructive ? AppButtonStyle.destructive : AppButtonStyle.primary,
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
        child: Text(message, style: context.text.subhead),
      ),
    ) ??
    false;
