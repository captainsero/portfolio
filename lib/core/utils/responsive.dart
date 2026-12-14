import 'package:flutter/widgets.dart';

enum ScreenType { mobile, tablet, desktop }

/// Breakpoints and fluid sizing. Replaces the old static `ScreenSize`.
extension ResponsiveContext on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);

  ScreenType get screenType {
    final width = screenSize.width;
    if (width < 700) return ScreenType.mobile;
    if (width < 1100) return ScreenType.tablet;
    return ScreenType.desktop;
  }

  bool get isMobile => screenType == ScreenType.mobile;
  bool get isDesktop => screenType == ScreenType.desktop;

  /// Left and right page edge. The same on every section.
  double get gutter => switch (screenType) {
    ScreenType.mobile => 20.0,
    ScreenType.tablet => 40.0,
    ScreenType.desktop => 64.0,
  };

  /// A value that grows smoothly from [min] at 390px wide to [max] at 1440px,
  /// and stays clamped outside that range.
  double fluid(double min, double max) {
    final t = ((screenSize.width - 390) / (1440 - 390))
        .clamp(0.0, 1.0)
        .toDouble();
    return min + (max - min) * t;
  }
}
