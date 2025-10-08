import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/ima.dart';
import 'package:portfolio/core/constants/screen_size.dart';

class AboutSection extends StatelessWidget {
  final bool isDesktop;

  const AboutSection({super.key, required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? ScreenSize.width * 0.1 : 20,
        vertical: isDesktop ? 60 : 30,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // --- Text Section ---
                SizedBox(
                  width: ScreenSize.width / 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        "I'm a dedicated Flutter developer with a passion for creating seamless, cross-platform applications that deliver exceptional user experiences.\n\n"
                        "With expertise in Dart and the Flutter framework, I specialize in building scalable mobile, web, and desktop applications.\n\n"
                        "My development approach focuses on clean architecture, efficient state management, and modern design principles. "
                        "I enjoy working with technologies like Supabase, Firebase, Hive, and SQLite.\n\n"
                        "When I'm not coding, I love exploring new Flutter packages, contributing to open-source projects, and staying up-to-date with the latest developments in mobile and web technologies.",
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.6,
                          color: Colors.white70,
                          overflow: TextOverflow.ellipsis,
                        ),
                        textAlign: TextAlign.start,
                        maxLines: 15,
                      ),
                    ],
                  ),
                ),

                // --- Profile Image ---
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00ADB5), Color(0xFF393E46)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00ADB5).withOpacity(0.6),
                        blurRadius: 25,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(
                    ScreenSize.width * 0.005,
                  ), // glow thickness
                  child: CircleAvatar(
                    backgroundImage: AssetImage(Ima.profile),
                    radius: ScreenSize.width / 7,
                    backgroundColor: Colors.transparent,
                  ),
                ),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- Profile Image ---
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00ADB5), Color(0xFF393E46)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00ADB5).withOpacity(0.6),
                        blurRadius: 25,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(
                    ScreenSize.width * 0.005,
                  ), // glow thickness
                  child: CircleAvatar(
                    backgroundImage: const AssetImage("assets/a.jpg"),
                    radius: ScreenSize.width / 3.5,
                    backgroundColor: Colors.transparent,
                  ),
                ),
                const SizedBox(height: 20),

                // --- Text Section ---
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "I'm a dedicated Flutter developer with a passion for creating seamless, cross-platform applications that deliver exceptional user experiences.\n\n"
                    "With expertise in Dart and Flutter, I build scalable mobile, web, and desktop apps using clean architecture and efficient state management.",
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.white70,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
    );
  }
}
