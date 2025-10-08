import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';
import 'package:portfolio/core/widgets/dark_container.dart';
import 'package:portfolio/presentation/widgets/down_arrow_animated.dart';
import 'package:portfolio/presentation/widgets/go_to_button.dart';

class FirsContainer extends StatelessWidget {
  const FirsContainer({
    super.key,
    required this.isDesktop,
    required this.onViewWork,
    required this.onGetInTouch,
  });

  final bool isDesktop;
  final VoidCallback onViewWork;
  final VoidCallback onGetInTouch;

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    return DarkContainer(
      widget: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Col.accent, Col.text],
              begin: Alignment.topRight,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: Text(
              "Hello, I am Yasser Samir",
              style: TextStyle(
                fontSize: isDesktop
                    ? ScreenSize.width / 25
                    : ScreenSize.width / 15,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            "Flutter Developer",
            style: TextStyle(
              fontSize: isDesktop
                  ? ScreenSize.width / 25
                  : ScreenSize.width / 15,
              color: Col.accent,
              fontWeight: FontWeight.w200,
            ),
          ),
          SizedBox(height: 30),
          SizedBox(
            width: isDesktop ? ScreenSize.width / 2.2 : ScreenSize.width / 1.2,
            child: Text(
              "Building beautiful, cross-platform applications for mobile, web, and desktop. "
              "Specializing in Flutter development with modern architecture and clean code.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Col.text.withOpacity(0.9),
                fontSize: isDesktop
                    ? ScreenSize.width / 65
                    : ScreenSize.width / 28,
                height: 1.6,
              ),
            ),
          ),
          SizedBox(height: 20),
          isDesktop
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GoToButton(
                      onPressed: onViewWork,
                      text: "View My Work",
                      isDesktop: true,
                    ),
                    SizedBox(width: 20),
                    GoToButton(
                      onPressed: onGetInTouch,
                      text: "Get In Touch",
                      isDesktop: true,
                    ),
                  ],
                )
              : Column(
                  children: [
                    GoToButton(
                      onPressed: onViewWork,
                      text: "View My Work",
                      isDesktop: false,
                    ),
                    SizedBox(height: 20),
                    GoToButton(
                      onPressed: onGetInTouch,
                      text: "Get In Touch",
                      isDesktop: false,
                    ),
                  ],
                ),
          SizedBox(height: 30),
          DownArrowAnimated(),
        ],
      ),
    );
  }
}
