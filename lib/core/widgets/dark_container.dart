import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/screen_size.dart';

class DarkContainer extends StatelessWidget {
  const DarkContainer({super.key, required this.widget});
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    return Container(
      width: ScreenSize.width,
      height: ScreenSize.height,
      decoration: BoxDecoration(color: Col.background.withOpacity(0.8)),
      child: widget,
    );
  }
}
