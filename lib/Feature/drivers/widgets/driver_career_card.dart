import 'package:flutter/material.dart';

import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';

class DriverCareerCard extends StatelessWidget {
  const DriverCareerCard({
    super.key,
    required this.wins,
    required this.podiums,
    required this.starts,
    required this.highlight,
  });

  final int wins;
  final int podiums;
  final int starts;
  final String highlight;

  @override
  Widget build(BuildContext context) => ApexPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        const ApexTitle('TROPHY CABINET', size: 22),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (icon, value, label) in [
              (Icons.emoji_events_outlined, wins, 'Wins'),
              (Icons.military_tech_outlined, podiums, 'Podiums'),
              (Icons.flag_outlined, starts, 'Starts'),
            ])
              Expanded(
                child: Column(
                  spacing: 5,
                  children: [
                    Icon(icon, color: Theme.of(context).colorScheme.primary),
                    ApexTitle('$value', size: 24),
                    Text(label, textAlign: TextAlign.center),
                  ],
                ),
              ),
          ],
        ),
        const Divider(height: 1),
        Text(highlight),
      ],
    ),
  );
}
