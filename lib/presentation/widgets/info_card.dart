import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.isDesktop,
    required this.icon,
    required this.connection,
    required this.info,
  });
  final bool isDesktop;
  final IconData icon;
  final String connection;
  final String info;

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);

    return Container(
      width: isDesktop ? ScreenSize.width / 3.3 : ScreenSize.width / 1.9,
      margin: EdgeInsets.symmetric(vertical: ScreenSize.height * 0.01),
      padding: EdgeInsets.symmetric(
        vertical: ScreenSize.height * 0.01,
        horizontal: ScreenSize.width * 0.01,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Col.accent.withOpacity(0.6), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Col.accent.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: isDesktop
            ? MainAxisAlignment.start
            : MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Col.accent,
            size: isDesktop ? ScreenSize.width / 25 : ScreenSize.width / 17,
          ),
          SizedBox(width: isDesktop ? 20 : 12),
          Column(
            crossAxisAlignment: isDesktop
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Text(
                connection,
                style: TextStyle(
                  color: Col.accent,
                  fontSize: isDesktop
                      ? ScreenSize.width / 50
                      : ScreenSize.width / 30,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SelectableText(
                info,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isDesktop
                      ? ScreenSize.width / 60
                      : ScreenSize.width / 35,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
