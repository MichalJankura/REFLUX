import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPageTransitionsBuilder, CupertinoThemeData;
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_metrics.dart';
import 'app_typography.dart';

abstract final class AppTheme {
  static final light = _build(AppColors.light, Brightness.light);
  static final dark = _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final t = AppTypography(c);
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.accent,
      onPrimary: c.onAccent,
      secondary: c.accent,
      onSecondary: c.onAccent,
      error: c.danger,
      onError: c.onAccent,
      surface: c.surface,
      onSurface: c.label,
      onSurfaceVariant: c.label2,
      outline: c.separator,
      outlineVariant: c.separator,
    );
    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      extensions: [c],
      fontFamily: AppTypography.fontFamily,
      fontFamilyFallback: AppTypography.fontFallback,
      scaffoldBackgroundColor: c.background,
      canvasColor: c.background,
      dividerColor: c.separator,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: c.accent.withValues(alpha: 0.15),
      cupertinoOverrideTheme: CupertinoThemeData(brightness: brightness, primaryColor: c.accent),
      textTheme: TextTheme(
        bodyLarge: t.body,
        bodyMedium: t.callout,
        bodySmall: t.footnote,
        titleLarge: t.title2,
        titleMedium: t.headline,
        labelLarge: t.headline,
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final platform in TargetPlatform.values)
            platform: platform == TargetPlatform.windows
                ? const FadeForwardsPageTransitionsBuilder()
                : const CupertinoPageTransitionsBuilder(),
        },
      ),
      tooltipTheme: TooltipThemeData(
        waitDuration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          color: c.label.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(Radii.s),
        ),
        textStyle: t.caption.colored(c.background),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.accent,
        selectionColor: c.accent.withValues(alpha: 0.25),
        selectionHandleColor: c.accent,
      ),
      sliderTheme: SliderThemeData(
        trackHeight: 5,
        activeTrackColor: c.accent,
        inactiveTrackColor: c.fillStrong,
        thumbColor: Colors.white,
        overlayShape: SliderComponentShape.noOverlay,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12, elevation: 2),
        activeTickMarkColor: Colors.transparent,
        inactiveTickMarkColor: Colors.transparent,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thickness: const WidgetStatePropertyAll(7),
        radius: const Radius.circular(4),
        thumbColor: WidgetStatePropertyAll(c.label3.withValues(alpha: 0.45)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: brightness == Brightness.light ? c.label : c.raised,
        contentTextStyle: t.callout.colored(
          brightness == Brightness.light ? c.background : c.label,
        ),
        actionTextColor:
            brightness == Brightness.light ? AppColors.dark.accent : c.accent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.m)),
        elevation: 6,
      ),
    );
  }
}

extension AppThemeX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
  AppTypography get text => AppTypography(colors);
}
