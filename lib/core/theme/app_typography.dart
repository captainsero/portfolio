import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/utils/responsive.dart';

/// Type scale. Newsreader (editorial serif) for headings, Hanken Grotesk for
/// everything you read or click. Sizes are fluid between phone and desktop.
abstract final class AppText {
  static const String serif = 'Newsreader';
  static const String sans = 'Hanken Grotesk';

  static TextStyle serifStyle({
    required double size,
    required Color color,
    FontWeight weight = FontWeight.w400,
    FontStyle style = FontStyle.normal,
    double height = 1.1,
    double tracking = -0.02,
  }) {
    return GoogleFonts.getFont(
      serif,
      fontSize: size,
      fontWeight: weight,
      fontStyle: style,
      height: height,
      letterSpacing: size * tracking,
      color: color,
    );
  }

  static TextStyle sansStyle({
    required double size,
    required Color color,
    FontWeight weight = FontWeight.w400,
    double height = 1.5,
    double tracking = 0,
  }) {
    return GoogleFonts.getFont(
      sans,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: size * tracking,
      color: color,
    );
  }

  /// Hero headline: 46px on a phone, 96px on desktop.
  static TextStyle display(BuildContext context, {Color? color}) => serifStyle(
    size: context.fluid(46, 96),
    color: color ?? context.colors.ink,
    height: 1.02,
    tracking: -0.03,
  );

  /// Section headings.
  static TextStyle h2(BuildContext context, {Color? color}) => serifStyle(
    size: context.fluid(36, 64),
    color: color ?? context.colors.ink,
    height: 1.05,
    tracking: -0.025,
  );

  /// Project titles.
  static TextStyle h3(BuildContext context, {Color? color}) => serifStyle(
    size: context.fluid(28, 38),
    color: color ?? context.colors.ink,
    height: 1.12,
    tracking: -0.015,
  );

  /// Small headings: principles, skill groups.
  static TextStyle h4(BuildContext context, {Color? color}) => serifStyle(
    size: 23,
    color: color ?? context.colors.ink,
    weight: FontWeight.w500,
    height: 1.25,
    tracking: -0.01,
  );

  static TextStyle bodyLarge(BuildContext context, {Color? color}) => sansStyle(
    size: context.fluid(17, 19),
    color: color ?? context.colors.inkMuted,
    height: 1.65,
  );

  static TextStyle body(BuildContext context, {Color? color}) => sansStyle(
    size: 16,
    color: color ?? context.colors.inkMuted,
    height: 1.65,
  );

  /// Nav links, buttons, contact values.
  static TextStyle label(BuildContext context, {Color? color}) => sansStyle(
    size: 15,
    color: color ?? context.colors.ink,
    weight: FontWeight.w600,
    height: 1.3,
    tracking: 0.005,
  );

  static TextStyle small(BuildContext context, {Color? color}) => sansStyle(
    size: 13.5,
    color: color ?? context.colors.inkMuted,
    weight: FontWeight.w500,
    height: 1.45,
  );

  /// Italic serif for the one emphasised word in a heading. Loads the real
  /// italic cut instead of slanting the upright.
  static TextStyle emphasis(TextStyle base, Color color) => GoogleFonts.getFont(
    serif,
    textStyle: base.copyWith(fontStyle: FontStyle.italic, color: color),
  );
}
