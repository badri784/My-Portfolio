import 'package:flutter/material.dart';

import '../../../core/constants/app_info.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/responsive.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      decoration: BoxDecoration(border: Border(top: BorderSide(color: p.border))),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.horizontalPadding(context),
              vertical: 28,
            ),
            child: Text(
              '© ${DateTime.now().year} ${AppInfo.name}. Built with Flutter Web.',
              style: TextStyle(color: p.textMuted, fontSize: 13),
            ),
          ),
        ),
      ),
    );
  }
}
