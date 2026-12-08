import 'package:flutter/material.dart';

import '../../../core/theme/app_palette.dart';
import '../../../core/utils/responsive.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  static const _stats = [
    _Stat('5', 'Apps Built', 'Cross-platform Flutter apps'),
    _Stat('2', 'State Managers', 'Bloc (Cubit) & Riverpod'),
    _Stat('AR / EN', 'Bilingual', 'Arabic native, English good'),
    _Stat('2026', 'Graduate', 'New Cairo University'),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final mobile = Responsive.isMobile(context);

    final items = [for (final s in _stats) _StatItem(stat: s)];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: p.border)),
      ),
      child: mobile
          ? Wrap(
              runSpacing: 24,
              children: [
                for (final item in items)
                  FractionallySizedBox(widthFactor: 0.5, child: item),
              ],
            )
          : Row(
              children: [for (final item in items) Expanded(child: item)],
            ),
    );
  }
}

class _Stat {
  const _Stat(this.value, this.label, this.caption);
  final String value;
  final String label;
  final String caption;
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.stat});

  final _Stat stat;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          stat.value,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          stat.label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 2),
        Text(stat.caption, style: TextStyle(color: p.textMuted, fontSize: 12)),
      ],
    );
  }
}
