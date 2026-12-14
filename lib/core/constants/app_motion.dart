import 'package:flutter/widgets.dart';

/// Motion tokens. Every curve and duration on the site comes from here.
abstract final class AppMotion {
  /// Strong ease-out: entrances, hovers, presses.
  static const Curve easeOut = Cubic(0.23, 1, 0.32, 1);

  /// Strong ease-in-out: movement across the screen (scroll-to-section).
  static const Curve easeInOut = Cubic(0.77, 0, 0.175, 1);

  static const Duration press = Duration(milliseconds: 140);
  static const Duration hover = Duration(milliseconds: 220);
  static const Duration theme = Duration(milliseconds: 360);
  static const Duration reveal = Duration(milliseconds: 820);
  static const Duration stagger = Duration(milliseconds: 70);
  static const Duration scrollTo = Duration(milliseconds: 900);

  /// True when the visitor asked the OS / browser for reduced motion.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}
