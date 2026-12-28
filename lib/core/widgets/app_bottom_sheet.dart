import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';
import 'app_dialog.dart';

/// Content of a sheet: title bar, scrollable body and pinned actions.
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    required this.title,
    required this.child,
    this.footer,
    this.scrollable = true,
    super.key,
  });

  final String title;
  final Widget child;
  final Widget? footer;

  /// False when [child] brings its own scroll view.
  final bool scrollable;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (context.isCompact)
            Center(
              child: Container(
                width: 38,
                height: 5,
                margin: const EdgeInsets.only(top: Space.s),
                decoration: BoxDecoration(
                  color: context.colors.fillStrong,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.xl, Space.m, Space.m, Space.s),
            child: Row(
              children: [
                Expanded(child: Text(title, style: context.text.title2)),
                AppIconButton(
                  icon: Icons.close_rounded,
                  tooltip: tr('Zavrieť'),
                  filled: true,
                  size: 18,
                  color: context.colors.label2,
                  onPressed: () => Navigator.maybePop(context),
                ),
              ],
            ),
          ),
          Flexible(
            child: scrollable
                ? SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(Space.xl, Space.s, Space.xl, Space.xl),
                    child: child,
                  )
                : child,
          ),
          if (footer != null)
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: context.colors.separator, width: 0.7)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Space.xl, Space.m, Space.xl, Space.l),
                child: footer,
              ),
            ),
        ],
      );
}

/// Bottom sheet on phones, centred panel on larger windows.
Future<T?> showAppSheet<T>(
  BuildContext context,
  WidgetBuilder builder, {
  double maxWidth = 560,
}) {
  final c = context.colors;
  final height = MediaQuery.sizeOf(context).height;
  if (context.isCompact) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      useSafeArea: true,
      backgroundColor: c.raised,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      clipBehavior: Clip.antiAlias,
      constraints: BoxConstraints(maxHeight: height * 0.94),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.xl)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SafeArea(top: false, child: builder(context)),
      ),
    );
  }
  return showAppDialog<T>(
    context,
    (context) => Dialog(
      backgroundColor: c.raised,
      elevation: 24,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.xl)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: height * 0.88),
        child: builder(context),
      ),
    ),
  );
}
