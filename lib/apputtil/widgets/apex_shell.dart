import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ApexShell extends StatelessWidget {
  const ApexShell({super.key, required this.path, required this.child});

  static const _tabs = [
    (path: '/home', icon: Icons.home_outlined, label: 'Home'),
    (path: '/racing', icon: Icons.flag_outlined, label: 'Racing'),
    (path: '/explore', icon: Icons.explore_outlined, label: 'Explore'),
    (path: '/shop', icon: Icons.shopping_bag_outlined, label: 'Shop'),
    (path: '/profile', icon: Icons.person_outline, label: 'Profile'),
  ];
  final String path;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final selected = _tabs.indexWhere(
      (tab) => path == tab.path || path.startsWith('${tab.path}/'),
    );
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected < 0 ? 0 : selected,
        onDestinationSelected: (index) => context.go(_tabs[index].path),
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(
                tab.icon,
                color: Theme.of(context).colorScheme.primary,
              ),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}
