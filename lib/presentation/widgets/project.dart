import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';

class Project extends StatelessWidget {
  const Project({
    super.key,
    required this.isDesktop,
    required this.image,
    required this.title,
    required this.dis,
    required this.tech,
  });
  final bool isDesktop;
  final String image;
  final String title;
  final String dis;
  final String tech;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isDesktop ? ScreenSize.width / 2.5 : ScreenSize.width,
      // height: isDesktop ? ScreenSize.height / 1.5 : ScreenSize.height / 1.5,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Col.accent, Col.card],
          begin: Alignment.topRight,
          end: Alignment.centerRight,
          tileMode: TileMode.clamp,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00ADB5).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 🖼 Project Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              image,
              width: isDesktop ? ScreenSize.width / 3 : ScreenSize.width / 1.2,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

          // 📛 Project Title
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isDesktop ? 22 : 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          // 📝 Short description
          Text(
            dis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isDesktop ? 14 : 12,
              color: Colors.white.withOpacity(0.9),
              height: 1.5,
            ),
          ),

          const SizedBox(height: 10),

          // 💻 Technologies used
          Text(
            tech,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isDesktop ? 13 : 11,
              color: Colors.white70,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
