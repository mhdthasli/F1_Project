import 'package:flutter/material.dart';
import '../../../apputtil/widgets/apex_panel.dart';

const _lineup = [
  (name: 'Sofia Costa', photo: 'assets/images/costa.jpg'),
  (name: 'Kai Nakamura', photo: 'assets/images/nakamura.jpg'),
];

class DriverLineup extends StatelessWidget {
  const DriverLineup({super.key});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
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
  );
}
