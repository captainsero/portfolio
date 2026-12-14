import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_theme.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/theme/theme_controller.dart';
import 'package:portfolio/presentation/layouts/portfolio_layout.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // The fonts ship in assets/google_fonts/, so never fetch them from the web.
  GoogleFonts.config.allowRuntimeFetching = false;
  await _preloadFonts();
  runApp(const PortfolioApp());
}

/// Waits (behind the HTML loading screen) until every font cut the page uses
/// is loaded from the bundled assets, so the first frame already has the
/// real type: no flash of a fallback font and no labels measured at the
/// wrong width. Gives up after 1.5 seconds so nothing can block the site.
Future<void> _preloadFonts() async {
  try {
    await Future.any<void>([
      GoogleFonts.pendingFonts([
        GoogleFonts.getFont(AppText.serif, fontWeight: FontWeight.w400),
        GoogleFonts.getFont(AppText.serif, fontWeight: FontWeight.w400, fontStyle: FontStyle.italic),
        GoogleFonts.getFont(AppText.serif, fontWeight: FontWeight.w500),
        GoogleFonts.getFont(AppText.sans, fontWeight: FontWeight.w400),
        GoogleFonts.getFont(AppText.sans, fontWeight: FontWeight.w500),
        GoogleFonts.getFont(AppText.sans, fontWeight: FontWeight.w600),
        GoogleFonts.getFont(AppText.sans, fontWeight: FontWeight.w700),
      ]),
      Future<void>.delayed(const Duration(milliseconds: 1500)),
    ]);
  } catch (_) {
    // Offline or blocked: the page still renders with the fallback font.
  }
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController,
      builder: (context, mode, _) {
        return MaterialApp(
          title: 'Yasser Samir · Flutter Developer',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          // The whole page cross-fades between modes.
          themeAnimationDuration: AppMotion.theme,
          themeAnimationCurve: AppMotion.easeOut,
          home: const PortfolioLayout(),
        );
      },
    );
  }
}
