import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/ima.dart';
import 'package:portfolio/core/constants/screen_size.dart';
import 'package:portfolio/presentation/widgets/project.dart';

class ProjectsContainer extends StatelessWidget {
  const ProjectsContainer({super.key, required this.isDesktop});
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Col.background.withOpacity(0.8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Featured Projects",
            style: TextStyle(
              color: Col.accent,
              fontWeight: FontWeight.w400,
              fontSize: isDesktop
                  ? ScreenSize.width / 25
                  : ScreenSize.width / 15,
            ),
          ),
          SizedBox(height: 20),
          isDesktop
              ? Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Project(
                          isDesktop: isDesktop,
                          image: Ima.teamEgypt,
                          title: "Co-Working Space Managment System",
                          dis:
                              "A Windows app for managing co-working spaces — track user sessions, handle payments, and calculate daily income automatically.",
                          tech:
                              "Flutter • Hive • OOP • Supabase • Responsive UI",
                        ),
                        SizedBox(width: 20),
                        Project(
                          isDesktop: isDesktop,
                          image: Ima.education,
                          title: "Educational Platform for Primary Students",
                          dis:
                              "A Flutter Web platform for primary students to access lessons and quizzes, with an admin dashboard for teachers powered by Supabase.",
                          tech:
                              "Flutter Web • OOP • Supabase • Responsive UI • Auth • GitHub Pages",
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Project(
                          isDesktop: isDesktop,
                          image: Ima.mizan,
                          title: "Mizan App",
                          dis:
                              "A personal finance app to track expenses and manage budgets with built-in currency conversion and offline storage using SQLite.",
                          tech: "Flutter • SQFlite • OOP • Responsive UI",
                        ),
                        SizedBox(width: 20),
                        Project(
                          isDesktop: isDesktop,
                          image: Ima.newsfi,
                          title: "Newsify App",
                          dis:
                              "A Flutter-based news app that displays top headlines by category with in-app article viewing and smooth navigation.",
                          tech:
                              "Flutter • REST API • Dio • WebView • Responsive UI",
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Project(
                      isDesktop: isDesktop,
                      image: Ima.teamEgypt,
                      title: "Co-Working Space Managment System",
                      dis:
                          "A Windows app for managing co-working spaces — track user sessions, handle payments, and calculate daily income automatically.",
                      tech: "Flutter • Hive • OOP • Supabase • Responsive UI",
                    ),
                    SizedBox(height: 20),
                    Project(
                      isDesktop: isDesktop,
                      image: Ima.education,
                      title: "Educational Platform for Primary Students",
                      dis:
                          "A Flutter Web platform for primary students to access lessons and quizzes, with an admin dashboard for teachers powered by Supabase.",
                      tech:
                          "Flutter Web • OOP • Supabase • Responsive UI • Auth • GitHub Pages",
                    ),
                    SizedBox(height: 20),
                    Project(
                      isDesktop: isDesktop,
                      image: Ima.mizan,
                      title: "Mizan App",
                      dis:
                          "A personal finance app to track expenses and manage budgets with built-in currency conversion and offline storage using SQLite.",
                      tech: "Flutter • SQFlite • OOP • Responsive UI",
                    ),
                    SizedBox(height: 20),
                    Project(
                      isDesktop: isDesktop,
                      image: Ima.newsfi,
                      title: "Newsify App",
                      dis:
                          "A Flutter-based news app that displays top headlines by category with in-app article viewing and smooth navigation.",
                      tech:
                          "Flutter • REST API • Dio • WebView • Responsive UI",
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
