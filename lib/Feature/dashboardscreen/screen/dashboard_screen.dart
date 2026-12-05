import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../apputtil/apex_theme.dart';

const previewRace = 'Italian Grand Prix';
const previewCircuit = 'Monza';

const _metrics = [
  (label: 'Racecraft', value: 92),
  (label: 'Pace', value: 94),
  (label: 'Consistency', value: 89),
  (label: 'Strategy', value: 88),
  (label: 'Qualifying', value: 90),
];

const _lineup = [
  (name: 'Sofia Costa', photo: 'assets/images/costa.jpg'),
  (name: 'Kai Nakamura', photo: 'assets/images/nakamura.jpg'),
];

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const ApexTitle('APEX', size: 36),
        actions: [
          IconButton(
            tooltip: 'Profile',
            onPressed: () => context.go('/profile'),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: ApexScroll(
        children: [
          ApexPanel(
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
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const SizedBox(
                      width: 98,
                      height: 64,
                      child: CustomPaint(painter: _CircuitPainter()),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const _Countdown(),
              ],
            ),
          ),
          ApexPanel(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: 2.5,
                  child: Image.asset(
                    apexCar,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, .35),
                    excludeFromSemantics: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      const ApexTitle('ENGINEERING GARAGE'),
                      FilledButton.icon(
                        onPressed: () => context.go('/explore/garage'),
                        icon: const Icon(Icons.arrow_forward),
                        iconAlignment: IconAlignment.end,
                        label: const Text('Open Garage'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const _FeaturedDriver(),
          const ApexTitle('DRIVER LINEUP', size: 22),
          LayoutBuilder(
            builder: (context, constraints) => Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final driver in _lineup)
                  SizedBox(
                    width: constraints.maxWidth < 280
                        ? constraints.maxWidth
                        : (constraints.maxWidth - 12) / 2,
                    child: ApexPanel(
                      padding: EdgeInsets.zero,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AspectRatio(
                            aspectRatio: 1.15,
                            child: Image.asset(
                              driver.photo,
                              fit: BoxFit.cover,
                              alignment: const Alignment(0, -.32),
                              excludeFromSemantics: true,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              driver.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Countdown extends StatelessWidget {
  const _Countdown();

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

class _FeaturedDriver extends StatelessWidget {
  const _FeaturedDriver();
  @override
  Widget build(BuildContext context) => ApexPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        const ApexTitle('FEATURED DRIVER'),
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: Image.asset(
                'assets/images/moretti.jpg',
                width: 72,
                height: 82,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -.45),
                semanticLabel: 'Portrait of fictional APEX driver A. Moretti',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'A. Moretti',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ],
        ),
        Text(
          'Sample season snapshot',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Column(
                spacing: 4,
                children: [
                  for (final metric in _metrics)
                    Row(
                      children: [
                        Expanded(child: Text(metric.label)),
                        Text(
                          '${metric.value}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            SizedBox.square(
              dimension: 94,
              child: CustomPaint(
                painter: _RadarPainter(
                  _metrics.map((metric) => metric.value).toList(),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _RadarPainter extends CustomPainter {
  const _RadarPainter(this.values);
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
  bool shouldRepaint(covariant _RadarPainter oldDelegate) =>
      !identical(values, oldDelegate.values);
}

class _CircuitPainter extends CustomPainter {
  const _CircuitPainter();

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
  bool shouldRepaint(covariant _CircuitPainter oldDelegate) => false;
}
