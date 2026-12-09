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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ThemeSwitchingArea(
      child: Scaffold(
        body: Stack(
          children: [
            SingleChildScrollView(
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
          ],
        ),
      ),
    );
  }
}
