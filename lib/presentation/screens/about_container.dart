import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';
import 'package:portfolio/core/widgets/light_container.dart';
import 'package:portfolio/presentation/widgets/about_section.dart';

class AboutContainer extends StatelessWidget {
  const AboutContainer({super.key, required this.isDesktop});
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return LightContainer(
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Text(
            "About Me",
            style: TextStyle(
              color: Col.accent,
              fontWeight: FontWeight.w400,
              fontSize: isDesktop
                  ? ScreenSize.width / 25
                  : ScreenSize.width / 15,
            ),
          ),

          AboutSection(isDesktop: isDesktop),
        ],
      ),
    );
  }
}
