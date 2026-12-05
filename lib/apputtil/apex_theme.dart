import 'package:flutter/material.dart';

abstract final class ApexColors {
  static const background = Color(0xFF0B0D10);
  static const panel = Color(0xFF161A20);
  static const crimson = Color(0xFFE10600);
  static const accent = Color(0xFFFF534E);
  static const text = Color(0xFFF8FAFC);
  static const muted = Color(0xFF94A3B8);
  static const border = Color(0xFF343B45);
}

const apexCar = 'assets/images/apex-car.jpg';

ThemeData apexTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme = dark
      ? const ColorScheme.dark(
          primary: ApexColors.accent,
          surface: ApexColors.panel,
          onSurface: ApexColors.text,
          onSurfaceVariant: ApexColors.muted,
          outline: ApexColors.border,
          secondaryContainer: Color(0xFF4C191C),
        )
      : const ColorScheme.light(
          primary: Color(0xFFB51C25),
          surface: Colors.white,
          onSurface: Color(0xFF141820),
          onSurfaceVariant: Color(0xFF4B5567),
          outline: Color(0xFFD1D6DF),
          secondaryContainer: Color(0xFFFFDFDF),
        );
  final background = dark ? ApexColors.background : const Color(0xFFF2F4F8);
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: background,
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: scheme.onSurface,
      scrolledUnderElevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: ApexColors.crimson,
        foregroundColor: Colors.white,
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surface,
      indicatorColor: scheme.secondaryContainer,
    ),
  );
}

class ApexTitle extends StatelessWidget {
  const ApexTitle(this.text, {super.key, this.size = 25});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      color: Theme.of(context).colorScheme.onSurface,
      fontSize: size,
      fontWeight: FontWeight.w900,
      fontStyle: FontStyle.italic,
      letterSpacing: .6,
      height: 1.05,
    ),
  );
}

class ApexPanel extends StatelessWidget {
  const ApexPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.antiAlias,
    padding: padding,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      border: Border.all(color: Theme.of(context).colorScheme.outline),
      borderRadius: BorderRadius.circular(14),
    ),
    child: child,
  );
}

class ApexScroll extends StatelessWidget {
  const ApexScroll({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    bottom: false,
    child: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 14,
              children: children,
            ),
          ),
        ),
      ],
    ),
  );
}
