import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

enum AppButtonType { filled, outlined }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.filled,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final AppButtonType type;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final filled = type == AppButtonType.filled;

    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        ),
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(filled ? p.primary : p.surface),
        foregroundColor: WidgetStatePropertyAll(filled ? p.onPrimary : p.text),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: filled ? BorderSide.none : BorderSide(color: p.border),
          ),
        ),
        textStyle: WidgetStatePropertyAll(
          Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          if (icon != null) ...[
            const SizedBox(width: 8),
            Icon(icon, size: 16),
          ],
        ],
      ),
    );
  }
}
