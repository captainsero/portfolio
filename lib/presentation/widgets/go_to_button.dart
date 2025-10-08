import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';

class GoToButton extends StatefulWidget {
  const GoToButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.isDesktop,
  });

  final VoidCallback onPressed;
  final String text;
  final bool isDesktop;

  @override
  State<GoToButton> createState() => _GoToButtonState();
}

class _GoToButtonState extends State<GoToButton> {
  bool isFilled = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() {
        isFilled = true;
      }),
      onExit: (_) => setState(() {
        isFilled = false;
      }),
      child: ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isFilled ? Col.accent : Colors.transparent,
          foregroundColor: isFilled ? Colors.black : Col.accent,
          side: BorderSide(color: Col.accent, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          elevation: 0,
        ),
        child: Text(
          widget.text,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: widget.isDesktop
                ? ScreenSize.width / 60
                : ScreenSize.width / 30,
          ),
        ),
      ),
    );
  }
}
