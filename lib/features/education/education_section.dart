import 'package:flutter/material.dart';

import '../../core/theme/app_palette.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/reveal.dart';
import '../../core/widgets/section_container.dart';
import '../../core/widgets/section_header.dart';
import 'education_data.dart';
import 'widgets/info_card.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final desktop = Responsive.isDesktop(context);

    final degreeCard = InfoCard(
      icon: Icons.school_outlined,
      title: EducationData.degree,
      subtitle: EducationData.university,
      body: EducationData.graduation,
    );

    final certs = Column(
      children: [
        for (final c in EducationData.certifications) ...[
          InfoCard(
            icon: Icons.verified_outlined,
            title: c.title,
            subtitle: c.issuer,
            body: c.description,
          ),
          const SizedBox(height: 16),
        ],
      ],
    );

    final languages = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Languages',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final l in EducationData.languages)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: p.background,
                    border: Border.all(color: p.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: p.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          l.level,
                          style: TextStyle(
                            color: p.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: 'Background',
              title: 'Education & languages.',
            ),
          ),
          const SizedBox(height: 40),
          Reveal(
            child: desktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            degreeCard,
                            const SizedBox(height: 16),
                            languages,
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(child: certs),
                    ],
                  )
                : Column(
                    children: [
                      degreeCard,
                      const SizedBox(height: 16),
                      certs,
                      languages,
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
