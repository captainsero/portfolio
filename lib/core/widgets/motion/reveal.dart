import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/widgets/motion/scroll_scope.dart';

/// How a [Reveal] enters once it scrolls into view.
enum RevealType {
  /// Fades in while rising a short distance. Body copy, rows, groups.
  fadeUp,

  /// Slides up from behind an invisible edge, like a line of type being set.
  /// Headings and display lines.
  mask,

  /// Uncovers from the bottom edge up. Photographs and screenshots.
  curtain,

  /// Opacity only. Hairlines and chrome.
  fade,
}

/// Plays its entrance once, the first time its top edge comes within
/// [threshold] of the viewport height. Never replays on scroll back.
///
/// Elements already on screen at load (the hero) play straight away, so the
/// same widget handles both the page-load entrance and scroll reveals.
/// Under reduced motion every type becomes a short opacity fade.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.type = RevealType.fadeUp,
    this.delay = Duration.zero,
    this.duration = AppMotion.reveal,
    this.distance = 24,
    this.threshold = 0.9,
  });

  final Widget child;
  final RevealType type;
  final Duration delay;
  final Duration duration;

  /// Rise distance in logical pixels for [RevealType.fadeUp].
  final double distance;

  /// Fraction of the viewport height the top edge must pass to trigger.
  final double threshold;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.easeOut,
  );
  late final Animation<Offset> _maskOffset = Tween<Offset>(
    begin: const Offset(0, 1.3),
    end: Offset.zero,
  ).animate(_progress);

  ScrollController? _scroll;
  Timer? _timer;
  bool _triggered = false;
  bool _reduce = false;
  double _viewportHeight = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduce = AppMotion.reduced(context);
    _viewportHeight = MediaQuery.sizeOf(context).height;

    final scroll = ScrollScope.maybeOf(context);
    if (!identical(scroll, _scroll)) {
      _scroll?.removeListener(_check);
      _scroll = scroll;
      if (!_triggered) _scroll?.addListener(_check);
    }
    if (!_triggered) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());
    }
  }

  void _check() {
    if (_triggered || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;

    final top = box.localToGlobal(Offset.zero).dy;
    if (top > _viewportHeight * widget.threshold) return;

    _triggered = true;
    _scroll?.removeListener(_check);

    if (_reduce) {
      _controller.duration = const Duration(milliseconds: 220);
      _controller.forward();
    } else if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scroll?.removeListener(_check);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final type = _reduce ? RevealType.fade : widget.type;
    switch (type) {
      case RevealType.fade:
        return FadeTransition(opacity: _progress, child: widget.child);

      case RevealType.fadeUp:
        return FadeTransition(
          opacity: _progress,
          child: AnimatedBuilder(
            animation: _progress,
            builder: (context, child) => Transform.translate(
              offset: Offset(0, (1 - _progress.value) * widget.distance),
              child: child,
            ),
            child: widget.child,
          ),
        );

      case RevealType.mask:
        return ClipRect(
          clipper: const _MaskClipper(),
          child: SlideTransition(position: _maskOffset, child: widget.child),
        );

      case RevealType.curtain:
        return AnimatedBuilder(
          animation: _progress,
          builder: (context, child) =>
              ClipRect(clipper: CurtainClipper(_progress.value), child: child),
          child: widget.child,
        );
    }
  }
}

/// The clip for [RevealType.mask]. A little larger than the child so
/// descenders, accents and italic overhangs are never cut off at rest.
class _MaskClipper extends CustomClipper<Rect> {
  const _MaskClipper();

  @override
  Rect getClip(Size size) => Rect.fromLTRB(
    -size.width * 0.05,
    -size.height * 0.2,
    size.width * 1.05,
    size.height * 1.2,
  );

  @override
  bool shouldReclip(_MaskClipper oldClipper) => false;
}

/// Shows the bottom [progress] fraction of its child: 0 hides it, 1 shows it.
class CurtainClipper extends CustomClipper<Rect> {
  const CurtainClipper(this.progress);

  final double progress;

  @override
  Rect getClip(Size size) => Rect.fromLTRB(
    -1,
    size.height * (1 - progress),
    size.width + 1,
    size.height + 1,
  );

  @override
  bool shouldReclip(CurtainClipper oldClipper) =>
      oldClipper.progress != progress;
}
