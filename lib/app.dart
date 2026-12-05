import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'apputtil/apex_theme.dart';
import 'apputtil/app_router.dart';
import 'apputtil/widgets/theme_reveal_overlay.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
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

  late final _router = createAppRouter(_toggleTheme);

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
            ThemeRevealOverlay(
              frame: frame,
              origin: _revealOrigin,
              onEnd: _finishReveal,
            ),
        ],
      );
    },
    routerConfig: _router,
  );
}
