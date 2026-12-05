import 'package:flutter/material.dart';
import 'garage_parts.dart';
import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';

class GaragePartDetails extends StatelessWidget {
  const GaragePartDetails({
    super.key,
    required this.component,
    required this.onSelected,
  });

  final GarageComponent component;
  final ValueChanged<GarageComponent> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 14,
    children: [
      Wrap(
        spacing: 8,
        children: [
          for (final wing in GarageComponent.values)
            ChoiceChip(
              label: Text(wing.title),
              selected: component == wing,
              onSelected: (_) => onSelected(wing),
            ),
        ],
      ),
      ApexPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            ApexTitle(component.title.toUpperCase()),
            Text(component.description),
            Text(
              component.focus,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
          ],
        ),
      ),
    ],
  );
}
