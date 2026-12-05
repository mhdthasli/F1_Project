import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../apputtil/apex_theme.dart';
import 'garage_parts.dart';

class CarModelView extends StatefulWidget {
  const CarModelView({super.key, required this.component});

  final GarageComponent component;

  @override
  State<CarModelView> createState() => _CarModelViewState();
}

class _CarModelViewState extends State<CarModelView> {
  static const _defaultYaw = -.62;
  static const _defaultPitch = .42;

  double _yaw = _defaultYaw;
  double _pitch = _defaultPitch;
  double _zoom = 1;
  double _gestureZoom = 1;

  void _setZoom(double value) => setState(() => _zoom = value.clamp(.8, 1.65));

  @override
  Widget build(BuildContext context) => Stack(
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
          label: '3D APEX race car. Drag to rotate or pinch to zoom.',
          child: CustomPaint(
            key: const ValueKey('garage-car-model'),
            painter: _CarPainter(_yaw, _pitch, _zoom, widget.component),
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

typedef _Point3 = ({double x, double y, double z});
typedef _Face = ({List<_Point3> vertices, Color color, GarageComponent? part});

_Point3 _point(double x, double y, double z) => (x: x, y: y, z: z);

List<_Face> _buildCar() {
  const carbon = Color(0xFF414B55);
  const red = Color(0xFFB5151C);
  const tire = Color(0xFF25282F);
  const rim = Color(0xFF8E98A1);
  final faces = <_Face>[];

  void face(List<_Point3> vertices, Color color, [GarageComponent? part]) {
    faces.add((vertices: vertices, color: color, part: part));
  }

  // Each section is a rectangular cross-section along the car's length.
  void hull(
    List<({double x, double width, double low, double high})> sections,
    Color color, [
    GarageComponent? part,
  ]) {
    final rings = sections
        .map(
          (section) => [
            _point(section.x, section.low, -section.width),
            _point(section.x, section.high, -section.width),
            _point(section.x, section.high, section.width),
            _point(section.x, section.low, section.width),
          ],
        )
        .toList();
    face(rings.first, color, part);
    for (var index = 1; index < rings.length; index++) {
      final start = rings[index - 1];
      final end = rings[index];
      for (var side = 0; side < 4; side++) {
        final next = (side + 1) % 4;
        face([start[side], end[side], end[next], start[next]], color, part);
      }
    }
    face(rings.last.reversed.toList(), color, part);
  }

  hull([
    (x: -2.25, width: .19, low: .22, high: .34),
    (x: -1.45, width: .29, low: .27, high: .53),
    (x: -.38, width: .47, low: .23, high: .74),
    (x: .29, width: .48, low: .18, high: .61),
    (x: .74, width: .44, low: .2, high: .95),
    (x: 1.94, width: .28, low: .24, high: .48),
  ], carbon);
  hull([
    (x: -.99, width: .46, low: .12, high: .31),
    (x: -.45, width: .87, low: .11, high: .46),
    (x: .61, width: .78, low: .11, high: .45),
    (x: 1.67, width: .51, low: .14, high: .29),
  ], red);
  hull([
    (x: -.49, width: .28, low: .64, high: .71),
    (x: .31, width: .28, low: .60, high: .69),
  ], const Color(0xFF0B0D10));
  hull(
    [
      (x: -2.51, width: 1.08, low: .14, high: .22),
      (x: -2.06, width: 1.06, low: .17, high: .30),
    ],
    red,
    GarageComponent.frontWing,
  );
  hull([
    (x: 1.70, width: .20, low: .35, high: 1.00),
    (x: 1.96, width: .20, low: .35, high: 1.00),
  ], carbon);
  hull(
    [
      (x: 1.69, width: .93, low: .97, high: 1.05),
      (x: 2.14, width: .93, low: 1.04, high: 1.17),
    ],
    red,
    GarageComponent.rearWing,
  );

  for (final axle in [-1.49, 1.42]) {
    for (final side in [-1, 1]) {
      final outer = side * 1.15;
      final inner = side * .72;
      const segments = 24;
      const radius = .40;
      _Point3 wheelPoint(int step, double z, double size) {
        final angle = step * 2 * math.pi / segments;
        return _point(
          axle + math.cos(angle) * size,
          radius + math.sin(angle) * size,
          z,
        );
      }

      for (var step = 0; step < segments; step++) {
        final next = step + 1;
        face([
          wheelPoint(step, inner, radius),
          wheelPoint(next, inner, radius),
          wheelPoint(next, outer, radius),
          wheelPoint(step, outer, radius),
        ], step.isEven ? tire : const Color(0xFF2B3038));
      }
      face([
        for (var i = 0; i < segments; i++) wheelPoint(i, inner, radius),
      ], tire);
      face([
        for (var i = 0; i < segments; i++) wheelPoint(i, outer, radius),
      ], tire);
      face([
        for (var i = 0; i < segments; i++)
          wheelPoint(i, outer + side * .006, .20),
      ], rim);
      face([
        for (var i = 0; i < segments; i++)
          wheelPoint(i, outer + side * .012, .115),
      ], carbon);
    }
  }
  return faces;
}

class _CarPainter extends CustomPainter {
  _CarPainter(this.yaw, this.pitch, this.zoom, this.component);

  static final _mesh = _buildCar();
  final double yaw;
  final double pitch;
  final double zoom;
  final GarageComponent component;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(ApexColors.background, BlendMode.src);
    final center = Offset(size.width / 2, size.height * .46);
    final scale = math.min(size.width / 5.55, size.height / 3.05) * zoom;
    final sinYaw = math.sin(yaw);
    final cosYaw = math.cos(yaw);
    final sinPitch = math.sin(pitch);
    final cosPitch = math.cos(pitch);

    ({Offset position, double depth}) project(_Point3 point) {
      final x = point.x * cosYaw - point.z * sinYaw;
      final z = point.x * sinYaw + point.z * cosYaw;
      final y = (point.y - .37) * cosPitch - z * sinPitch;
      final depth = z * cosPitch + (point.y - .37) * sinPitch;
      final perspective = 10 / (10 - depth);
      return (
        position: center + Offset(x, -y) * (scale * perspective),
        depth: depth,
      );
    }

    final grid = Paint()
      ..color = const Color(0xFF273542)
      ..strokeWidth = .7;
    for (var line = -4.0; line <= 4; line += .5) {
      canvas.drawLine(
        project(_point(line, -.02, -3)).position,
        project(_point(line, -.02, 3)).position,
        grid,
      );
    }
    for (var line = -3.0; line <= 3; line += .5) {
      canvas.drawLine(
        project(_point(-4, -.02, line)).position,
        project(_point(4, -.02, line)).position,
        grid,
      );
    }

    final visible = _mesh.map((face) {
      final vertices = face.vertices.map(project).toList();
      final depth =
          vertices.fold(0.0, (sum, vertex) => sum + vertex.depth) /
          vertices.length;
      return (face: face, vertices: vertices, depth: depth);
    }).toList()..sort((a, b) => a.depth.compareTo(b.depth));

    final fill = Paint();
    final edge = Paint()
      ..color = const Color(0xFF13181D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = .65;
    for (final item in visible) {
      final points = item.vertices.map((vertex) => vertex.position).toList();
      final path = Path()..addPolygon(points, true);
      final color = item.face.part == component
          ? ApexColors.accent
          : item.face.color;
      final horizontal = item.face.vertices.every(
        (vertex) => vertex.y == item.face.vertices.first.y,
      );
      fill.color = horizontal ? Color.lerp(color, Colors.white, .13)! : color;
      canvas.drawPath(path, fill);
      canvas.drawPath(path, edge);
    }
  }

  @override
  bool shouldRepaint(covariant _CarPainter oldDelegate) =>
      yaw != oldDelegate.yaw ||
      pitch != oldDelegate.pitch ||
      zoom != oldDelegate.zoom ||
      component != oldDelegate.component;
}
