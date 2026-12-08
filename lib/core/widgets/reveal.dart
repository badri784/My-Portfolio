import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Fade + slide-up animation that plays once when the widget scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  final Widget child;
  final Duration delay;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  final Key _detectorKey = UniqueKey();
  bool _visible = false;

  void _onVisibility(VisibilityInfo info) {
    if (_visible || info.visibleFraction < 0.08) return;
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _detectorKey,
      onVisibilityChanged: _onVisibility,
      child: AnimatedOpacity(
        opacity: _visible ? 1 : 0,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeOut,
        child: AnimatedSlide(
          offset: _visible ? Offset.zero : const Offset(0, 0.06),
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeOutCubic,
          child: widget.child,
        ),
      ),
    );
  }
}
