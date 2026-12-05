import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';
import '../../../apputtil/widgets/apex_title.dart';

class WelcomeHero extends StatelessWidget {
  const WelcomeHero({super.key});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const ApexTitle('APEX', size: 72),
      Container(height: 3, width: 120, color: ApexColors.crimson),
      const SizedBox(height: 14),
      const ApexTitle('F1 FAN UNIVERSE', size: 20),
      const SizedBox(height: 28),
      ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset(
          apexCar,
          fit: BoxFit.cover,
          semanticLabel: 'Black and crimson APEX race car',
        ),
      ),
    ],
  );
}
