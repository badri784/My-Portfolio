import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/constants/app_info.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/section_keys.dart';
import '../../../core/widgets/app_button.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  static const double height = 72;

  static const _links = <AppSection, String>{
    AppSection.work: 'Work',
    AppSection.skills: 'Skills',
    AppSection.education: 'Education',
    AppSection.contact: 'Contact',
  };

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final mobile = Responsive.isMobile(context);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: p.background.withValues(alpha: 0.82),
            border: Border(bottom: BorderSide(color: p.border)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: Responsive.maxContentWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.horizontalPadding(context),
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => SectionKeys.scrollTo(AppSection.home),
                      child: const Text(
                        AppInfo.shortName,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (!mobile) ...[
                      for (final entry in _links.entries)
                        _NavLink(
                          label: entry.value,
                          onTap: () => SectionKeys.scrollTo(entry.key),
                        ),
                      const Spacer(),
                      AppButton(
                        label: 'Hire Me',
                        onPressed: () => SectionKeys.scrollTo(AppSection.contact),
                      ),
                    ] else
                      PopupMenuButton<AppSection>(
                        icon: const Icon(Icons.menu_rounded),
                        color: p.surface,
                        onSelected: SectionKeys.scrollTo,
                        itemBuilder: (_) => [
                          for (final entry in _links.entries)
                            PopupMenuItem(
                              value: entry.key,
                              child: Text(entry.value),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 180),
            style: TextStyle(
              fontSize: 14,
              color: _hover ? p.text : p.textMuted,
              fontWeight: FontWeight.w500,
            ),
            child: Text(widget.label),
          ),
        ),
      ),
    );
  }
}
