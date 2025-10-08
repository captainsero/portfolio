import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/screen_size.dart';
import 'package:portfolio/presentation/layouts/desktop_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DesktopLayout(),
    );
  }
}
