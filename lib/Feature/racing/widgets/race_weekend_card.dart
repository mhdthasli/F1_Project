import 'package:flutter/material.dart';

import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';

class RaceWeekendCard extends StatelessWidget {
  const RaceWeekendCard({super.key, required this.circuitNote});

  final String circuitNote;

  @override
  Widget build(BuildContext context) => ApexPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        const ApexTitle('RACE WEEKEND', size: 22),
        Text(circuitNote),
        const Divider(height: 1),
        for (final (day, session) in const [
          ('Friday', 'Free Practice 1 & 2'),
          ('Saturday', 'Free Practice 3 & Qualifying'),
          ('Sunday', 'Grand Prix'),
        ])
          Row(
            children: [
              SizedBox(width: 86, child: Text(day)),
              Expanded(
                child: Text(
                  session,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        Text(
          'Sample weekend schedule',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}
