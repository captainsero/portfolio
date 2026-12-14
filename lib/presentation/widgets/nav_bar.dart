import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/circle_icon_button.dart';
import 'package:portfolio/core/widgets/hover_link.dart';
import 'package:portfolio/core/widgets/interactive.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/core/widgets/section_shell.dart';
import 'package:portfolio/presentation/widgets/mobile_menu.dart';
import 'package:portfolio/presentation/widgets/theme_toggle.dart';

/// Fixed top bar. Transparent over the hero; once you scroll it gains a
/// frosted ground and a hairline, a bronze line tracks reading progress,
/// and the current section's link stays underlined.
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.scrolled,
    required this.progress,
    required this.active,
    required this.onNavigate,
    required this.onHome,
  });

  static const List<String> sections = [
    'About',
    'Experience',
    'Work',
    'Skills',
    'Contact',
  ];

  static double heightOf(BuildContext context) => context.isMobile ? 64 : 76;

  /// Below this width the links move into the full-screen menu, so the bar
  /// never has to squeeze them.
  static const double inlineLinksMinWidth = 880;

  final ValueListenable<bool> scrolled;
  final ValueListenable<double> progress;
  final ValueListenable<int> active;
  final ValueChanged<int> onNavigate;
  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final gutter = context.gutter;
    final inline = context.screenSize.width >= inlineLinksMinWidth;

    final content = SizedBox(
      height: heightOf(context),
      child: Align(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: SectionShell.maxContent + gutter * 2,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: gutter),
            child: Row(
              children: [
                _Wordmark(onTap: onHome),
                const Spacer(),
                if (inline) ...[
                  ValueListenableBuilder<int>(
                    valueListenable: active,
                    builder: (context, current, _) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var i = 0; i < sections.length; i++)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: HoverLink(
                              label: sections[i],
                              active: i == current,
                              style: AppText.label(context),
                              onTap: () => onNavigate(i),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 18),
                  const ThemeToggle(),
                ] else ...[
                  const ThemeToggle(),
                  const SizedBox(width: 10),
                  CircleIconButton(
                    semanticLabel: 'Open menu',
                    onTap: () => showMobileMenu(
                      context,
                      active: active.value,
                      onNavigate: onNavigate,
                    ),
                    iconBuilder: (color) =>
                        Icon(Icons.menu_rounded, size: 22, color: color),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    return Reveal(
      type: RevealType.fade,
      duration: const Duration(milliseconds: 600),
      child: ValueListenableBuilder<bool>(
        valueListenable: scrolled,
        child: content,
        builder: (context, isScrolled, child) {
          return ClipRect(
            child: BackdropFilter(
              enabled: isScrolled,
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: AnimatedContainer(
                duration: AppMotion.hover,
                curve: AppMotion.easeOut,
                decoration: BoxDecoration(
                  color: c.background.withValues(alpha: isScrolled ? 0.84 : 0),
                  border: Border(
                    bottom: BorderSide(
                      color: isScrolled ? c.line : c.line.withValues(alpha: 0),
                    ),
                  ),
                ),
                child: Stack(
                  children: [
                    child!,
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: _ProgressLine(progress: progress),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Interactive(
      onTap: onTap,
      semanticLabel: 'Yasser Samir, back to top',
      builder: (context, state) {
        final c = context.colors;
        final style = AppText.serifStyle(
          size: 22,
          color: c.ink,
          weight: FontWeight.w500,
        );
        return AnimatedOpacity(
          opacity: state.hovered ? 0.7 : 1,
          duration: AppMotion.hover,
          curve: AppMotion.easeOut,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            foregroundDecoration: focusRing(
              context,
              state.focused,
              radius: BorderRadius.circular(8),
            ),
            child: Text.rich(
              TextSpan(
                children: [
                  const TextSpan(text: 'Yasser Samir'),
                  TextSpan(
                    text: '.',
                    style: TextStyle(color: c.accent),
                  ),
                ],
              ),
              style: style,
            ),
          ),
        );
      },
    );
  }
}

/// Bronze reading-progress line along the bottom edge of the bar.
class _ProgressLine extends StatelessWidget {
  const _ProgressLine({required this.progress});

  final ValueListenable<double> progress;

  @override
  Widget build(BuildContext context) {
    final color = context.colors.accent;
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      builder: (context, value, _) => SizedBox(
        height: 2,
        width: double.infinity,
        child: Transform(
          alignment: Alignment.centerLeft,
          transform: Matrix4.diagonal3Values(value, 1, 1),
          child: ColoredBox(color: color),
        ),
      ),
    );
  }
}
