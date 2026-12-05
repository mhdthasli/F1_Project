import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../Feature/dashboardscreen/screen/dashboard_screen.dart';
import '../Feature/drivers/screen/driver_detail_screen.dart';
import '../Feature/drivers/widgets/driver_preview_data.dart';
import '../Feature/garage/screen/garage_screen.dart';
import '../Feature/loginscreen/screen/loginscreen.dart';
import '../Feature/profile/screen/profile_screen.dart';
import '../Feature/racing/screen/racing_screen.dart';
import 'apex_theme.dart';
import 'widgets/apex_panel.dart';
import 'widgets/apex_shell.dart';
import 'widgets/section_screen.dart';

GoRouter createAppRouter(ValueChanged<BuildContext> onToggleTheme) => GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
    ShellRoute(
      builder: (context, state, child) =>
          ApexShell(path: state.uri.path, child: child),
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const DashboardScreen(),
          routes: [
            GoRoute(
              path: 'driver/:id',
              redirect: (context, state) =>
                  driverPreviews.any(
                    (driver) => driver.id == state.pathParameters['id'],
                  )
                  ? null
                  : '/home',
              pageBuilder: (context, state) {
                final index = driverPreviews.indexWhere(
                  (driver) => driver.id == state.pathParameters['id'],
                );
                final reducedMotion = MediaQuery.disableAnimationsOf(context);
                return CustomTransitionPage<void>(
                  key: state.pageKey,
                  transitionDuration: reducedMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 350),
                  reverseTransitionDuration: reducedMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 280),
                  child: DriverDetailScreen(index: index),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          FadeTransition(
                            opacity: animation.drive(
                              CurveTween(curve: Curves.easeOutCubic),
                            ),
                            child: child,
                          ),
                );
              },
            ),
          ],
        ),
        GoRoute(
          path: '/racing',
          builder: (context, state) => const RacingScreen(),
        ),
        GoRoute(
          path: '/explore',
          builder: (context, state) => SectionScreen(
            title: 'EXPLORE',
            children: [
              ApexPanel(
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(apexCar, excludeFromSemantics: true),
                    ListTile(
                      title: const Text('Engineering Garage'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.go('/explore/garage'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          routes: [
            GoRoute(
              path: 'garage',
              builder: (context, state) => const GarageScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/shop',
          builder: (context, state) => const SectionScreen(
            title: 'SHOP',
            children: [
              ApexPanel(
                child: ListTile(
                  leading: Icon(Icons.checkroom_outlined),
                  title: Text('Merchandise Studio'),
                  subtitle: Text('Currently unavailable'),
                ),
              ),
            ],
          ),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) =>
              ProfileScreen(onToggleTheme: onToggleTheme),
        ),
      ],
    ),
  ],
);
