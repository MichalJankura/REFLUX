import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/app_shell.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';

/// Sections that do not fit into the bottom bar on phones.
class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(profileProvider).value?.nickname ?? '';
    return AppPage(
      title: tr('Viac'),
      isDetail: true,
      maxWidth: 640,
      children: [
        AppListGroup(
          children: [
            AppListRow(
              leading: ProfileAvatar(name: name),
              title: name.isEmpty ? tr('Môj profil') : name,
              subtitle: tr('Profil, spúšťače a ciele'),
              showChevron: true,
              onTap: () => context.push(Routes.profile),
            ),
          ],
        ),
        AppListGroup(
          indent: 70,
          children: [
            for (final item in secondaryNavigation)
              AppListRow(
                leading: IconTile(item.selectedIcon),
                title: item.label,
                showChevron: true,
                onTap: () => context.push(item.route),
              ),
            AppListRow(
              leading: const IconTile(Icons.ios_share_rounded),
              title: tr('Export a zálohy'),
              showChevron: true,
              onTap: () => context.push(Routes.export),
            ),
          ],
        ),
      ],
    );
  }
}
