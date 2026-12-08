import 'package:flutter/material.dart';

enum AppSection { home, work, skills, education, contact }

/// One GlobalKey per section so the navbar can scroll to it.
class SectionKeys {
  SectionKeys._();

  static final Map<AppSection, GlobalKey> _keys = {
    for (final s in AppSection.values) s: GlobalKey(debugLabel: s.name),
  };

  static GlobalKey of(AppSection section) => _keys[section]!;

  static void scrollTo(AppSection section) {
    final ctx = _keys[section]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
    );
  }
}
