import 'package:flutter/widgets.dart';

/// 4-point spacing scale.
abstract final class Space {
  static const xs = 4.0;
  static const s = 8.0;
  static const m = 12.0;
  static const l = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
}

/// Corner radii; nested elements use the next smaller step.
abstract final class Radii {
  static const s = 8.0;
  static const m = 12.0;
  static const l = 18.0;
  static const xl = 24.0;
}

abstract final class Motion {
  static const fast = Duration(milliseconds: 140);
  static const normal = Duration(milliseconds: 240);
  static const curve = Curves.easeOutCubic;
}

enum WindowSize {
  /// Phones: bottom navigation, single column.
  compact,

  /// Tablets and narrow windows: icon rail.
  medium,

  /// Desktop: full sidebar, multiple columns.
  expanded;

  static WindowSize of(BuildContext context) => forWidth(MediaQuery.sizeOf(context).width);

  static WindowSize forWidth(double width) => width < 720
      ? compact
      : width < 1080
          ? medium
          : expanded;
}

extension WindowSizeX on BuildContext {
  WindowSize get windowSize => WindowSize.of(this);
  bool get isCompact => windowSize == WindowSize.compact;
}
