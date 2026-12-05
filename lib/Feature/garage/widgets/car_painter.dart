import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';
import 'car_mesh.dart';
import 'garage_parts.dart';

class CarPainter extends CustomPainter {
  CarPainter(this.yaw, this.pitch, this.zoom, this.component);

  static final _mesh = buildCarMesh();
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

    ({Offset position, double depth}) project(CarVertex point) {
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
        project(carVertex(line, -.02, -3)).position,
        project(carVertex(line, -.02, 3)).position,
        grid,
      );
    }
    for (var line = -3.0; line <= 3; line += .5) {
      canvas.drawLine(
        project(carVertex(-4, -.02, line)).position,
        project(carVertex(4, -.02, line)).position,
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
  bool shouldRepaint(covariant CarPainter oldDelegate) =>
      yaw != oldDelegate.yaw ||
      pitch != oldDelegate.pitch ||
      zoom != oldDelegate.zoom ||
      component != oldDelegate.component;
}
