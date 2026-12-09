import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../theme/app_palette.dart';
import '../theme/app_theme.dart';
import '../theme/theme_cubit.dart';

/// Light / Dark segmented toggle with circular reveal transition.
class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: p.surface,
            border: Border.all(color: p.border),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Segment(
                label: 'Light',
                icon: Icons.wb_sunny_outlined,
                selected: mode == ThemeMode.light,
                targetMode: ThemeMode.light,
              ),
              _Segment(
                label: 'Dark',
                icon: Icons.dark_mode_outlined,
                selected: mode == ThemeMode.dark,
                targetMode: ThemeMode.dark,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.targetMode,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final ThemeMode targetMode;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final fg = selected ? p.onInverse : p.textMuted;
    return ThemeSwitcher(
      clipper: const ThemeSwitcherCircleClipper(),
      builder: (switcherContext) {
        return InkWell(
          onTap: () {
            if (selected) return;
            final nextTheme = targetMode == ThemeMode.dark
                ? AppTheme.dark()
                : AppTheme.light();
            context.read<ThemeCubit>().setMode(targetMode);
            ThemeSwitcher.of(switcherContext).changeTheme(
              theme: nextTheme,
              isReversed: false,
            );
          },
          borderRadius: BorderRadius.circular(7),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 450),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: selected ? p.inverse : Colors.transparent,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 14, color: fg),
                const SizedBox(width: 6),
                Text(label, style: TextStyle(color: fg, fontSize: 12.5)),
              ],
            ),
          ),
        );
      },
    );
  }
}
