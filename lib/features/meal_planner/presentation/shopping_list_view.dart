import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/shopping_list.dart';
import 'planner_providers.dart';

class ShoppingListView extends ConsumerStatefulWidget {
  const ShoppingListView({required this.week, super.key});

  final DateTime week;

  @override
  ConsumerState<ShoppingListView> createState() => _ShoppingListViewState();
}

class _ShoppingListViewState extends ConsumerState<ShoppingListView> {
  final _custom = TextEditingController();

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  static String _amount(ShoppingItem i) =>
      i.amount == null ? '' : '${Fmt.number(i.amount)} ${i.unit.label}';

  Future<void> _add() async {
    final name = _custom.text.trim();
    if (name.isEmpty) return;
    final ok = await runWithFeedback(() => ref
        .read(plannerRepositoryProvider)
        .saveShoppingItem(widget.week, ShoppingItem.custom(name)));
    if (ok) _custom.clear();
  }

  Future<void> _toggle(ShoppingItem i) => runWithFeedback(
        () => ref.read(plannerRepositoryProvider).saveShoppingItem(
              widget.week,
              ShoppingItem(
                key: i.key,
                name: i.name,
                amount: i.amount,
                unit: i.unit,
                isChecked: !i.isChecked,
                isCustom: i.isCustom,
                usedIn: i.usedIn,
              ),
            ),
      );

  Future<void> _export(List<ShoppingItem> items) => runWithFeedback(() async {
        final text = StringBuffer(
          '${tr('Nákupný zoznam')} ${Fmt.dayMonth(widget.week)}\r\n\r\n',
        );
        for (final i in items) {
          text.write('[${i.isChecked ? 'x' : ' '}] ${i.name}  ${_amount(i)}\r\n');
        }
        final saved = await ref.read(fileExchangeProvider).save(
              name: 'nakup.txt',
              bytes: utf8.encode('\uFEFF$text'),
              mimeType: 'text/plain',
            );
        if (saved) showAppMessage(tr('Zoznam je uložený do súboru.'));
      });

  @override
  Widget build(BuildContext context) => AsyncView(
        value: ref.watch(shoppingListProvider(widget.week)),
        builder: (items) {
          final open = items.where((i) => !i.isChecked).toList();
          final done = items.where((i) => i.isChecked).toList();
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _custom,
                          hint: tr('Pridať vlastnú položku'),
                          maxLength: 80,
                          onSubmitted: (_) => _add(),
                        ),
                      ),
                      const SizedBox(width: Space.s),
                      AppIconButton(
                        icon: Icons.add_rounded,
                        tooltip: tr('Pridať položku'),
                        filled: true,
                        onPressed: _add,
                      ),
                      AppIconButton(
                        icon: Icons.ios_share_rounded,
                        tooltip: tr('Uložiť zoznam do súboru'),
                        onPressed: items.isEmpty ? null : () => _export(items),
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.l),
                  if (items.isEmpty)
                    AppEmptyState(
                      icon: Icons.shopping_basket_outlined,
                      title: tr('Zoznam je prázdny'),
                      message: tr('Vytvorí sa z ingrediencií jedál naplánovaných na tento týždeň.'),
                    ),
                  if (open.isNotEmpty)
                    AppListGroup(
                      header: tr('Kúpiť ({n})', {'n': open.length}),
                      footer: tr('Rovnaké položky sú spočítané. Už zjedené jedlá sa nezapočítavajú.'),
                      children: [for (final i in open) _row(i)],
                    ),
                  if (done.isNotEmpty) ...[
                    const SizedBox(height: Space.l),
                    AppListGroup(
                      header: tr('Hotovo ({n})', {'n': done.length}),
                      children: [for (final i in done) _row(i)],
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      );

  Widget _row(ShoppingItem i) {
    final c = context.colors;
    return AppListRow(
      key: ValueKey(i.key),
      leading: Icon(
        i.isChecked ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
        color: i.isChecked ? c.positive : c.label3,
        semanticLabel: i.isChecked ? tr('kúpené') : tr('nekúpené'),
      ),
      title: i.name,
      subtitle: i.usedIn.isEmpty ? null : i.usedIn.join(', '),
      onTap: () => _toggle(i),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_amount(i), style: context.text.callout.tabular),
          if (i.isCustom)
            AppIconButton(
              icon: Icons.close_rounded,
              tooltip: tr('Odstrániť {n}', {'n': i.name}),
              color: c.label3,
              size: 18,
              onPressed: () => runWithFeedback(() => ref
                  .read(plannerRepositoryProvider)
                  .deleteShoppingItem(widget.week, i.key)),
            ),
        ],
      ),
    );
  }
}
