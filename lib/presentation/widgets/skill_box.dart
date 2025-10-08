import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';

class SkillBox extends StatelessWidget {
  const SkillBox({
    super.key,
    required this.isDesktop,
    required this.icon,
    required this.title,
  });

  final bool isDesktop;
  final String icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    double boxWidth = isDesktop ? ScreenSize.width / 6 : ScreenSize.width / 3;
    double boxHeight = isDesktop
        ? ScreenSize.height / 4.9
        : ScreenSize.height / 7.5;

    return Container(
      width: boxWidth,
      height: boxHeight,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(width: 1.5, color: Col.accent.withOpacity(0.7)),
        gradient: LinearGradient(
          colors: [
            Col.background.withOpacity(0.9),
            Col.background.withOpacity(0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Col.accent.withOpacity(0.3),
            blurRadius: 12,
            spreadRadius: 2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            icon,
            style: TextStyle(
              fontSize: isDesktop
                  ? ScreenSize.width / 25
                  : ScreenSize.width / 17,
              color: Col.accent,
            ),
          ),
          SizedBox(height: isDesktop ? 12 : 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Col.text,
              fontWeight: FontWeight.w500,
              fontSize: isDesktop
                  ? ScreenSize.width / 50
                  : ScreenSize.width / 30,
            ),
          ),
        ],
      ),
    );
  }
}
