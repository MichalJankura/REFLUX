import 'dart:math';
import 'dart:ui';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';

/// Page scaffold: translucent pinned header and centred, width-limited content.
class AppPage extends StatelessWidget {
  const AppPage({
    required this.title,
    this.children = const [],
    this.slivers,
    this.actions = const [],
    this.maxWidth = 1160,
    this.isDetail = false,
    this.fallbackRoute = '/',
    this.bottomBar,
    this.spacing = Space.l,
    super.key,
  });

  final String title;

  /// Stacked with [spacing]. Use [slivers] for long lists instead.
  final List<Widget> children;
  final List<Widget>? slivers;
  final List<Widget> actions;
  final double maxWidth;

  /// Detail pages show a back button and a smaller title.
  final bool isDetail;

  /// Where "back" goes when there is nothing to pop.
  final String fallbackRoute;
  final Widget? bottomBar;
  final double spacing;

  static void goBack(BuildContext context, String fallback) =>
      context.canPop() ? context.pop() : context.go(fallback);

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: context.colors.background,
        body: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = max(
                    constraints.maxWidth < 720 ? Space.l : Space.xxl,
                    (constraints.maxWidth - maxWidth) / 2,
                  );
                  final content = slivers ??
                      [
                        SliverList.separated(
                          itemCount: children.length,
                          separatorBuilder: (_, _) => SizedBox(height: spacing),
                          itemBuilder: (_, i) => children[i],
                        ),
                      ];
                  return CustomScrollView(
                    slivers: [
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _HeaderDelegate(
                          title: title,
                          actions: actions,
                          isDetail: isDetail,
                          // Sections opened from "Viac" on phones can go back too.
                          showBack: isDetail || context.canPop(),
                          side: side,
                          topInset: MediaQuery.paddingOf(context).top,
                          onBack: () => goBack(context, fallbackRoute),
                        ),
                      ),
                      const SliverToBoxAdapter(child: SizedBox(height: Space.s)),
                      for (final sliver in content)
                        SliverPadding(
                          padding: EdgeInsets.symmetric(horizontal: side),
                          sliver: sliver,
                        ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: MediaQuery.paddingOf(context).bottom + Space.xxl,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            if (bottomBar != null)
              DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  border: Border(top: BorderSide(color: context.colors.separator, width: 0.7)),
                ),
                child: SafeArea(
                  top: false,
                  child: Center(
                    heightFactor: 1,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: min(maxWidth, 560)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Space.l,
                          vertical: Space.m,
                        ),
                        child: bottomBar,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  _HeaderDelegate({
    required this.title,
    required this.actions,
    required this.isDetail,
    required this.showBack,
    required this.side,
    required this.topInset,
    required this.onBack,
  });

  final String title;
  final List<Widget> actions;
  final bool isDetail;
  final bool showBack;
  final double side;
  final double topInset;
  final VoidCallback onBack;

  double get _height => topInset + (isDetail ? 60 : 72);

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final c = context.colors;
    final scrolled = overlapsContent || shrinkOffset > 0;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: AnimatedContainer(
          duration: Motion.fast,
          // The sliver requires the child to fill the declared extent.
          height: _height,
          padding: EdgeInsets.only(top: topInset, left: showBack ? side - 10 : side, right: side),
          decoration: BoxDecoration(
            color: c.background.withValues(alpha: scrolled ? 0.82 : 1),
            border: Border(
              bottom: BorderSide(
                color: scrolled ? c.separator : c.separator.withValues(alpha: 0),
                width: 0.7,
              ),
            ),
          ),
          child: Row(
            children: [
              if (showBack)
                AppIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  tooltip: tr('Späť'),
                  size: 18,
                  onPressed: onBack,
                ),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: isDetail ? context.text.title2 : context.text.largeTitle,
                  ),
                ),
              ),
              for (final action in actions) ...[const SizedBox(width: Space.s), action],
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_HeaderDelegate old) => true;
}

/// Lays out children in equal columns depending on the available width.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    required this.children,
    this.minItemWidth = 340,
    this.maxColumns = 3,
    this.spacing = Space.l,
    this.stretchLast = false,
    super.key,
  });

  final List<Widget> children;

  /// Widens the items of an incomplete last row to fill it.
  final bool stretchLast;
  final double minItemWidth;
  final int maxColumns;
  final double spacing;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final columns = ((constraints.maxWidth + spacing) / (minItemWidth + spacing))
              .floor()
              .clamp(1, maxColumns);
          return Column(
            children: [
              for (var row = 0; row < children.length; row += columns) ...[
                if (row > 0) SizedBox(height: spacing),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < columns; i++)
                        if (row + i < children.length || !stretchLast) ...[
                          if (i > 0) SizedBox(width: spacing),
                          Expanded(
                            child: row + i < children.length
                                ? children[row + i]
                                : const SizedBox.shrink(),
                          ),
                        ],
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      );
}

/// Main and side column on wide windows, stacked otherwise.
class TwoPane extends StatelessWidget {
  const TwoPane({
    required this.main,
    required this.side,
    this.breakpoint = 860,
    this.sideWidth = 360,
    super.key,
  });

  final List<Widget> main;
  final List<Widget> side;
  final double breakpoint;
  final double sideWidth;

  static Widget _stack(List<Widget> items) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, item) in items.indexed) ...[
            if (i > 0) const SizedBox(height: Space.l),
            item,
          ],
        ],
      );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth < breakpoint
            ? _stack([...main, ...side])
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _stack(main)),
                  const SizedBox(width: Space.l),
                  SizedBox(width: sideWidth, child: _stack(side)),
                ],
              ),
      );
}
