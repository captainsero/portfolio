import 'package:material_ui/material_ui.dart';

/// Holds the current theme mode. Light is the default.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController() : super(ThemeMode.light);

  bool get isDark => value == ThemeMode.dark;

  void toggle() => value = isDark ? ThemeMode.light : ThemeMode.dark;
}

/// One instance for the whole app.
final ThemeController themeController = ThemeController();
