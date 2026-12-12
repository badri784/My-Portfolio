

import 'package:ahmed_portfolio/core/theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SocialIconButton extends StatefulWidget {
  const SocialIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final FaIconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<SocialIconButton> {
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
+