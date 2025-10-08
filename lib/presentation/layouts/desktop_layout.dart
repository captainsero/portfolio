import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/screen_size.dart';
import 'package:portfolio/presentation/screens/about_container.dart';
import 'package:portfolio/presentation/screens/firs_container.dart';
import 'package:portfolio/presentation/screens/get_in_touch_container.dart';
import 'package:portfolio/presentation/screens/projects_container.dart';
import 'package:portfolio/presentation/screens/skills_container.dart';

class DesktopLayout extends StatefulWidget {
  const DesktopLayout({super.key});

  @override
  State<DesktopLayout> createState() => _DesktopLayoutState();
}

class _DesktopLayoutState extends State<DesktopLayout> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = ScreenSize.width >= 600;
    ScreenSize.intial(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Pass the functions to FirstContainer
            FirsContainer(
              isDesktop: isDesktop,
              onViewWork: () => scrollToSection(_projectsKey),
              onGetInTouch: () => scrollToSection(_contactKey),
            ),

            AboutContainer(isDesktop: isDesktop),
            ProjectsContainer(key: _projectsKey, isDesktop: isDesktop),
            SkillsContainer(isDesktop: isDesktop),
            GetInTouchContainer(key: _contactKey, isDesktop: isDesktop),
          ],
        ),
      ),
    );
  }
}
