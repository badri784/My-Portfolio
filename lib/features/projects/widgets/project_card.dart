import 'package:ahmed_portfolio/core/utils/url_helper.dart';
import 'package:ahmed_portfolio/features/home/widgets/social_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/theme/app_palette.dart';
import '../../../core/widgets/tag_chip.dart';
import '../project_model.dart';

class ProjectCard extends StatefulWidget {
  const ProjectCard({super.key, required this.project});

  final ProjectModel project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final project = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _hover ? p.primary : p.border),
          boxShadow: [
            if (_hover)
              BoxShadow(
                color: p.primary.withValues(alpha: 0.12),
                blurRadius: 30,
                offset: const Offset(0, 14),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: p.inverse,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(project.icon, color: p.onInverse, size: 22),
                ),
                const Spacer(),
                project.downloadUrl != null
                    ? IconButton(
                        icon: const Icon(Icons.get_app_sharp),
                        onPressed: () {
                          openUrl(project.downloadUrl!);
                        },
                      )
                    : const SizedBox.shrink(),
                project.githubUrl != null
                    ? SocialIconButton(
                        icon: FontAwesomeIcons.github,
                        tooltip: 'GitHub',
                        onTap: () {
                          openUrl(project.githubUrl!);
                        })
                    : const SizedBox.shrink()
              ],
            ),
            const SizedBox(height: 20),
            Text(
              project.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              project.description,
              style: TextStyle(color: p.textMuted, fontSize: 14.5, height: 1.6),
            ),
            const SizedBox(height: 16),
            for (final h in project.highlights)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 7, right: 10),
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: p.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        h,
                        style: TextStyle(
                          color: p.textMuted,
                          fontSize: 13.5,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const Spacer(),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final t in project.stack) TagChip(t)],
            ),
          ],
        ),
      ),
    );
  }
}
