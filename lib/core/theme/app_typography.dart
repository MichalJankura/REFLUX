import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Type scale modelled on the Apple text styles. SF Pro is only licensed for
/// Apple platforms, so each platform uses its own system sans.
@immutable
class AppTypography {
  AppTypography(AppColors c)
      : largeTitle = _style(30, FontWeight.w700, c.label, -0.6, 1.15),
        title1 = _style(24, FontWeight.w700, c.label, -0.4, 1.2),
        title2 = _style(20, FontWeight.w600, c.label, -0.3, 1.25),
        title3 = _style(17, FontWeight.w600, c.label, -0.2, 1.3),
        headline = _style(15.5, FontWeight.w600, c.label, -0.1, 1.35),
        body = _style(15.5, FontWeight.w400, c.label, -0.1, 1.45),
        callout = _style(14.5, FontWeight.w400, c.label, 0, 1.4),
        subhead = _style(14, FontWeight.w400, c.label2, 0, 1.4),
        footnote = _style(13, FontWeight.w400, c.label2, 0, 1.35),
        caption = _style(12, FontWeight.w500, c.label2, 0.05, 1.3);

  final TextStyle largeTitle;
  final TextStyle title1;
  final TextStyle title2;
  final TextStyle title3;
  final TextStyle headline;
  final TextStyle body;
  final TextStyle callout;
  final TextStyle subhead;
  final TextStyle footnote;
  final TextStyle caption;

  /// Null lets iOS/macOS use SF Pro and Android its system font.
  static String? get fontFamily => switch (defaultTargetPlatform) {
        TargetPlatform.windows => 'Segoe UI Variable',
        _ => null,
      };

  static const fontFallback = ['Segoe UI', 'Roboto', 'Helvetica Neue', 'Arial'];

  static TextStyle _style(
    double size,
    FontWeight weight,
    Color color,
    double spacing,
    double height,
  ) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: spacing,
        height: height,
        leadingDistribution: TextLeadingDistribution.even,
      );
}

extension TextStyleX on TextStyle {
  /// Equal-width digits for columns of numbers.
  TextStyle get tabular => copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
  TextStyle colored(Color color) => copyWith(color: color);
  TextStyle get semibold => copyWith(fontWeight: FontWeight.w600);
}
