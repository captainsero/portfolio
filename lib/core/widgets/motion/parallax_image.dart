import 'package:flutter/widgets.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/widgets/motion/scroll_scope.dart';

/// An image that drifts slower than the page inside its frame as you scroll.
///
/// The image is drawn [depth] taller than the frame, and its offset is
/// repainted (no rebuild, no relayout) whenever the page scrolls.
/// Falls back to a still, cropped image under reduced motion.
class ParallaxImage extends StatelessWidget {
  const ParallaxImage({
    super.key,
    required this.asset,
    required this.semanticLabel,
    this.aspectRatio = 16 / 10,
    this.depth = 0.18,
  });

  final String asset;
  final String semanticLabel;
  final double aspectRatio;

  /// How much taller than the frame the image is drawn (0.18 = 18%).
  final double depth;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      asset,
      fit: BoxFit.cover,
      semanticLabel: semanticLabel,
      filterQuality: FilterQuality.medium,
    );

    final scroll = ScrollScope.maybeOf(context);
    if (scroll == null || AppMotion.reduced(context)) {
      return AspectRatio(
        aspectRatio: aspectRatio,
        child: SizedBox.expand(child: image),
      );
    }

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Flow(
        delegate: _ParallaxDelegate(
          scroll: scroll,
          itemContext: context,
          viewportHeight: MediaQuery.sizeOf(context).height,
          depth: depth,
        ),
        children: [image],
      ),
    );
  }
}

class _ParallaxDelegate extends FlowDelegate {
  _ParallaxDelegate({
    required this.scroll,
    required this.itemContext,
    required this.viewportHeight,
    required this.depth,
  }) : super(repaint: scroll);

  final Listenable scroll;
  final BuildContext itemContext;
  final double viewportHeight;
  final double depth;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) {
    return BoxConstraints.tightFor(
      width: constraints.maxWidth,
      height: constraints.maxHeight * (1 + depth),
    );
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    final item = itemContext.findRenderObject();
    final childSize = context.getChildSize(0);
    if (item is! RenderBox ||
        !item.attached ||
        childSize == null ||
        viewportHeight <= 0) {
      context.paintChild(0);
      return;
    }

    // 0 when the frame's centre is at the top of the window, 1 at the bottom.
    final centre = item.localToGlobal(item.size.center(Offset.zero));
    final fraction = (centre.dy / viewportHeight).clamp(0.0, 1.0).toDouble();
    final overflow = childSize.height - context.size.height;

    context.paintChild(
      0,
      transform: Matrix4.translationValues(0, -overflow * fraction, 0),
    );
  }

  @override
  bool shouldRepaint(_ParallaxDelegate oldDelegate) {
    return scroll != oldDelegate.scroll ||
        itemContext != oldDelegate.itemContext ||
        viewportHeight != oldDelegate.viewportHeight ||
        depth != oldDelegate.depth;
  }
}
