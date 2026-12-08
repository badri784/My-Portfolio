import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A small code window showing a real Cubit from Ahmed's work.
/// Always dark, in both themes.
class CodeCard extends StatelessWidget {
  const CodeCard({super.key});

  static const _bg = Color(0xFF111114);
  static const _line = Color(0xFF26262C);
  static const _plain = Color(0xFFE4E4E7);
  static const _keyword = Color(0xFFC792EA);
  static const _type = Color(0xFF7FDBCA);
  static const _fn = Color(0xFF82AAFF);
  static const _muted = Color(0xFF7C7C86);

  TextSpan _s(String t, [Color c = _plain]) =>
      TextSpan(text: t, style: TextStyle(color: c));

  @override
  Widget build(BuildContext context) {
    final mono = GoogleFonts.jetBrainsMono(fontSize: 12.5, height: 1.7);

    return Container(
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _line),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _line)),
            ),
            child: Row(
              children: [
                for (final c in const [
                  Color(0xFFFF5F57),
                  Color(0xFFFEBC2E),
                  Color(0xFF28C840),
                ])
                  Container(
                    width: 10,
                    height: 10,
                    margin: const EdgeInsets.only(right: 7),
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                  ),
                const SizedBox(width: 8),
                Text(
                  'prayer_cubit.dart',
                  style: mono.copyWith(color: _muted, fontSize: 11.5),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SelectableText.rich(
              TextSpan(
                style: mono,
                children: [
                  _s('class ', _keyword),
                  _s('PrayerCubit ', _type),
                  _s('extends ', _keyword),
                  _s('Cubit', _type),
                  _s('<PrayerState> {\n'),
                  _s('  PrayerCubit() : '),
                  _s('super', _keyword),
                  _s('(PrayerInitial());\n\n'),
                  _s('  Future', _type),
                  _s('<void> '),
                  _s('loadTimes', _fn),
                  _s('() '),
                  _s('async ', _keyword),
                  _s('{\n'),
                  _s('    emit', _fn),
                  _s('(PrayerLoading());\n'),
                  _s('    final ', _keyword),
                  _s('pos = '),
                  _s('await ', _keyword),
                  _s('Geolocator', _type),
                  _s('.'),
                  _s('getCurrentPosition', _fn),
                  _s('();\n'),
                  _s('    emit', _fn),
                  _s('(PrayerLoaded(\n'),
                  _s('      next: '),
                  _s('Adhan', _type),
                  _s('.'),
                  _s('nextPrayer', _fn),
                  _s('(pos),\n    ));\n  }\n}'),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: _line)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Pray in Time — Flutter · BLoC',
                    style: mono.copyWith(color: _muted, fontSize: 11.5)),
                Text('Dart',
                    style: mono.copyWith(color: _muted, fontSize: 11.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
