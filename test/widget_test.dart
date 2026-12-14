import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/theme_controller.dart';

void main() {
  test('Theme starts in light mode and toggles to dark and back', () {
    final controller = ThemeController();
    expect(controller.value, ThemeMode.light);
    controller.toggle();
    expect(controller.value, ThemeMode.dark);
    controller.toggle();
    expect(controller.value, ThemeMode.light);
  });

  test('Colour tokens blend halfway between light and dark', () {
    final mid = AppColors.light.lerp(AppColors.dark, 0.5);
    expect(
      mid.background,
      Color.lerp(AppColors.light.background, AppColors.dark.background, 0.5),
    );
  });
}
