import 'package:flutter/material.dart';

import '../../../apputtil/apex_theme.dart';
import '../../../apputtil/widgets/apex_title.dart';

class DriverPhotoCard extends StatefulWidget {
  const DriverPhotoCard({
    super.key,
    required this.id,
    required this.name,
    required this.photo,
    required this.number,
    this.onTap,
    this.aspectRatio,
  });

  final String id;
  final String name;
  final String photo;
  final String number;
  final VoidCallback? onTap;
  final double? aspectRatio;

  @override
  State<DriverPhotoCard> createState() => DriverPhotoCardState();
}

class DriverPhotoCardState extends State<DriverPhotoCard> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null;
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final raised = interactive && (_pressed || _hovered) && !reducedMotion;
    return AnimatedContainer(
      duration: reducedMotion
          ? Duration.zero
          : const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      transformAlignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, .0015)
        ..rotateX(raised ? .10 : 0)
        ..rotateY(raised ? -.09 : 0),
      child: Material(
        color: const Color(0xFF161A20),
        elevation: raised ? 10 : 4,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHover: interactive
              ? (value) => setState(() => _hovered = value)
              : null,
          onHighlightChanged: interactive
              ? (value) => setState(() => _pressed = value)
              : null,
          child: AspectRatio(
            aspectRatio: widget.aspectRatio ?? (interactive ? .95 : 1.35),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: 'driver-photo-${widget.id}',
                  child: Image.asset(
                    widget.photo,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -.48),
                    excludeFromSemantics: true,
                  ),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x000B0D10), Color(0xFF0B0D10)],
                      stops: [.38, 1],
                    ),
                  ),
                ),
                Positioned(
                  top: 9,
                  left: 10,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xD90B0D10),
                      border: Border.all(color: ApexColors.accent),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 4,
                      ),
                      child: Text(
                        '#${widget.number}',
                        style: const TextStyle(
                          color: ApexColors.text,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 10,
                  right: 10,
                  child: Theme(
                    data: apexTheme(Brightness.dark),
                    child: Row(
                      children: [
                        Expanded(
                          child: ApexTitle(
                            widget.name,
                            size: interactive ? 19 : 28,
                          ),
                        ),
                        if (interactive)
                          const Icon(
                            Icons.arrow_outward,
                            color: ApexColors.text,
                            size: 17,
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
