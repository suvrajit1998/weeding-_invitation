import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/palette.dart';

/// Multi-depth falling marigold/rose petals and drifting golden bokeh lights.
class PetalField extends StatefulWidget {
  const PetalField({super.key});

  @override
  State<PetalField> createState() => _PetalFieldState();
}

class _PetalFieldState extends State<PetalField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 28))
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

  static final List<List<double>> _petals = List.generate(38, (i) {
    final r = math.Random(i * 19 + 5);
    return [
      r.nextDouble(), // x fraction
      r.nextDouble(), // y phase
      r.nextDouble(), // depth/size/color seed (0 = far, 1 = near)
      r.nextDouble() * 6.28, // sway/rotation phase
    ];
  });

  static final List<List<double>> _bokeh = List.generate(16, (i) {
    final r = math.Random(i * 31 + 11);
    return [
      r.nextDouble(),
      r.nextDouble(),
      r.nextDouble(),
      r.nextDouble() * 6.28,
    ];
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Soft upward-drifting golden bokeh orbs (background depth)
    for (final b in _bokeh) {
      final speed = 1 + (b[2] * 1.5).floor();
      final y = (1.0 - ((b[1] + t * speed * 0.5) % 1.0)) * (size.height + 60) - 30;
      final x = b[0] * size.width + math.sin(t * 2 * math.pi + b[3]) * 18;
      final radius = 8.0 + b[2] * 22.0;
      final pulse = 0.45 + 0.55 * (0.5 + 0.5 * math.sin(t * 4 * math.pi + b[3]));
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              kGoldLight.withAlpha((48 * pulse).round()),
              kMarigold.withAlpha((18 * pulse).round()),
              Colors.transparent,
            ],
          ).createShader(Rect.fromCircle(center: Offset(x, y), radius: radius)),
      );
    }

    // 3D tumbling petals across far and near planes
    for (final p in _petals) {
      final depth = p[2];
      final k = 1 + (depth * 2).floor();
      final y = ((p[1] + t * k) % 1.0) * (size.height + 60) - 30;
      final sway = 14 + depth * 22;
      final x = p[0] * size.width + math.sin(t * 2 * math.pi * k + p[3]) * sway;
      final s = 4.5 + depth * 7.5;

      // Simulate 3D pitch + yaw tumble
      final pitch = math.cos(t * 2 * math.pi * k * 2 + p[3]);
      final yaw = math.sin(t * 2 * math.pi * k * 1.5 + p[3]);
      final scaleY = (0.35 + 0.65 * pitch.abs()).clamp(0.35, 1.0);
      final scaleX = (0.6 + 0.4 * yaw.abs()).clamp(0.6, 1.0);
      final alpha = (75 + depth * 85).round();

      final Color color;
      if (depth > 0.72) {
        color = kSindoor.withAlpha(alpha);
      } else if (depth > 0.35) {
        color = kMarigold.withAlpha(alpha);
      } else {
        color = kGoldLight.withAlpha(alpha);
      }

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(t * 2 * math.pi * k + p[3]);
      canvas.scale(scaleX, scaleY);

      final path = Path()
        ..moveTo(0, -s * 0.55)
        ..quadraticBezierTo(s * 0.95, -s * 0.35, s * 0.85, s * 0.25)
        ..quadraticBezierTo(0, s * 0.75, -s * 0.85, s * 0.25)
        ..quadraticBezierTo(-s * 0.95, -s * 0.35, 0, -s * 0.55);
      canvas.drawPath(path, Paint()..color = color);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _PetalPainter old) => old.t != t;
}
