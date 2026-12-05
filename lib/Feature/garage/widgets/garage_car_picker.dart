import 'package:flutter/material.dart';

import '../../../apputtil/widgets/apex_title.dart';
import 'garage_selections.dart';

class GarageCarPicker extends StatelessWidget {
  const GarageCarPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      const ApexTitle('SELECT CAR', size: 20),
      Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          for (final (index, car) in garageCars.indexed)
            ChoiceChip(
              avatar: Icon(Icons.circle, size: 14, color: car.highlight),
              label: Text(car.name),
              selected: index == selected,
              onSelected: (_) => onSelected(index),
            ),
        ],
      ),
    ],
  );
}
