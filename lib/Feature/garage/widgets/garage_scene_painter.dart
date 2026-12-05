import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../apputtil/apex_theme.dart';
import 'car_mesh.dart';
import 'garage_parts.dart';

class GarageScenePainter extends CustomPainter {
  GarageScenePainter({
    required this.yaw,
    required this.pitch,
    required this.zoom,
    required this.mesh,
    required this.highlight,
    required this.component,
  });

  final List<CarFace> mesh;
  final Color highlight;
  final double yaw;
  final double pitch;
  final double zoom;
  final GarageComponent component;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(ApexColors.background, BlendMode.src);
    final center = Offset(size.width / 2, size.height * .46);
    final scale = math.min(size.width / 5.55, size.height / 3.05) * zoom;
    const focusHeight = .37;
    final sinYaw = math.sin(yaw);
    final cosYaw = math.cos(yaw);
    final sinPitch = math.sin(pitch);
    final cosPitch = math.cos(pitch);

    ({Offset position, double depth}) project(CarVertex point) {
      final x = point.x * cosYaw - point.z * sinYaw;
      final z = point.x * sinYaw + point.z * cosYaw;
      final y = (point.y - focusHeight) * cosPitch - z * sinPitch;
      final depth = z * cosPitch + (point.y - focusHeight) * sinPitch;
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

    final visible = mesh.map((face) {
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
      final color = item.face.part == component ? highlight : item.face.color;
      final horizontal = item.face.vertices.every(
        (vertex) => vertex.y == item.face.vertices.first.y,
      );
      fill.color = horizontal ? Color.lerp(color, Colors.white, .13)! : color;
      canvas.drawPath(path, fill);
      canvas.drawPath(path, edge);
    }
  }

  @override
  bool shouldRepaint(covariant GarageScenePainter oldDelegate) =>
      yaw != oldDelegate.yaw ||
      pitch != oldDelegate.pitch ||
      zoom != oldDelegate.zoom ||
      component != oldDelegate.component ||
      mesh != oldDelegate.mesh ||
      highlight != oldDelegate.highlight;
}
