import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';
import 'garage_parts.dart';

class BlueprintPainter extends CustomPainter {
  const BlueprintPainter(this.component);
  final GarageComponent component;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(const Color(0xFF101D29), BlendMode.src);
    canvas.scale(size.width / 300, size.height / 200);
    final grid = Paint()
      ..color = const Color(0xFF233646)
      ..strokeWidth = .6;
    for (var x = 0.0; x < 300; x += 12) {
      canvas.drawLine(Offset(x, 0), Offset(x, 200), grid);
    }
    for (var y = 0.0; y < 200; y += 12) {
      canvas.drawLine(Offset(0, y), Offset(300, y), grid);
    }
    final line = Paint()
      ..color = const Color(0xFFABC8D8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final body = Path()
      ..moveTo(48, 100)
      ..lineTo(112, 87)
      ..lineTo(140, 70)
      ..lineTo(206, 72)
      ..lineTo(249, 88)
      ..lineTo(249, 112)
      ..lineTo(206, 128)
      ..lineTo(140, 130)
      ..lineTo(112, 113)
      ..close();
    canvas.drawPath(body, line);
    canvas.drawOval(const Rect.fromLTWH(137, 90, 41, 20), line);
    for (final x in [79.0, 213.0]) {
      canvas.drawLine(Offset(x + 12, 65), Offset(x + 12, 135), line);
      for (final y in [40.0, 135.0]) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y, 24, 25),
            const Radius.circular(4),
          ),
          line,
        );
      }
    }
    const front = Rect.fromLTWH(37, 56, 15, 88);
    const rear = Rect.fromLTWH(247, 60, 16, 80);
    canvas.drawRect(front, line);
    canvas.drawRect(rear, line);
    canvas.drawRect(
      component == GarageComponent.frontWing ? front : rear,
      Paint()
        ..color = ApexColors.accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant BlueprintPainter oldDelegate) =>
      component != oldDelegate.component;
}
