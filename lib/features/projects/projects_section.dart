import 'package:flutter/material.dart';

import '../../core/constants/app_info.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/reveal.dart';
import '../../core/widgets/section_container.dart';
import '../../core/widgets/section_header.dart';
import 'projects_data.dart';
import 'widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.isMobile(context) ? 1 : 2;
    const projects = ProjectsData.all;

    final rows = <Widget>[];
    for (var i = 0; i < projects.length; i += columns) {
      final slice = projects.skip(i).take(columns).toList();
      rows.add(
        Reveal(
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var j = 0; j < columns; j++) ...[
                  if (j > 0) const SizedBox(width: 20),
                  Expanded(
                    child: j < slice.length
                        ? ProjectCard(project: slice[j])
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
      rows.add(const SizedBox(height: 20));
    }

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: 'Selected work',
              title: 'Apps I\'ve built.',
              subtitle:
                  'Five Flutter projects, each one focused on clean structure, '
                  'smooth state handling and real-world features.',
            ),
          ),
          const SizedBox(height: 40),
          ...rows,
          const SizedBox(height: 12),
          Reveal(
            child: AppButton(
              label: 'See more on GitHub',
              icon: Icons.north_east_rounded,
              type: AppButtonType.outlined,
              onPressed: () => openUrl(AppInfo.github),
            ),
          ),
        ],
      ),
    );
  }
}
