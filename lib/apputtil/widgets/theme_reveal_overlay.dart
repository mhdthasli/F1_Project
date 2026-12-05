import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class ThemeRevealOverlay extends StatelessWidget {
  const ThemeRevealOverlay({
    super.key,
    required this.frame,
    required this.origin,
    required this.onEnd,
  });

  final ui.Image frame;
  final Offset origin;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: AbsorbPointer(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeInOutCubic,
        onEnd: onEnd,
        builder: (context, progress, child) =>
            ClipPath(clipper: ThemeRevealClip(origin, progress), child: child),
        child: RawImage(image: frame, fit: BoxFit.fill),
      ),
    ),
  );
}

class ThemeRevealClip extends CustomClipper<Path> {
  const ThemeRevealClip(this.origin, this.progress);

  final Offset origin;
  final double progress;

  @override
  Path getClip(Size size) {
    final horizontal = math.max(
      origin.dx.abs(),
      (size.width - origin.dx).abs(),
    );
    final vertical = math.max(origin.dy.abs(), (size.height - origin.dy).abs());
    final radius = math.sqrt(horizontal * horizontal + vertical * vertical);
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(Rect.fromCircle(center: origin, radius: radius * progress));
  }

  @override
  bool shouldReclip(covariant ThemeRevealClip oldClipper) =>
      origin != oldClipper.origin || progress != oldClipper.progress;
}
