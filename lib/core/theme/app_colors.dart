import 'package:material_ui/material_ui.dart';

/// Semantic colours. Widgets use roles only, never raw hex values.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.raised,
    required this.fill,
    required this.fillStrong,
    required this.separator,
    required this.label,
    required this.label2,
    required this.label3,
    required this.accent,
    required this.onAccent,
    required this.positive,
    required this.warning,
    required this.danger,
    required this.shadow,
    required this.series,
    required this.gridline,
  });

  /// Page plane.
  final Color background;

  /// Cards and grouped content.
  final Color surface;

  /// Sheets, dialogs, menus.
  final Color raised;

  /// Inputs, unselected chips.
  final Color fill;
  final Color fillStrong;
  final Color separator;
  final Color label;
  final Color label2;
  final Color label3;

  /// Interactive elements and information.
  final Color accent;
  final Color onAccent;
  final Color positive;
  final Color warning;
  final Color danger;
  final Color shadow;

  /// Categorical chart colours in fixed order (validated for colour blindness
  /// against [surface]); charts here never need more than three.
  final List<Color> series;
  final Color gridline;

  static const light = AppColors(
    background: Color(0xFFF5F5F7),
    surface: Color(0xFFFFFFFF),
    raised: Color(0xFFFFFFFF),
    fill: Color(0xFFEFEFF2),
    fillStrong: Color(0xFFE3E3E8),
    separator: Color(0x1F3C3C43),
    label: Color(0xFF1D1D1F),
    label2: Color(0xFF636368),
    label3: Color(0xFF85858B),
    accent: Color(0xFF2370CD),
    onAccent: Color(0xFFFFFFFF),
    positive: Color(0xFF2A7D50),
    warning: Color(0xFFA65E14),
    danger: Color(0xFFBF3F39),
    shadow: Color(0x0F1D1D1F),
    series: [Color(0xFF257DE0), Color(0xFFF47230), Color(0xFF00B894)],
    gridline: Color(0xFFE7E7EA),
  );

  static const dark = AppColors(
    background: Color(0xFF0E0E10),
    surface: Color(0xFF1C1C1E),
    raised: Color(0xFF252528),
    fill: Color(0xFF2C2C2F),
    fillStrong: Color(0xFF3A3A3E),
    separator: Color(0x33EBEBF5),
    label: Color(0xFFF5F5F7),
    label2: Color(0xFFA9A9B0),
    label3: Color(0xFF86868D),
    accent: Color(0xFF6AABF1),
    onAccent: Color(0xFF0B1B2E),
    positive: Color(0xFF63C08C),
    warning: Color(0xFFE3A35F),
    danger: Color(0xFFEC7F79),
    shadow: Color(0x00000000),
    series: [Color(0xFF338CED), Color(0xFFE76624), Color(0xFF00A888)],
    gridline: Color(0xFF313134),
  );

  /// Quiet background in the hue of [color].
  Color tint(Color color) => color.withValues(alpha: 0.12);

  /// Calm ramp for the 0–10 scale; never a saturated alarm red.
  Color intensity(num value) => switch (value) {
        <= 0 => label3,
        <= 3 => positive,
        <= 6 => warning,
        _ => danger,
      };

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      raised: mix(raised, other.raised),
      fill: mix(fill, other.fill),
      fillStrong: mix(fillStrong, other.fillStrong),
      separator: mix(separator, other.separator),
      label: mix(label, other.label),
      label2: mix(label2, other.label2),
      label3: mix(label3, other.label3),
      accent: mix(accent, other.accent),
      onAccent: mix(onAccent, other.onAccent),
      positive: mix(positive, other.positive),
      warning: mix(warning, other.warning),
      danger: mix(danger, other.danger),
      shadow: mix(shadow, other.shadow),
      series: [for (var i = 0; i < series.length; i++) mix(series[i], other.series[i])],
      gridline: mix(gridline, other.gridline),
    );
  }
}
