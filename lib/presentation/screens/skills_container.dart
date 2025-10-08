import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';
import 'package:portfolio/core/widgets/light_container.dart';
import 'package:portfolio/presentation/widgets/skill_box.dart';

class SkillsContainer extends StatelessWidget {
  const SkillsContainer({super.key, required this.isDesktop});
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return LightContainer(
      widget: isDesktop
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Text(
                  "Skills & Technologies",
                  style: TextStyle(
                    color: Col.accent,
                    fontWeight: FontWeight.w400,
                    fontSize: isDesktop
                        ? ScreenSize.width / 25
                        : ScreenSize.width / 15,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: '📱',
                      title: "Flutter",
                    ),
                    SkillBox(isDesktop: isDesktop, icon: "🎯", title: "Dart"),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🔥",
                      title: "Firebase",
                    ),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "⚡",
                      title: "Supabase",
                    ),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🏗️",
                      title: "BloC Pattern",
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🗃️",
                      title: "Hive Database",
                    ),
                    SkillBox(isDesktop: isDesktop, icon: "💾", title: "SQLite"),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🌐",
                      title: "REST API",
                    ),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "📋",
                      title: "Git/GitHub",
                    ),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🎨",
                      title: "UI / UX",
                    ),
                  ],
                ),

                Spacer(),

                SizedBox(
                  width: ScreenSize.width / 1.2,
                  child: Text(
                    "Recently, I’ve been expanding my skills by learning advanced clean architecture, exploring Flutter animations, and diving into backend development with Node.js.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Col.text.withOpacity(0.9),
                      fontSize: ScreenSize.width / 50,
                      height: 1.6,
                    ),
                  ),
                ),
                Spacer(),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Text(
                  "Skills & Technologies",
                  style: TextStyle(
                    color: Col.accent,
                    fontWeight: FontWeight.w400,
                    fontSize: isDesktop
                        ? ScreenSize.width / 25
                        : ScreenSize.width / 15,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "📱",
                      title: "Flutter",
                    ),
                    SkillBox(isDesktop: isDesktop, icon: "🎯", title: "Dart"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🔥",
                      title: "Firebase",
                    ),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "⚡",
                      title: "Supabase",
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🏗️",
                      title: "BloC Pattern",
                    ),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🗃️",
                      title: "Hive Database",
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SkillBox(isDesktop: isDesktop, icon: "💾", title: "SQLite"),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🌐",
                      title: "REST API",
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "📋",
                      title: "Git/GitHub",
                    ),
                    SkillBox(
                      isDesktop: isDesktop,
                      icon: "🎨",
                      title: "UI / UX",
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
