import 'package:flutter/material.dart';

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
