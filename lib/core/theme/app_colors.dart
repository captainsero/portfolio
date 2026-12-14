import 'package:material_ui/material_ui.dart';

/// The four brand colours, plus the tints derived from them.
///
/// Brand: charcoal 2C3639, slate 3F4E4F, bronze A27B5C, bone DCD7C9.
/// Every derived tint is a lighter or darker step of one of those four,
/// picked so text on it passes WCAG contrast.
abstract final class Palette {
  // Brand
  static const Color charcoal = Color(0xFF2C3639);
  static const Color slate = Color(0xFF3F4E4F);
  static const Color bronze = Color(0xFFA27B5C);
  static const Color bone = Color(0xFFDCD7C9);

  // Derived
  static const Color paper = Color(0xFFF2EFE7); // bone, lifted: light page
  static const Color paperRaised = Color(0xFFFAF8F3); // light raised surface
  static const Color charcoalRaised = Color(0xFF333F42); // dark raised surface
  static const Color bronzeDeep = Color(
    0xFF7E5C41,
  ); // bronze text on light (5.2:1)
  static const Color bronzeLight = Color(
    0xFFC49A77,
  ); // bronze text on dark (4.9:1)
  static const Color boneMuted = Color(
    0xFFB3AEA2,
  ); // secondary text on dark (5.6:1)
}

/// Semantic colour tokens. Widgets read these, never [Palette] directly,
/// so light and dark mode stay in sync and animate between each other.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.ink,
    required this.inkMuted,
    required this.accent,
    required this.accentText,
    required this.line,
    required this.inverse,
    required this.onInverse,
    required this.onInverseMuted,
    required this.accentOnInverse,
    required this.shadow,
  });

  /// Page ground.
  final Color background;

  /// Raised elements: floating buttons, menus.
  final Color surface;

  /// Banded sections (Skills).
  final Color surfaceAlt;

  /// Headings and primary text.
  final Color ink;

  /// Body copy and secondary text.
  final Color inkMuted;

  /// Bronze for large text, icons, rules and the progress line.
  final Color accent;

  /// Bronze safe for small text on [background] and [surface].
  final Color accentText;

  /// Hairlines and outlines.
  final Color line;

  /// Primary button and the Contact band.
  final Color inverse;
  final Color onInverse;
  final Color onInverseMuted;
  final Color accentOnInverse;

  /// Soft shadow colour.
  final Color shadow;

  static const AppColors light = AppColors(
    background: Palette.paper,
    surface: Palette.paperRaised,
    surfaceAlt: Palette.bone,
    ink: Palette.charcoal,
    inkMuted: Palette.slate,
    accent: Palette.bronze,
    accentText: Palette.bronzeDeep,
    line: Color(0x262C3639), // charcoal 15%
    inverse: Palette.charcoal,
    onInverse: Palette.paper,
    onInverseMuted: Palette.boneMuted,
    accentOnInverse: Palette.bronzeLight,
    shadow: Color(0x2E2C3639), // charcoal 18%
  );

  static const AppColors dark = AppColors(
    background: Palette.charcoal,
    surface: Palette.charcoalRaised,
    surfaceAlt: Palette.slate,
    ink: Palette.bone,
    inkMuted: Palette.boneMuted,
    accent: Palette.bronze,
    accentText: Palette.bronzeLight,
    line: Color(0x29DCD7C9), // bone 16%
    inverse: Palette.bone,
    onInverse: Palette.charcoal,
    onInverseMuted: Palette.slate,
    accentOnInverse: Palette.bronzeDeep,
    shadow: Color(0x66000000),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? ink,
    Color? inkMuted,
    Color? accent,
    Color? accentText,
    Color? line,
    Color? inverse,
    Color? onInverse,
    Color? onInverseMuted,
    Color? accentOnInverse,
    Color? shadow,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      accent: accent ?? this.accent,
      accentText: accentText ?? this.accentText,
      line: line ?? this.line,
      inverse: inverse ?? this.inverse,
      onInverse: onInverse ?? this.onInverse,
      onInverseMuted: onInverseMuted ?? this.onInverseMuted,
      accentOnInverse: accentOnInverse ?? this.accentOnInverse,
      shadow: shadow ?? this.shadow,
    );
  }

  /// Called every frame while the theme animates, so a mode switch
  /// cross-fades every colour on the page instead of snapping.
  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceAlt: mix(surfaceAlt, other.surfaceAlt),
      ink: mix(ink, other.ink),
      inkMuted: mix(inkMuted, other.inkMuted),
      accent: mix(accent, other.accent),
      accentText: mix(accentText, other.accentText),
      line: mix(line, other.line),
      inverse: mix(inverse, other.inverse),
      onInverse: mix(onInverse, other.onInverse),
      onInverseMuted: mix(onInverseMuted, other.onInverseMuted),
      accentOnInverse: mix(accentOnInverse, other.accentOnInverse),
      shadow: mix(shadow, other.shadow),
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
