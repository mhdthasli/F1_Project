import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../drivers/widgets/driver_photo_card.dart';
import '../../drivers/widgets/driver_preview_data.dart';

class DriverLineup extends StatelessWidget {
  const DriverLineup({super.key});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final driver in driverPreviews.skip(1))
          SizedBox(
            width: constraints.maxWidth < 280
                ? constraints.maxWidth
                : (constraints.maxWidth - 12) / 2,
            child: DriverPhotoCard(
              id: driver.id,
              name: driver.name,
              photo: driver.photo,
              number: driver.number,
              onTap: () => context.push('/home/driver/${driver.id}'),
            ),
          ),
      ],
    ),
  );
}
