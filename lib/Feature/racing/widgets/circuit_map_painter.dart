import 'package:flutter/material.dart';
import 'circuit_outlines.dart';

class CircuitMapPainter extends CustomPainter {
  const CircuitMapPainter(
    this.outline,
    this.accent,
    this.background,
    this.grid,
  );
  final CircuitOutline outline;
  final Color accent;
  final Color background;
  final Color grid;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(10),
    );
    canvas.drawRRect(bounds, Paint()..color = background);
    canvas.save();
    canvas.clipRRect(bounds);
    final gridPaint = Paint()
      ..color = grid.withValues(alpha: .32)
      ..strokeWidth = .65;
    for (var x = 16.0; x < size.width; x += 16) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (var y = 16.0; y < size.height; y += 16) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final scale = (size.width / 300).clamp(0.0, size.height / 180);
    canvas.translate(
      (size.width - 300 * scale) / 2,
      (size.height - 180 * scale) / 2,
    );
    canvas.scale(scale);
    final (path, start) = circuitOutlinePath(outline);
    canvas.drawPath(
      path,
      Paint()
        ..color = accent.withValues(alpha: .18)
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 12,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 4,
    );
    canvas.drawCircle(start, 6, Paint()..color = background);
    canvas.drawCircle(start, 4.2, Paint()..color = accent);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CircuitMapPainter oldDelegate) =>
      outline != oldDelegate.outline ||
      accent != oldDelegate.accent ||
      background != oldDelegate.background ||
      grid != oldDelegate.grid;
}
