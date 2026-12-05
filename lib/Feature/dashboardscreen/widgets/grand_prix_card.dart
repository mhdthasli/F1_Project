import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';
import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';

const previewRace = 'Italian Grand Prix';
const previewCircuit = 'Monza';

class GrandPrixCard extends StatelessWidget {
  const GrandPrixCard({super.key});

  @override
  Widget build(BuildContext context) => ApexPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NEXT GRAND PRIX',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  ApexTitle(previewRace.toUpperCase()),
                  Text(
                    previewCircuit,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const SizedBox(
              width: 98,
              height: 64,
              child: CustomPaint(painter: CircuitPainter()),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const RaceCountdown(),
      ],
    ),
  );
}

class RaceCountdown extends StatelessWidget {
  const RaceCountdown({super.key});

  @override
  Widget build(BuildContext context) {
    const units = [
      ('06', 'Days'),
      ('14', 'Hours'),
      ('27', 'Mins'),
      ('53', 'Secs'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            border: Border.all(color: ApexColors.crimson),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            children: [
              for (final (value, label) in units)
                Expanded(
                  child: Column(
                    children: [
                      ApexTitle(value, size: 22),
                      Text(
                        label,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        Text(
          'Sample countdown',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class CircuitPainter extends CustomPainter {
  const CircuitPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100, size.height / 64);
    final course = Path()
      ..moveTo(88, 50)
      ..cubicTo(78, 59, 43, 61, 35, 54)
      ..lineTo(32, 45)
      ..quadraticBezierTo(32, 40, 25, 36)
      ..lineTo(10, 23)
      ..quadraticBezierTo(7, 18, 11, 14)
      ..lineTo(19, 9)
      ..quadraticBezierTo(26, 7, 30, 16)
      ..lineTo(48, 30)
      ..lineTo(54, 31)
      ..lineTo(58, 36)
      ..lineTo(83, 36)
      ..quadraticBezierTo(99, 36, 88, 50)
      ..close();
    canvas.drawPath(
      course,
      Paint()
        ..color = ApexColors.accent
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant CircuitPainter oldDelegate) => false;
}
