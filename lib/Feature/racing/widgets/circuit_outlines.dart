import 'package:flutter/material.dart';

enum CircuitOutline { monza, silverstone, suzuka }

(Path, Offset) circuitOutlinePath(CircuitOutline outline) => switch (outline) {
  CircuitOutline.monza => (
    Path()
      ..moveTo(202, 143)
      ..lineTo(102, 143)
      ..quadraticBezierTo(83, 144, 78, 130)
      ..lineTo(75, 115)
      ..quadraticBezierTo(73, 108, 63, 104)
      ..lineTo(44, 88)
      ..quadraticBezierTo(30, 75, 38, 60)
      ..lineTo(52, 44)
      ..quadraticBezierTo(58, 37, 69, 40)
      ..lineTo(101, 60)
      ..lineTo(110, 56)
      ..lineTo(123, 68)
      ..lineTo(133, 68)
      ..quadraticBezierTo(147, 63, 160, 75)
      ..lineTo(171, 88)
      ..lineTo(186, 88)
      ..lineTo(195, 100)
      ..lineTo(247, 106)
      ..quadraticBezierTo(270, 107, 267, 122)
      ..quadraticBezierTo(263, 143, 231, 143)
      ..close(),
    const Offset(202, 143),
  ),
  CircuitOutline.silverstone => (
    Path()
      ..moveTo(78, 131)
      ..lineTo(40, 108)
      ..quadraticBezierTo(29, 98, 41, 86)
      ..lineTo(58, 72)
      ..lineTo(53, 55)
      ..quadraticBezierTo(49, 45, 58, 39)
      ..lineTo(89, 35)
      ..lineTo(111, 55)
      ..lineTo(145, 56)
      ..lineTo(157, 46)
      ..lineTo(168, 59)
      ..lineTo(184, 51)
      ..lineTo(199, 61)
      ..lineTo(222, 61)
      ..lineTo(259, 81)
      ..quadraticBezierTo(270, 88, 256, 101)
      ..lineTo(234, 114)
      ..lineTo(208, 109)
      ..lineTo(193, 122)
      ..lineTo(163, 132)
      ..lineTo(150, 146)
      ..lineTo(112, 148)
      ..quadraticBezierTo(93, 151, 78, 131)
      ..close(),
    const Offset(78, 131),
  ),
  CircuitOutline.suzuka => (
    Path()
      ..moveTo(91, 147)
      ..lineTo(51, 142)
      ..quadraticBezierTo(31, 138, 35, 123)
      ..quadraticBezierTo(40, 110, 58, 113)
      ..lineTo(91, 119)
      ..quadraticBezierTo(112, 123, 124, 111)
      ..lineTo(150, 91)
      ..lineTo(184, 67)
      ..quadraticBezierTo(201, 53, 222, 52)
      ..lineTo(252, 50)
      ..quadraticBezierTo(273, 48, 264, 62)
      ..lineTo(243, 78)
      ..quadraticBezierTo(224, 89, 204, 89)
      ..lineTo(189, 86)
      ..lineTo(174, 94)
      ..lineTo(151, 96)
      ..lineTo(129, 85)
      ..quadraticBezierTo(114, 75, 104, 88)
      ..quadraticBezierTo(95, 102, 109, 107)
      ..lineTo(125, 117)
      ..quadraticBezierTo(141, 127, 130, 138)
      ..quadraticBezierTo(116, 150, 91, 147)
      ..close(),
    const Offset(91, 147),
  ),
};
