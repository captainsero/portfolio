import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/constants/ima.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/app_button.dart';
import 'package:portfolio/core/widgets/motion/parallax_image.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/core/widgets/section_shell.dart';
import 'package:portfolio/presentation/widgets/nav_bar.dart';
import 'package:portfolio/presentation/widgets/scroll_cue.dart';

/// First screen. Plays once on load: the headline is set line by line,
/// the portrait uncovers and settles from a slight zoom, then copy, buttons
/// and the footnote follow in sequence.
///
/// The portrait is an arch-topped window standing on the footnote's
/// hairline. On desktop it sits beside the copy; on phones and tablets it
/// comes after the buttons, so the first screen opens on the headline.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onViewWork,
    required this.onContact,
  });

  final VoidCallback onViewWork;
  final VoidCallback onContact;

  /// The hero never gets shorter than this, so the copy always fits.
  static const double _minDesktopHeight = 760;

  @override
  Widget build(BuildContext context) {
    final top = NavBar.heightOf(context) + context.fluid(24, 48);

    if (!context.isDesktop) {
      return SectionShell(
        padding: EdgeInsets.only(top: top + 8, bottom: 56),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HeroCopy(
              onViewWork: onViewWork,
              onContact: onContact,
              stacked: context.isMobile,
            ),
            const SizedBox(height: 56),
            const _Portrait(maxWidth: 440, alignment: Alignment.bottomLeft),
            const _HeroFootnote(stacked: true),
          ],
        ),
      );
    }

    // Desktop: the hero fills the first screen on its own.
    const bottom = 32.0;
    final height =
        math.max(context.screenSize.height, _minDesktopHeight) - top - bottom;
    return SectionShell(
      padding: EdgeInsets.only(top: top, bottom: bottom),
      child: SizedBox(
        height: height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 7,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: _HeroCopy(
                        onViewWork: onViewWork,
                        onContact: onContact,
                        stacked: false,
                      ),
                    ),
                  ),
                  SizedBox(width: context.fluid(40, 80)),
                  const Expanded(
                    flex: 5,
                    child: Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: _Portrait(
                        maxWidth: 420,
                        alignment: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const _HeroFootnote(stacked: false),
          ],
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.onViewWork,
    required this.onContact,
    required this.stacked,
  });

  final VoidCallback onViewWork;
  final VoidCallback onContact;

  /// Full-width stacked buttons (phones).
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final display = AppText.display(context);

    Widget line(int index, Widget child) => Reveal(
      type: RevealType.mask,
      delay: Duration(milliseconds: 150 + index * 90),
      duration: const Duration(milliseconds: 950),
      child: child,
    );

    final buttons = stacked
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppButton(
                label: 'View my work',
                icon: Icons.arrow_forward_rounded,
                onTap: onViewWork,
                expand: true,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Get in touch',
                primary: false,
                onTap: onContact,
                expand: true,
              ),
            ],
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppButton(
                label: 'View my work',
                icon: Icons.arrow_forward_rounded,
                onTap: onViewWork,
              ),
              const SizedBox(width: 12),
              AppButton(
                label: 'Get in touch',
                primary: false,
                onTap: onContact,
              ),
            ],
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              line(0, Text('Flutter apps for', style: display)),
              line(1, Text('mobile, web and', style: display)),
              line(
                2,
                Text('desktop.', style: AppText.emphasis(display, c.accent)),
              ),
            ],
          ),
        ),
        SizedBox(height: context.fluid(24, 36)),
        Reveal(
          delay: const Duration(milliseconds: 520),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(
              "I’m a passionate Flutter developer with 1 year of experience building cross-platform apps for Android, Windows, and Web. I focus on clean UI/UX, smooth performance, and scalable architecture.",
              style: AppText.bodyLarge(context),
            ),
          ),
        ),
        SizedBox(height: context.fluid(32, 44)),
        Reveal(delay: const Duration(milliseconds: 640), child: buttons),
      ],
    );
  }
}

/// Portrait in an arch-topped window whose flat bottom stands on the
/// footnote hairline.
///
/// The photo is multiplied with bone, so its white studio backdrop turns
/// into the palette's own colour instead of sitting on the page as a white
/// card. The same bone window works on the light and the dark page.
///
/// Motion (unchanged): on load it uncovers from the bottom while settling
/// from 114% to 100%; after that it drifts gently inside the frame as you scroll.
class _Portrait extends StatefulWidget {
  const _Portrait({required this.maxWidth, required this.alignment});

  final double maxWidth;
  final Alignment alignment;

  /// Height divided by width.
  static const double ratio = 1.28;

  @override
  State<_Portrait> createState() => _PortraitState();
}

class _PortraitState extends State<_Portrait>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );
  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.easeOut,
  );
  Timer? _timer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (AppMotion.reduced(context)) {
      _controller.value = 1;
    } else {
      _timer = Timer(const Duration(milliseconds: 280), () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var width = math.min(widget.maxWidth, constraints.maxWidth);
        if (constraints.hasBoundedHeight) {
          width = math.min(width, constraints.maxHeight / _Portrait.ratio);
        }
        final height = width * _Portrait.ratio;
        final arch = BorderRadius.vertical(top: Radius.circular(width / 2));

        return Align(
          alignment: widget.alignment,
          child: SizedBox(
            width: width,
            height: height,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: arch,
                color: Palette.bone,
              ),
              child: ClipRRect(
                borderRadius: arch,
                child: AnimatedBuilder(
                  animation: _progress,
                  builder: (context, child) => ClipRect(
                    clipper: CurtainClipper(_progress.value),
                    child: Transform.scale(
                      scale: 1.14 - 0.14 * _progress.value,
                      child: child,
                    ),
                  ),
                  child: ColorFiltered(
                    colorFilter: const ColorFilter.mode(
                      Palette.bone,
                      BlendMode.multiply,
                    ),
                    child: ParallaxImage(
                      asset: Ima.profile,
                      semanticLabel: 'Portrait of Yasser Samir',
                      aspectRatio: 1 / _Portrait.ratio,
                      depth: 0.1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HeroFootnote extends StatelessWidget {
  const _HeroFootnote({required this.stacked});

  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = AppText.small(context);

    Widget fact(String text, {bool live = false}) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (live) ...[
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
        ],
        // Flexible only in the stacked column; the desktop row is unbounded.
        if (stacked)
          Flexible(child: Text(text, style: style))
        else
          Text(text, style: style),
      ],
    );

    final facts = [
      fact('Open to new work, remote worldwide', live: true),
      fact('Freelancing since 2025'),
      fact('Flutter · BLoC · Clean Architecture · Supabase'),
    ];

    return Reveal(
      delay: const Duration(milliseconds: 780),
      type: RevealType.fade,
      child: Container(
        padding: const EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: c.line)),
        ),
        child: stacked
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final f in facts)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: f,
                    ),
                ],
              )
            : Row(
                children: [
                  facts[0],
                  const SizedBox(width: 40),
                  facts[1],
                  const SizedBox(width: 40),
                  facts[2],
                  const Spacer(),
                  const ScrollCue(),
                ],
              ),
      ),
    );
  }
}
