import 'package:flutter/material.dart';

import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';

import 'circuit_map_painter.dart';
import 'circuit_outlines.dart';

class CircuitMapCard extends StatelessWidget {
  const CircuitMapCard({
    super.key,
    required this.event,
    required this.circuit,
    required this.outline,
  });

  final String event;
  final String circuit;
  final CircuitOutline outline;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ApexPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          ApexTitle(event),
          Text(
            '$circuit · Illustrative circuit map',
            style: TextStyle(color: colors.onSurfaceVariant),
          ),
          Semantics(
            image: true,
            label: '$circuit circuit layout',
            child: AspectRatio(
              aspectRatio: 1.65,
              child: CustomPaint(
                key: const ValueKey('racing-circuit-map'),
                painter: CircuitMapPainter(
                  outline,
                  colors.primary,
                  colors.surfaceContainer,
                  colors.outline,
                ),
              ),
            ),
          ),
          const Row(
            children: [
              Icon(Icons.flag_outlined, size: 17),
              SizedBox(width: 6),
              Text('Start / Finish'),
            ],
          ),
        ],
      ),
    );
  }
}
