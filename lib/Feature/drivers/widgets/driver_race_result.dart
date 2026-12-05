import 'package:flutter/material.dart';

import '../../../apputtil/widgets/apex_panel.dart';

class DriverRaceResult extends StatelessWidget {
  const DriverRaceResult({
    super.key,
    required this.event,
    required this.circuit,
    required this.grid,
    required this.finish,
    required this.points,
  });

  final String event;
  final String circuit;
  final int grid;
  final int finish;
  final int points;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ApexPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            children: [
              Icon(
                finish == 1 ? Icons.emoji_events_outlined : Icons.flag_outlined,
                color: colors.primary,
                size: 21,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  event,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          Text(circuit, style: TextStyle(color: colors.onSurfaceVariant)),
          Wrap(
            spacing: 15,
            runSpacing: 5,
            children: [
              Text('Grid P$grid'),
              Text('Finish P$finish'),
              Text('+$points pts'),
              if (finish == 1)
                Text('Race win', style: TextStyle(color: colors.primary)),
            ],
          ),
        ],
      ),
    );
  }
}
