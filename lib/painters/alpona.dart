import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/palette.dart';

/// Alpona-style medallion: concentric rings, layered petals, and dotted halo.
void drawMedallion(
  Canvas canvas,
  Offset c,
  double r,
  Paint stroke,
  Paint fill, {
  int petals = 12,
  bool drawOuterDots = true,
}) {
  canvas.drawCircle(c, r, stroke);
  canvas.drawCircle(c, r * 0.8, stroke);
  canvas.drawCircle(c, r * 0.12, fill);

  for (var i = 0; i < petals; i++) {
    final angle = i * (2 * math.pi / petals);
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(angle);
    final p = Path()
      ..moveTo(0, -r * 0.16)
      ..quadraticBezierTo(r * 0.21, -r * 0.48, 0, -r * 0.75)
      ..quadraticBezierTo(-r * 0.21, -r * 0.48, 0, -r * 0.16);
    canvas.drawPath(p, stroke);
    canvas.restore();

    if (drawOuterDots) {
      canvas.drawCircle(
        c + Offset.fromDirection(angle + math.pi / petals, r * 0.9),
        r * 0.024,
        fill,
      );
    }
  }
}

/// One half of the gate. The medallion is centred on the seam so the two
/// halves join into a single design when closed.
class DoorPainter extends CustomPainter {
  DoorPainter({required this.left});
  final bool left;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: left ? Alignment.centerLeft : Alignment.centerRight,
          end: left ? Alignment.centerRight : Alignment.centerLeft,
          colors: const [
            Color(0xFF4A0A0E),
            Color(0xFF7D1318),
            Color(0xFFA62220),
          ],
          stops: const [0.0, 0.55, 1.0],
        ).createShader(rect),
    );

    // Subtle vertical silk-panel sheen lines
    final panelLine = Paint()
      ..color = kGold.withAlpha(24)
      ..strokeWidth = 1;
    for (var x = 48.0; x < size.width - 20; x += 38) {
      canvas.drawLine(Offset(x, 26), Offset(x, size.height - 26), panelLine);
    }

    // Outer and inner gold frames
    final gold = Paint()
      ..color = kGold.withAlpha(220)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.deflate(14), const Radius.circular(6)),
      gold,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.deflate(22), const Radius.circular(4)),
      Paint()
        ..color = kGoldLight.withAlpha(150)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9,
    );

    // Metallic seam highlight along the center opening
    final seamX = left ? size.width - 1.5 : 1.5;
    canvas.drawLine(
      Offset(seamX, 0),
      Offset(seamX, size.height),
      Paint()
        ..color = kGoldLight.withAlpha(180)
        ..strokeWidth = 2.5,
    );

    // Central joining alpona medallion + top/bottom companion medallions
    final cream = Paint()
      ..color = kCream.withAlpha(215)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final creamFill = Paint()..color = kGoldLight.withAlpha(220);
    final c = Offset(left ? size.width : 0, size.height / 2);
    final r = math.min(size.width * 0.85, size.height * 0.27);

    // Soft radial aura behind the central medallion
    canvas.drawCircle(
      c,
      r * 1.15,
      Paint()
        ..shader = RadialGradient(
          colors: [kGold.withAlpha(45), Colors.transparent],
        ).createShader(Rect.fromCircle(center: c, radius: r * 1.15)),
    );

    drawMedallion(canvas, c, r, cream, creamFill, petals: 16);
    drawMedallion(canvas, c, r * 0.52, cream, creamFill,
        petals: 8, drawOuterDots: false);
    for (final dy in [-1.0, 1.0]) {
      drawMedallion(
        canvas,
        c + Offset(0, dy * r * 1.85),
        r * 0.42,
        cream,
        creamFill,
        petals: 10,
      );
    }

    // Studded border along the outer hinge edge
    final stud = Paint()..color = kGold;
    final studHalo = Paint()
      ..color = kGoldLight.withAlpha(90)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final x = left ? 36.0 : size.width - 36.0;
    for (var y = 56.0; y < size.height - 40; y += 44) {
      final pos = Offset(x, y);
      canvas.drawCircle(pos, 5.2, studHalo);
      canvas.drawCircle(pos, 2.8, stud);
    }
  }

  @override
  bool shouldRepaint(covariant DoorPainter old) => old.left != left;
}

/// Sacred layered lotus & alpona crest displayed at the top of the card.
class LotusPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width * 0.46;

    // Soft golden halo
    canvas.drawCircle(
      c,
      r * 1.08,
      Paint()
        ..shader = RadialGradient(
          colors: [kGoldLight.withAlpha(90), Colors.transparent],
        ).createShader(Rect.fromCircle(center: c, radius: r * 1.08)),
    );

    // Outer filigree ring
    final goldStroke = Paint()
      ..color = kGoldDark.withAlpha(180)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    drawMedallion(canvas, c, r, goldStroke, Paint()..color = kGold,
        petals: 12);

    // Crimson lotus petals layered inside
    final petalFill = Paint()..color = kRed.withAlpha(24);
    final petalStroke = Paint()
      ..color = kRed
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    for (var i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 4);
      final p = Path()
        ..moveTo(0, -r * 0.14)
        ..quadraticBezierTo(r * 0.24, -r * 0.44, 0, -r * 0.68)
        ..quadraticBezierTo(-r * 0.24, -r * 0.44, 0, -r * 0.14);
      canvas.drawPath(p, petalFill);
      canvas.drawPath(p, petalStroke);
      canvas.restore();
    }

    // Center gold jewel
    canvas.drawCircle(c, r * 0.15, Paint()..color = kGold);
    canvas.drawCircle(c, r * 0.08, Paint()..color = kRed);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Ornamental double border, corner alpona medallions, edge dots, and a faint
/// central watermark behind the invitation card content.
class CardBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final outerRect = (Offset.zero & size).deflate(9);
    final innerRect = (Offset.zero & size).deflate(14);

    // Subtle central alpona watermark behind the scroll content
    final watermarkStroke = Paint()
      ..color = kGold.withAlpha(26)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    final watermarkFill = Paint()..color = kGold.withAlpha(24);
    drawMedallion(
      canvas,
      Offset(size.width / 2, size.height * 0.44),
      math.min(size.width, size.height) * 0.34,
      watermarkStroke,
      watermarkFill,
      petals: 16,
    );

    // Outer & inner borders
    final outerPaint = Paint()
      ..color = kGold.withAlpha(175)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;
    final innerPaint = Paint()
      ..color = kGoldDark.withAlpha(110)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    canvas.drawRRect(
      RRect.fromRectAndRadius(outerRect, const Radius.circular(16)),
      outerPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(innerRect, const Radius.circular(12)),
      innerPaint,
    );

    // Delicate alpona dots along top and bottom borders
    final dotPaint = Paint()..color = kGold.withAlpha(135);
    for (var x = 44.0; x <= size.width - 44; x += 18) {
      canvas.drawCircle(Offset(x, 11.5), 1.4, dotPaint);
      canvas.drawCircle(Offset(x, size.height - 11.5), 1.4, dotPaint);
    }

    // Corner medallions
    final cornerStroke = Paint()
      ..color = kGold.withAlpha(165)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    final cornerFill = Paint()..color = kGold.withAlpha(175);
    for (final o in [
      const Offset(22, 22),
      Offset(size.width - 22, 22),
      Offset(22, size.height - 22),
      Offset(size.width - 22, size.height - 22),
    ]) {
      drawMedallion(canvas, o, 14, cornerStroke, cornerFill, petals: 8);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
