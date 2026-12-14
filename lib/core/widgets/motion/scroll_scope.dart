import 'package:flutter/widgets.dart';

/// Hands the page's [ScrollController] to every widget that reacts to scroll
/// (reveals, parallax, the scroll cue).
///
/// They listen to the controller, never to a `ScrollPosition`: the controller
/// is a documented `Listenable` and stays one across Flutter versions.
class ScrollScope extends InheritedWidget {
  const ScrollScope({
    super.key,
    required this.controller,
    required super.child,
  });

  final ScrollController controller;

  static ScrollController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ScrollScope>()?.controller;

  @override
  bool updateShouldNotify(ScrollScope oldWidget) =>
      controller != oldWidget.controller;
}
