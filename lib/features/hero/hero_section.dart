import 'package:flutter/material.dart';

import '../../core/constants/app_info.dart';
import '../../core/theme/app_palette.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/section_keys.dart';
import '../../core/utils/url_helper.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/reveal.dart';
import '../../core/widgets/section_container.dart';
import '../../core/widgets/theme_switch.dart';
import 'widgets/profile_photo_card.dart';
import 'widgets/stats_row.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final desktop = Responsive.isDesktop(context);

    final intro = _Intro();
    const visual = ProfilePhotoCard();

    return SectionContainer(
      verticalPadding: 72,
      child: Column(
        children: [
          Reveal(
            child: desktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 11, child: intro),
                      const SizedBox(width: 48),
                      const Expanded(flex: 10, child: visual),
                    ],
                  )
                : Column(
                    children: [intro, const SizedBox(height: 40), visual],
                  ),
          ),
          const SizedBox(height: 56),
          const Reveal(delay: Duration(milliseconds: 150), child: StatsRow()),
        ],
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final mobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${AppInfo.role} · ${AppInfo.location}',
          style: TextStyle(color: p.textMuted, fontSize: 14),
        ),
        const SizedBox(height: 18),
        Text(
          'Building clean, scalable mobile apps.',
          style: TextStyle(
            fontSize: mobile ? 40 : 60,
            fontWeight: FontWeight.w800,
            height: 1.04,
            letterSpacing: -2,
          ),
        ),
        const SizedBox(height: 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            AppInfo.summary,
            style: TextStyle(color: p.textMuted, fontSize: 17, height: 1.65),
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            AppButton(
              label: 'Explore Projects',
              icon: Icons.south_east_rounded,
              onPressed: () => SectionKeys.scrollTo(AppSection.work),
            ),
            AppButton(
              label: 'GitHub',
              icon: Icons.code_rounded,
              type: AppButtonType.outlined,
              onPressed: () => openUrl(AppInfo.github),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Divider(color: p.border, height: 1),
        const SizedBox(height: 20),
        Wrap(
          spacing: 20,
          runSpacing: 14,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'Flutter Web portfolio · Bloc (Cubit)',
              style: TextStyle(color: p.textMuted, fontSize: 12.5),
            ),
            const ThemeSwitch(),
          ],
        ),
      ],
    );
  }
}
