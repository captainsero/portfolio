import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';

class DownArrowAnimated extends StatefulWidget {
  const DownArrowAnimated({super.key});

  @override
  State<DownArrowAnimated> createState() => _DownArrowAnimatedState();
}

class _DownArrowAnimatedState extends State<DownArrowAnimated>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _animation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, 0.2),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: Icon(Icons.arrow_downward_rounded, color: Col.accent, size: 35),
    );
  }
}
