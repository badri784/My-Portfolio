import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';

import '../../core/utils/section_keys.dart';
import '../contact/contact_section.dart';
import '../education/education_section.dart';
import '../hero/hero_section.dart';
import '../projects/projects_section.dart';
import '../skills/skills_section.dart';
import 'widgets/app_footer.dart';
import 'widgets/nav_bar.dart';
import 'widgets/scroll_to_top_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final shouldShow =
        _scrollController.hasClients && _scrollController.offset > 300;
    if (shouldShow != _showBackToTop) {
      setState(() => _showBackToTop = shouldShow);
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeSwitchingArea(
      child: Scaffold(
        body: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  const SizedBox(height: NavBar.height),
                  KeyedSubtree(
                    key: SectionKeys.of(AppSection.home),
                    child: const HeroSection(),
                  ),
                  KeyedSubtree(
                    key: SectionKeys.of(AppSection.work),
                    child: const ProjectsSection(),
                  ),
                  KeyedSubtree(
                    key: SectionKeys.of(AppSection.skills),
                    child: const SkillsSection(),
                  ),
                  KeyedSubtree(
                    key: SectionKeys.of(AppSection.education),
                    child: const EducationSection(),
                  ),
                  KeyedSubtree(
                    key: SectionKeys.of(AppSection.contact),
                    child: const ContactSection(),
                  ),
                  const AppFooter(),
                ],
              ),
            ),
            const Positioned(top: 0, left: 0, right: 0, child: NavBar()),
            Positioned(
              right: 24,
              bottom: 24,
              child: ScrollToTopButton(
                visible: _showBackToTop,
                onTap: _scrollToTop,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
