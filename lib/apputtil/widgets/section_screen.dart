import 'package:flutter/material.dart';

import 'apex_scroll.dart';
import 'apex_title.dart';

class SectionScreen extends StatelessWidget {
  const SectionScreen({super.key, required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: ApexTitle(title)),
    body: ApexScroll(children: children),
  );
}
