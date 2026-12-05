import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../apputtil/widgets/apex_scroll.dart';
import '../../../apputtil/widgets/apex_title.dart';
import '../widgets/driver_career_card.dart';
import '../widgets/driver_photo_card.dart';
import '../widgets/driver_preview_data.dart';
import '../widgets/driver_race_result.dart';

class DriverDetailScreen extends StatelessWidget {
  const DriverDetailScreen({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final driver = driverPreviews[index];
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
        ),
        title: const ApexTitle('DRIVER PROFILE', size: 22),
      ),
      body: ApexScroll(
        children: [
          DriverPhotoCard(
            id: driver.id,
            name: driver.fullName,
            photo: driver.photo,
            number: driver.number,
          ),
          Text(
            '${driver.country} · ${driver.team}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Text('Fictional driver · Sample career data'),
          DriverCareerCard(
            wins: driver.wins,
            podiums: driver.podiums,
            starts: driver.starts,
            highlight: driver.highlight,
          ),
          const ApexTitle('RACE RESULTS', size: 22),
          for (final result in driver.results)
            DriverRaceResult(
              event: result.event,
              circuit: result.circuit,
              grid: result.grid,
              finish: result.finish,
              points: result.points,
            ),
        ],
      ),
    );
  }
}
