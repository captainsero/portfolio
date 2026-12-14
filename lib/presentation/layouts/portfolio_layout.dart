import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/motion/scroll_scope.dart';
import 'package:portfolio/presentation/screens/about_section.dart';
import 'package:portfolio/presentation/screens/contact_section.dart';
import 'package:portfolio/presentation/screens/experience_section.dart';
import 'package:portfolio/presentation/screens/hero_section.dart';
import 'package:portfolio/presentation/screens/projects_section.dart';
import 'package:portfolio/presentation/screens/skills_section.dart';
import 'package:portfolio/presentation/widgets/back_to_top.dart';
import 'package:portfolio/presentation/widgets/nav_bar.dart';

/// The single page. Owns the scroll controller and derives, on every scroll:
/// reading progress, whether the nav should frost, the active section
/// (scroll spy) and whether "back to top" shows.
///
/// One layout for every width; each section adapts itself.
class PortfolioLayout extends StatefulWidget {
  const PortfolioLayout({super.key});

  @override
  State<PortfolioLayout> createState() => _PortfolioLayoutState();
}

class _PortfolioLayoutState extends State<PortfolioLayout> {
  final ScrollController _scroll = ScrollController();

  /// About, Experience, Work, Skills, Contact. Same order as [NavBar.sections].
  final List<GlobalKey> _sectionKeys = List.generate(
    NavBar.sections.length,
    (_) => GlobalKey(),
  );

  final ValueNotifier<double> _progress = ValueNotifier(0);
  final ValueNotifier<bool> _scrolled = ValueNotifier(false);
  final ValueNotifier<bool> _showTop = ValueNotifier(false);
  final ValueNotifier<int> _active = ValueNotifier(-1);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    _progress.dispose();
    _scrolled.dispose();
    _showTop.dispose();
    _active.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final position = _scroll.position;
    final max = position.maxScrollExtent;
    _progress.value = max <= 0
        ? 0
        : (position.pixels / max).clamp(0.0, 1.0).toDouble();
    _scrolled.value = position.pixels > 8;
    _showTop.value = position.pixels > position.viewportDimension;
    _active.value = _currentSection(position);
  }

  /// The last section whose top has passed 40% of the viewport.
  int _currentSection(ScrollPosition position) {
    if (position.maxScrollExtent > 0 &&
        position.pixels >= position.maxScrollExtent - 4) {
      return _sectionKeys.length - 1;
    }
    final line = position.viewportDimension * 0.4;
    var current = -1;
    for (var i = 0; i < _sectionKeys.length; i++) {
      final box = _sectionKeys[i].currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= line) current = i;
    }
    return current;
  }

  void _scrollToSection(int index) {
    final box = _sectionKeys[index].currentContext?.findRenderObject();
    if (box == null || !_scroll.hasClients) return;
    final target = RenderAbstractViewport.of(box)
        .getOffsetToReveal(box, 0)
        .offset
        .clamp(0.0, _scroll.position.maxScrollExtent)
        .toDouble();
    _animateTo(target);
  }

  void _scrollToTop() => _animateTo(0);

  void _animateTo(double offset) {
    if (AppMotion.reduced(context)) {
      _scroll.jumpTo(offset);
      return;
    }
    _scroll.animateTo(
      offset,
      duration: AppMotion.scrollTo,
      curve: AppMotion.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final edge = context.isMobile ? 16.0 : 28.0;
    return Scaffold(
      body: ScrollScope(
        controller: _scroll,
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                controller: _scroll,
                child: Column(
                  children: [
                    HeroSection(
                      onViewWork: () => _scrollToSection(2),
                      onContact: () => _scrollToSection(4),
                    ),
                    AboutSection(key: _sectionKeys[0]),
                    ExperienceSection(key: _sectionKeys[1]),
                    ProjectsSection(key: _sectionKeys[2]),
                    SkillsSection(key: _sectionKeys[3]),
                    ContactSection(
                      key: _sectionKeys[4],
                      onBackToTop: _scrollToTop,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: NavBar(
                scrolled: _scrolled,
                progress: _progress,
                active: _active,
                onNavigate: _scrollToSection,
                onHome: _scrollToTop,
              ),
            ),
            Positioned(
              right: edge,
              bottom: edge,
              child: BackToTop(visible: _showTop, onTap: _scrollToTop),
            ),
          ],
        ),
      ),
    );
  }
}
