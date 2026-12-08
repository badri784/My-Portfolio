import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../utils/responsive.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final mobile = Responsive.isMobile(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow, style: TextStyle(color: p.textMuted, fontSize: 14)),
        const SizedBox(height: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: mobile ? 32 : 44,
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -1,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              subtitle!,
              style: TextStyle(color: p.textMuted, fontSize: 16, height: 1.6),
            ),
          ),
        ],
      ],
    );
  }
}
