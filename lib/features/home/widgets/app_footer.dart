import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_info.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/url_helper.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final mobile = Responsive.isMobile(context);

    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: p.border)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.horizontalPadding(context),
              vertical: mobile ? 36 : 48,
            ),
            child: mobile
                ? const Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _BrandBlock(centered: true),
                      SizedBox(height: 24),
                      _SocialRow(),
                      SizedBox(height: 24),
                      _CopyrightBlock(centered: true),
                    ],
                  )
                : const Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 5, child: _BrandBlock(centered: false)),
                      Gap(24),
                      Expanded(flex: 4, child: Center(child: _SocialRow())),
                      Gap(24),
                      Expanded(
                          flex: 4, child: _CopyrightBlock(centered: false)),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _BrandBlock extends StatelessWidget {
  const _BrandBlock({required this.centered});

  final bool centered;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = isDark ? const Color(0xFFB4C8F0) : p.primary;

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        RichText(
          textAlign: centered ? TextAlign.center : TextAlign.start,
          text: TextSpan(
            children: [
              TextSpan(
                text: '${AppInfo.firstName} ',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: p.text,
                ),
              ),
              TextSpan(
                text: AppInfo.lastName,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.italic,
                  color: accentColor,
                ),
              ),
            ],
          ),
        ),
        const Gap(10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Text(
            AppInfo.footerTagline,
            textAlign: centered ? TextAlign.center : TextAlign.start,
            style: TextStyle(
              color: p.textMuted,
              fontSize: 13.5,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialRow extends StatelessWidget {
  const _SocialRow();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        _SocialIconButton(
          icon: FontAwesomeIcons.github,
          tooltip: 'GitHub',
          onTap: () => openUrl(AppInfo.github),
        ),
        _SocialIconButton(
          icon: FontAwesomeIcons.linkedin,
          tooltip: 'LinkedIn',
          onTap: () => openUrl(AppInfo.linkedin),
        ),
        _SocialIconButton(
          icon: FontAwesomeIcons.envelope,
          tooltip: 'Email',
          onTap: () => openUrl('mailto:${AppInfo.email}'),
        ),
        _SocialIconButton(
          icon: FontAwesomeIcons.whatsapp,
          tooltip: 'WhatsApp',
          onTap: () => openUrl(AppInfo.whatsapp),
        ),
      ],
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  const _SocialIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final FaIconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, _hover ? -3 : 0, 0),
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _hover
                  ? p.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _hover ? p.primary : p.border),
            ),
            child: Center(
              child: FaIcon(
                widget.icon,
                size: 17,
                color: _hover ? p.primary : p.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CopyrightBlock extends StatelessWidget {
  const _CopyrightBlock({required this.centered});

  final bool centered;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.end,
      children: [
        Text(
          AppInfo.name,
          style: TextStyle(
            color: p.text,
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '© ${DateTime.now().year} All Rights Reserved',
          style: TextStyle(
            color: p.textMuted,
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }
}
