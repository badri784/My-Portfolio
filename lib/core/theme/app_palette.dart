import 'package:flutter/material.dart';

/// All app colors live here. Access with `context.palette`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.border,
    required this.text,
    required this.textMuted,
    required this.primary,
    required this.onPrimary,
    required this.inverse,
    required this.onInverse,
  });

  final Color background;
  final Color surface;
  final Color border;
  final Color text;
  final Color textMuted;
  final Color primary;
  final Color onPrimary;
  final Color inverse;
  final Color onInverse;

  static const light = AppPalette(
    background: Color(0xFFFAFAF8),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFE6E6E2),
    text: Color(0xFF111111),
    textMuted: Color(0xFF5E5E5E),
    primary: Color(0xFF1D4ED8),
    onPrimary: Color(0xFFFFFFFF),
    inverse: Color(0xFF111111),
    onInverse: Color(0xFFFFFFFF),
  );

  static const dark = AppPalette(
    background: Color(0xFF0E0E10),
    surface: Color(0xFF17171A),
    border: Color(0xFF2A2A2F),
    text: Color(0xFFF3F3F1),
    textMuted: Color(0xFFA2A2AB),
    primary: Color(0xFF4F7BFF),
    onPrimary: Color(0xFFFFFFFF),
    inverse: Color(0xFFF3F3F1),
    onInverse: Color(0xFF111111),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? border,
    Color? text,
    Color? textMuted,
    Color? primary,
    Color? onPrimary,
    Color? inverse,
    Color? onInverse,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      inverse: inverse ?? this.inverse,
      onInverse: onInverse ?? this.onInverse,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      border: Color.lerp(border, other.border, t)!,
      text: Color.lerp(text, other.text, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      inverse: Color.lerp(inverse, other.inverse, t)!,
      onInverse: Color.lerp(onInverse, other.onInverse, t)!,
    );
  }
}

extension PaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}
