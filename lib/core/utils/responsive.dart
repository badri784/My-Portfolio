import 'package:flutter/material.dart';

class Responsive {
  Responsive._();

  static const double mobileBreak = 720;
  static const double tabletBreak = 1024;
  static const double maxContentWidth = 1100;

  static bool isMobile(BuildContext c) =>
      MediaQuery.sizeOf(c).width < mobileBreak;

  static bool isDesktop(BuildContext c) =>
      MediaQuery.sizeOf(c).width >= tabletBreak;

  static double horizontalPadding(BuildContext c) => isMobile(c) ? 20 : 32;
}
