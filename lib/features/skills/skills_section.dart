import 'package:flutter/material.dart';

import '../../core/theme/app_palette.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/reveal.dart';
import '../../core/widgets/section_container.dart';
import '../../core/widgets/section_header.dart';
import 'skills_data.dart';
import 'widgets/skill_group_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final columns = Responsive.isMobile(context)
        ? 1
        : Responsive.isDesktop(context)
            ? 3
            : 2;

    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        border: Border.symmetric(horizontal: BorderSide(color: p.border)),
      ),
      child: SectionContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Reveal(
              child: SectionHeader(
                eyebrow: 'Practice',
                title: 'Skills & tools.',
                subtitle:
                    'The stack I use to build maintainable, performant '
                    'Flutter apps from API to UI.',
              ),
            ),
            const SizedBox(height: 40),
            LayoutBuilder(
              builder: (context, constraints) {
                const gap = 20.0;
                final width =
                    (constraints.maxWidth - gap * (columns - 1)) / columns;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (var i = 0; i < SkillsData.groups.length; i++)
                      SizedBox(
                        width: width,
                        child: Reveal(
                          delay: Duration(milliseconds: 80 * (i % columns)),
                          child: SkillGroupCard(group: SkillsData.groups[i]),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
            Reveal(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Soft skills',
                    style: TextStyle(color: p.textMuted, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final s in SkillsData.softSkills)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: p.background,
                            border: Border.all(color: p.border),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            s,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
