import 'package:flutter/material.dart';

import '../../../apputtil/widgets/apex_scroll.dart';
import '../../../apputtil/widgets/apex_title.dart';
import '../../dashboardscreen/widgets/grand_prix_card.dart';
import '../widgets/circuit_map_card.dart';
import '../widgets/circuit_outlines.dart';
import '../widgets/race_weekend_card.dart';

class RacingScreen extends StatefulWidget {
  const RacingScreen({super.key});

  @override
  State<RacingScreen> createState() => RacingScreenState();
}

class RacingScreenState extends State<RacingScreen> {
  static const _circuits = [
    (
      name: previewCircuit,
      event: previewRace,
      map: CircuitOutline.monza,
      note:
          'Long straights lead into tight chicanes that demand precise braking.',
    ),
    (
      name: 'Silverstone',
      event: 'British Grand Prix',
      map: CircuitOutline.silverstone,
      note:
          'Fast, sweeping corners reward drivers who carry speed through each transition.',
    ),
    (
      name: 'Suzuka',
      event: 'Japanese Grand Prix',
      map: CircuitOutline.suzuka,
      note:
          'The figure-eight layout combines flowing corners with a distinctive crossover.',
    ),
  ];

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final circuit = _circuits[_selected];
    return Scaffold(
      appBar: AppBar(title: const ApexTitle('RACING')),
      body: ApexScroll(
        children: [
          const ApexTitle('CIRCUIT MAPS', size: 22),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final (index, entry) in _circuits.indexed)
                ChoiceChip(
                  label: Text(entry.name),
                  selected: index == _selected,
                  onSelected: (_) => setState(() => _selected = index),
                ),
            ],
          ),
          CircuitMapCard(
            event: circuit.event,
            circuit: circuit.name,
            outline: circuit.map,
          ),
          RaceWeekendCard(circuitNote: circuit.note),
        ],
      ),
    );
  }
}
