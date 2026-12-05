import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../apputtil/widgets/apex_scroll.dart';
import '../../../apputtil/widgets/apex_title.dart';
import '../widgets/driver_lineup.dart';
import '../widgets/featured_driver_card.dart';
import '../widgets/garage_preview_card.dart';
import '../widgets/grand_prix_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const ApexTitle('APEX', size: 36),
        actions: [
          IconButton(
            tooltip: 'Profile',
            onPressed: () => context.go('/profile'),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: ApexScroll(
        children: [
          const GrandPrixCard(),
          GaragePreviewCard(onOpen: () => context.go('/explore/garage')),
          const FeaturedDriverCard(),
          const ApexTitle('DRIVER LINEUP', size: 22),
          const DriverLineup(),
        ],
      ),
    );
  }
}
