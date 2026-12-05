import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';
import '../../drivers/widgets/driver_photo_card.dart';
import '../../drivers/widgets/driver_preview_data.dart';
import 'driver_radar_painter.dart';

const _metrics = [
  (label: 'Racecraft', value: 92),
  (label: 'Pace', value: 94),
  (label: 'Consistency', value: 89),
  (label: 'Strategy', value: 88),
  (label: 'Qualifying', value: 90),
];

class FeaturedDriverCard extends StatelessWidget {
  const FeaturedDriverCard({super.key});
  @override
  Widget build(BuildContext context) => ApexPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        const ApexTitle('FEATURED DRIVER'),
        DriverPhotoCard(
          id: driverPreviews[0].id,
          name: driverPreviews[0].name,
          photo: driverPreviews[0].photo,
          number: driverPreviews[0].number,
          aspectRatio: 1.85,
          onTap: () => context.push('/home/driver/moretti'),
        ),
        Text(
          'Sample season snapshot',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Column(
                spacing: 4,
                children: [
                  for (final metric in _metrics)
                    Row(
                      children: [
                        Expanded(child: Text(metric.label)),
                        Text(
                          '${metric.value}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            SizedBox.square(
              dimension: 94,
              child: CustomPaint(
                painter: DriverRadarPainter(
                  _metrics.map((metric) => metric.value).toList(),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
