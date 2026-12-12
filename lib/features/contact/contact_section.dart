import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_info.dart';
import '../../core/theme/app_palette.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_helper.dart';
import '../../core/widgets/reveal.dart';
import '../../core/widgets/section_container.dart';
import 'cubit/contact_cubit.dart';
import 'cubit/contact_state.dart';
import 'widgets/contact_form.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final desktop = Responsive.isDesktop(context);

    return BlocProvider(
      create: (_) => ContactCubit(),
      child: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: p.border)),
        ),
        child: SectionContainer(
          child: Reveal(
            child: desktop
                ? const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: _ContactInfo()),
                      SizedBox(width: 56),
                      Expanded(flex: 6, child: ContactForm()),
                    ],
                  )
                : const Column(
                    children: [
                      _ContactInfo(),
                      SizedBox(height: 40),
                      ContactForm(),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  const _ContactInfo();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final mobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Open to Flutter roles, freelance & collaborations',
          style: TextStyle(color: p.textMuted, fontSize: 14),
        ),
        const SizedBox(height: 14),
        Text(
          'Get in touch.',
          style: TextStyle(
            fontSize: mobile ? 32 : 44,
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Have an app idea or a role in mind? Send a short note and I\'ll '
          'get back to you as soon as I can.',
          style: TextStyle(color: p.textMuted, fontSize: 16, height: 1.65),
        ),
        const SizedBox(height: 28),
        Text('Direct Email',
            style: TextStyle(color: p.textMuted, fontSize: 12.5)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SelectableText(
              AppInfo.email,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            BlocBuilder<ContactCubit, ContactState>(
              buildWhen: (a, b) => a.emailCopied != b.emailCopied,
              builder: (context, state) {
                return OutlinedButton.icon(
                  onPressed: () => context.read<ContactCubit>().copyEmail(),
                  icon: Icon(
                    state.emailCopied
                        ? Icons.check_rounded
                        : Icons.copy_rounded,
                    size: 15,
                  ),
                  label: Text(state.emailCopied ? 'Copied' : 'Copy Email'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: p.text,
                    backgroundColor: p.surface,
                    side: BorderSide(color: p.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 28),
        Divider(color: p.border, height: 1),
        const SizedBox(height: 20),
        Text(
          'Elsewhere · Click to open',
          style: TextStyle(color: p.textMuted, fontSize: 12.5),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 22,
          runSpacing: 10,
          children: [
            _LinkText('GitHub', () => openUrl(AppInfo.github)),
            _LinkText('LinkedIn', () => openUrl(AppInfo.linkedin)),
            _LinkText('Call', () => openUrl('tel:${AppInfo.phone}')),
          ],
        ),
      ],
    );
  }
}

class _LinkText extends StatelessWidget {
  const _LinkText(this.label, this.onTap);

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(width: 4),
          const Icon(Icons.north_east_rounded, size: 14),
        ],
      ),
    );
  }
}
