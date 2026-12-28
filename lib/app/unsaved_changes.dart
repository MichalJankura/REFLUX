import 'package:material_ui/material_ui.dart';

import '../core/l10n/tr.dart';
import '../core/widgets/widgets.dart';

/// Set by the open editor. The router asks before leaving, whichever way the
/// user leaves: back button, sidebar or keyboard shortcut.
abstract final class UnsavedChanges {
  static bool isDirty = false;

  static Future<bool> confirmLeave(BuildContext context) async {
    if (!isDirty) return true;
    final leave = await confirmDialog(
      context,
      title: tr('Zahodiť zmeny?'),
      message: tr('Úpravy, ktoré si neuložila, sa stratia.'),
      confirmLabel: tr('Zahodiť'),
      destructive: true,
    );
    if (leave) isDirty = false;
    return leave;
  }
}
