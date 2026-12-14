import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/theme/app_colors.dart';

abstract final class AppTheme {
  static final ThemeData light = _build(Brightness.light, AppColors.light);
  static final ThemeData dark = _build(Brightness.dark, AppColors.dark);

  static ThemeData _build(Brightness brightness, AppColors c) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: Palette.bronze,
          brightness: brightness,
        ).copyWith(
          primary: c.inverse,
          onPrimary: c.onInverse,
          secondary: c.accent,
          surface: c.background,
          onSurface: c.ink,
          outline: c.line,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.background,
      canvasColor: c.background,
      iconTheme: IconThemeData(color: c.ink),
      // Browser surfaces carry the palette too: selection, caret, scrollbar.
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.accent,
        selectionColor: c.accent.withValues(alpha: 0.3),
        selectionHandleColor: c.accent,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(c.ink.withValues(alpha: 0.3)),
        thickness: const WidgetStatePropertyAll(6),
        radius: const Radius.circular(8),
        crossAxisMargin: 3,
      ),
      // No Material ink ripples: every control here draws its own states.
      splashFactory: NoSplash.splashFactory,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: c.accent.withValues(alpha: 0.2),
      extensions: <ThemeExtension<dynamic>>[c],
    );
  }
}
