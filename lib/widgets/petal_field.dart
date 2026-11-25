import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/palette.dart';

/// Falling marigold petals and soft golden sparkles that loop seamlessly.
class PetalField extends StatefulWidget {
  const PetalField({super.key});

  @override
  State<PetalField> createState() => _PetalFieldState();
}

class _PetalFieldState extends State<PetalField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 26))
        ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, __) => CustomPaint(
            painter: _PetalPainter(_c.value),
            size: Size.infinite,
          ),
        ),
      );
}

class _PetalPainter extends CustomPainter {
  _PetalPainter(this.t);
  final double t;

  static final List<List<double>> _petals = List.generate(34, (i) {
    final r = math.Random(i * 17 + 3);
    return [
      r.nextDouble(), // x fraction
      r.nextDouble(), // y phase
      r.nextDouble(), // size/color seed
      r.nextDouble() * 6.28, // sway/rotation phase
    ];
  });

  static final List<List<double>> _sparkles = List.generate(18, (i) {
    final r = math.Random(i * 29 + 7);
    return [
      r.nextDouble(),
      r.nextDouble(),
      r.nextDouble(),
    ];
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in _sparkles) {
      final pulse = 0.35 + 0.65 * (0.5 + 0.5 * math.sin(t * 2 * math.pi * 3 + s[2] * 6.28));
      final pos = Offset(s[0] * size.width, s[1] * size.height);
      canvas.drawCircle(
        pos,
        1.5 + s[2] * 1.4,
        Paint()..color = kGoldLight.withAlpha((85 * pulse).round()),
      );
    }

    for (final p in _petals) {
      final k = 1 + (p[2] * 2).floor();
      final y = ((p[1] + t * k) % 1.0) * (size.height + 50) - 25;
      final x = p[0] * size.width + math.sin(t * 2 * math.pi * k + p[3]) * 26;
      final s = 5.5 + p[2] * 6.5;
      final flutter = 0.55 + 0.45 * math.cos(t * 2 * math.pi * k * 2 + p[3]);

      final Color color;
      if (p[2] > 0.72) {
        color = kSindoor.withAlpha(115);
      } else if (p[2] > 0.35) {
        color = kMarigold.withAlpha(135);
      } else {
        color = kGoldLight.withAlpha(130);
      }

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(t * 2 * math.pi * k + p[3]);
      canvas.scale(1.0, flutter);

      final path = Path()
        ..moveTo(0, -s * 0.55)
        ..quadraticBezierTo(s * 0.95, -s * 0.35, s * 0.85, s * 0.25)
        ..quadraticBezierTo(0, s * 0.7, -s * 0.85, s * 0.25)
        ..quadraticBezierTo(-s * 0.95, -s * 0.35, 0, -s * 0.55);
      canvas.drawPath(path, Paint()..color = color);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _PetalPainter old) => old.t != t;
}
