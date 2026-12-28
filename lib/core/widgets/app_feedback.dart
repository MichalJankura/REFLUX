import 'package:material_ui/material_ui.dart';

import '../errors/app_exception.dart';
import '../l10n/tr.dart';
import '../theme/app_metrics.dart';

/// Global so feedback survives closing the screen that caused it.
final appMessengerKey = GlobalKey<ScaffoldMessengerState>();

void showAppMessage(String message, {String? actionLabel, VoidCallback? onAction}) {
  final messenger = appMessengerKey.currentState;
  if (messenger == null) return;
  final width = MediaQuery.sizeOf(messenger.context).width;
  messenger
    ..clearSnackBars()
    ..showSnackBar(SnackBar(
      content: Text(message),
      width: width > 720 ? 460 : null,
      margin: width > 720 ? null : const EdgeInsets.all(Space.l),
      duration: Duration(seconds: onAction == null ? 3 : 6),
      persist: false,
      action: onAction == null
          ? null
          : SnackBarAction(label: actionLabel ?? tr('Späť'), onPressed: onAction),
    ));
}

/// Runs [action] and reports success or failure to the user.
Future<bool> runWithFeedback(
  Future<void> Function() action, {
  String? success,
  String? undoLabel,
  Future<void> Function()? onUndo,
}) async {
  try {
    await action();
    if (success != null) {
      showAppMessage(
        success,
        actionLabel: undoLabel,
        onAction: onUndo == null ? null : () => runWithFeedback(onUndo),
      );
    }
    return true;
  } catch (e) {
    showAppMessage(tr(userMessageFor(e)));
    return false;
  }
}
