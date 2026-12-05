import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';
import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';

class GaragePreviewCard extends StatelessWidget {
  const GaragePreviewCard({super.key, required this.onOpen});
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) => ApexPanel(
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
                onPressed: onOpen,
                icon: const Icon(Icons.arrow_forward),
                iconAlignment: IconAlignment.end,
                label: const Text('Open Garage'),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
