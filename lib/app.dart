import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';

import 'apputtil/apex_theme.dart';
import 'Feature/dashboardscreen/screen/dashboard_screen.dart';
import 'Feature/garage/screen/garage_screen.dart';
import 'Feature/loginscreen/screen/loginscreen.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _themeBoundary = GlobalKey();
  bool _dark = true;
  bool _switching = false;
  Offset _revealOrigin = Offset.zero;
  ui.Image? _previousFrame;

  void _toggleTheme(BuildContext control) {
    if (_switching) return;
    if (MediaQuery.disableAnimationsOf(control)) {
      setState(() => _dark = !_dark);
      return;
    }

    final boundary = _themeBoundary.currentContext?.findRenderObject();
    final switchBox = control.findRenderObject();
    if (boundary is! RenderRepaintBoundary || switchBox is! RenderBox) {
      setState(() => _dark = !_dark);
      return;
    }

    _switching = true;
    _revealOrigin = boundary.globalToLocal(
      switchBox.localToGlobal(switchBox.size.center(Offset.zero)),
    );
    ui.Image? frame;
    try {
      frame = boundary.toImageSync(
        pixelRatio: math.min(MediaQuery.devicePixelRatioOf(control), 1.5),
      );
    } on FlutterError {
      // The viewport can change while the animation snapshot is being taken.
    }
    setState(() {
      _previousFrame = frame;
      _dark = !_dark;
      if (frame == null) _switching = false;
    });
  }

  void _finishReveal() {
    final frame = _previousFrame;
    setState(() {
      _previousFrame = null;
      _switching = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => frame?.dispose());
  }

  late final GoRouter _router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
      ShellRoute(
        builder: (context, state, child) =>
            _ApexShell(path: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/racing',
            builder: (context, state) {
              return _SectionScreen(
                title: 'RACING',
                children: [
                  ApexPanel(
                    child: ListTile(
                      leading: Icon(
                        Icons.flag_outlined,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: const Text(previewRace),
                      subtitle: Text('$previewCircuit · Sample race'),
                    ),
                  ),
                ],
              );
            },
          ),
          GoRoute(
            path: '/explore',
            builder: (context, state) => _SectionScreen(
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
            builder: (context, state) => const _SectionScreen(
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
            builder: (context, state) => _SectionScreen(
              title: 'PROFILE',
              children: [
                const ApexPanel(
                  child: ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text('Guest'),
                    subtitle: Text('Offline preview'),
                  ),
                ),
                ApexPanel(
                  child: ListTile(
                    leading: Icon(
                      Theme.of(context).brightness == Brightness.dark
                          ? Icons.dark_mode_outlined
                          : Icons.light_mode_outlined,
                    ),
                    title: const Text('Appearance'),
                    subtitle: Text(
                      Theme.of(context).brightness == Brightness.dark
                          ? 'Dark mode'
                          : 'Light mode',
                    ),
                    trailing: Builder(
                      builder: (switchContext) => Switch(
                        value:
                            Theme.of(switchContext).brightness ==
                            Brightness.dark,
                        onChanged: (_) => _toggleTheme(switchContext),
                      ),
                    ),
                  ),
                ),
                OutlinedButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Back to welcome'),
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  );

  @override
  void dispose() {
    _previousFrame?.dispose();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'APEX – F1 Fan Universe',
    debugShowCheckedModeBanner: false,
    theme: apexTheme(Brightness.light),
    darkTheme: apexTheme(Brightness.dark),
    themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
    themeAnimationDuration: Duration.zero,
    builder: (context, child) {
      final frame = _previousFrame;
      return Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(key: _themeBoundary, child: child),
          if (frame != null)
            ExcludeSemantics(
              child: AbsorbPointer(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 420),
                  curve: Curves.easeInOutCubic,
                  onEnd: _finishReveal,
                  builder: (context, progress, child) => ClipPath(
                    clipper: _ThemeRevealClip(_revealOrigin, progress),
                    child: child,
                  ),
                  child: RawImage(image: frame, fit: BoxFit.fill),
                ),
              ),
            ),
        ],
      );
    },
    routerConfig: _router,
  );
}

class _ApexShell extends StatelessWidget {
  const _ApexShell({required this.path, required this.child});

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

class _SectionScreen extends StatelessWidget {
  const _SectionScreen({required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: ApexTitle(title)),
    body: ApexScroll(children: children),
  );
}

class _ThemeRevealClip extends CustomClipper<Path> {
  const _ThemeRevealClip(this.origin, this.progress);

  final Offset origin;
  final double progress;

  @override
  Path getClip(Size size) {
    final horizontal = math.max(
      origin.dx.abs(),
      (size.width - origin.dx).abs(),
    );
    final vertical = math.max(origin.dy.abs(), (size.height - origin.dy).abs());
    final radius = math.sqrt(horizontal * horizontal + vertical * vertical);
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(Rect.fromCircle(center: origin, radius: radius * progress));
  }

  @override
  bool shouldReclip(covariant _ThemeRevealClip oldClipper) =>
      origin != oldClipper.origin || progress != oldClipper.progress;
}
