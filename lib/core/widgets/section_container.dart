import 'package:flutter/material.dart';

import '../utils/responsive.dart';

/// Centers content with a max width and consistent side padding.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.verticalPadding = 96,
  });

  final Widget child;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final vertical = Responsive.isMobile(context)
        ? verticalPadding * 0.7
        : verticalPadding;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: vertical,
          ),
          child: child,
        ),
      ),
    );
  }
}
