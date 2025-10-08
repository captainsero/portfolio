import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';

class InfoButton extends StatefulWidget {
  const InfoButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.isDesktop,
  });

  final VoidCallback onPressed;
  final IconData icon;
  final bool isDesktop;

  @override
  State<InfoButton> createState() => _InfoButtonState();
}

class _InfoButtonState extends State<InfoButton> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    double size = widget.isDesktop
        ? ScreenSize.width / 25
        : ScreenSize.width * 0.09;

    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isHover ? Col.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Col.accent, width: 1.5),
        ),
        child: Center(
          child: IconButton(
            onPressed: widget.onPressed,
            icon: Icon(
              widget.icon,
              color: isHover ? Colors.black : Col.accent,
              size: widget.isDesktop ? ScreenSize.width / 40 : 22,
            ),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
        ),
      ),
    );
  }
}
