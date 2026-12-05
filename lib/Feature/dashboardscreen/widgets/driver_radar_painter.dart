import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';

class DriverRadarPainter extends CustomPainter {
  const DriverRadarPainter(this.values);
  final List<int> values;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * .47;
    Offset vertex(int index, double scale) {
      final angle = index * math.pi * 2 / values.length - math.pi / 2;
      return center +
          Offset(math.cos(angle), math.sin(angle)) * (radius * scale);
    }

    Path polygon(double Function(int) scale) {
      final points = [
        for (var index = 0; index < values.length; index++)
          vertex(index, scale(index)),
      ];
      return Path()..addPolygon(points, true);
    }

    final grid = Paint()
      ..color = ApexColors.border
      ..style = PaintingStyle.stroke;
    for (final scale in [.33, .66, 1.0]) {
      canvas.drawPath(polygon((_) => scale), grid);
    }
    for (var index = 0; index < values.length; index++) {
      canvas.drawLine(center, vertex(index, 1), grid);
    }
    final data = polygon((index) => values[index] / 100);
    canvas.drawPath(data, Paint()..color = const Color(0x55E10600));
    canvas.drawPath(
      data,
      Paint()
        ..color = ApexColors.accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant DriverRadarPainter oldDelegate) =>
      !identical(values, oldDelegate.values);
}
