import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'garage_parts.dart';

typedef CarVertex = ({double x, double y, double z});
typedef CarFace = ({
  List<CarVertex> vertices,
  Color color,
  GarageComponent? part,
});

CarVertex carVertex(double x, double y, double z) => (x: x, y: y, z: z);

List<CarFace> buildCarMesh(
  Color livery, {
  required double frontSpan,
  required double rearRise,
}) {
  const carbon = Color(0xFF414B55);
  const tire = Color(0xFF25282F);
  const rim = Color(0xFF8E98A1);
  final faces = <CarFace>[];

  void face(List<CarVertex> vertices, Color color, [GarageComponent? part]) {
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
            carVertex(section.x, section.low, -section.width),
            carVertex(section.x, section.high, -section.width),
            carVertex(section.x, section.high, section.width),
            carVertex(section.x, section.low, section.width),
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
  ], livery);
  hull([
    (x: -.49, width: .28, low: .64, high: .71),
    (x: .31, width: .28, low: .60, high: .69),
  ], const Color(0xFF0B0D10));

  // Offset strips form the cockpit halo without filling the opening.
  for (final side in [-1, 1]) {
    const halo = Color(0xFF6F7A86);
    face([
      carVertex(-.63, .72, side * .08),
      carVertex(-.28, .99, side * .32),
      carVertex(.32, .95, side * .33),
      carVertex(.56, .70, side * .26),
      carVertex(.47, .70, side * .23),
      carVertex(.27, .88, side * .28),
      carVertex(-.27, .92, side * .26),
      carVertex(-.55, .72, side * .06),
    ], halo);
  }
  hull(
    [
      (x: -2.51, width: frontSpan, low: .14, high: .22),
      (x: -2.06, width: frontSpan - .02, low: .17, high: .30),
    ],
    livery,
    GarageComponent.frontWing,
  );
  hull([
    (x: 1.70, width: .20, low: .35, high: 1.00 + rearRise),
    (x: 1.96, width: .20, low: .35, high: 1.00 + rearRise),
  ], carbon);
  hull(
    [
      (x: 1.69, width: .93, low: .97 + rearRise, high: 1.05 + rearRise),
      (x: 2.14, width: .93, low: 1.04 + rearRise, high: 1.17 + rearRise),
    ],
    livery,
    GarageComponent.rearWing,
  );

  for (final axle in [-1.49, 1.42]) {
    for (final side in [-1, 1]) {
      final outer = side * 1.15;
      final inner = side * .72;
      const segments = 24;
      const radius = .40;
      CarVertex wheelPoint(int step, double z, double size) {
        final angle = step * 2 * math.pi / segments;
        return carVertex(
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
