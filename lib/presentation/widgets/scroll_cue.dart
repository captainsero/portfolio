import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/widgets/motion/scroll_scope.dart';

/// "Scroll" hint at the foot of the hero. The arrow bobs gently and the
/// whole cue fades away (and stops) as soon as the visitor scrolls.
class ScrollCue extends StatefulWidget {
  const ScrollCue({super.key});

  @override
  State<ScrollCue> createState() => _ScrollCueState();
}

class _ScrollCueState extends State<ScrollCue>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bob = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  ScrollController? _scroll;
  bool _hidden = false;
  bool _reduce = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final scroll = ScrollScope.maybeOf(context);
    if (!identical(scroll, _scroll)) {
      _scroll?.removeListener(_onScroll);
      _scroll = scroll;
      _scroll?.addListener(_onScroll);
    }
    _reduce = AppMotion.reduced(context);
    if (_reduce) {
      _bob.stop();
    } else if (!_hidden && !_bob.isAnimating) {
      _bob.repeat(reverse: true);
    }
  }

  void _onScroll() {
    final scroll = _scroll;
    final hide = scroll != null && scroll.hasClients && scroll.offset > 40;
    if (hide == _hidden) return;
    setState(() => _hidden = hide);
    if (hide) {
      _bob.stop();
    } else if (!_reduce) {
      _bob.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _scroll?.removeListener(_onScroll);
    _bob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ExcludeSemantics(
      child: AnimatedOpacity(
        opacity: _hidden ? 0 : 1,
        duration: AppMotion.hover,
        curve: AppMotion.easeOut,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Scroll', style: AppText.small(context)),
            const SizedBox(width: 8),
            AnimatedBuilder(
              animation: _bob,
              builder: (context, child) => Transform.translate(
                offset: Offset(0, 4 * Curves.easeInOut.transform(_bob.value)),
                child: child,
              ),
              child: Icon(Icons.south_rounded, size: 18, color: c.accentText),
            ),
          ],
        ),
      ),
    );
  }
}
