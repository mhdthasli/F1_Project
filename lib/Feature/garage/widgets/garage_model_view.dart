import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';
import 'car_mesh.dart';
import 'garage_scene_painter.dart';
import 'garage_selections.dart';
import 'garage_parts.dart';

class GarageModelView extends StatefulWidget {
  const GarageModelView({
    super.key,
    required this.component,
    required this.selected,
  });

  final GarageComponent component;
  final int selected;

  @override
  State<GarageModelView> createState() => GarageModelViewState();
}

class GarageModelViewState extends State<GarageModelView> {
  static final _cars = [
    for (final car in garageCars)
      buildCarMesh(car.color, frontSpan: car.frontSpan, rearRise: car.rearRise),
  ];

  static const _defaultYaw = -.62;
  static const _defaultPitch = .42;

  double _yaw = _defaultYaw;
  double _pitch = _defaultPitch;
  double _zoom = 1;
  double _gestureZoom = 1;

  void _setZoom(double value) => setState(() => _zoom = value.clamp(.8, 1.65));

  @override
  Widget build(BuildContext context) {
    final carIndex = widget.selected;
    final subject = garageCars[carIndex].name;
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onScaleStart: (_) => _gestureZoom = _zoom,
          onScaleUpdate: (details) => setState(() {
            if (details.pointerCount > 1) {
              _zoom = (_gestureZoom * details.scale).clamp(.8, 1.65);
            } else {
              _yaw = (_yaw + details.focalPointDelta.dx * .014) % (2 * math.pi);
              _pitch = (_pitch + details.focalPointDelta.dy * .009).clamp(
                .16,
                1.15,
              );
            }
          }),
          child: Semantics(
            label: '3D preview of $subject. Drag to rotate or pinch to zoom.',
            child: CustomPaint(
              key: const ValueKey('garage-car-model'),
              painter: GarageScenePainter(
                yaw: _yaw,
                pitch: _pitch,
                zoom: _zoom,
                component: widget.component,
                mesh: _cars[carIndex],
                highlight: garageCars[carIndex].highlight,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 4,
          right: 4,
          child: Row(
            children: [
              IconButton(
                tooltip: 'Zoom out',
                color: ApexColors.text,
                onPressed: () => _setZoom(_zoom - .15),
                icon: const Icon(Icons.remove),
              ),
              IconButton(
                tooltip: 'Zoom in',
                color: ApexColors.text,
                onPressed: () => _setZoom(_zoom + .15),
                icon: const Icon(Icons.add),
              ),
              IconButton(
                tooltip: 'Reset car view',
                color: ApexColors.text,
                onPressed: () => setState(() {
                  _yaw = _defaultYaw;
                  _pitch = _defaultPitch;
                  _zoom = 1;
                }),
                icon: const Icon(Icons.restart_alt),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
