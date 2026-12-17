import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../config/invite_config.dart';
import '../painters/alpona.dart';
import '../theme/palette.dart';
import 'lang_toggle.dart';

/// The 3D double-door gate (dwar). Tap or swipe to open.
/// Removes itself from the tree once fully open.
class Gate extends StatefulWidget {
  const Gate({
    super.key,
    required this.controller,
    required this.isEnglish,
    required this.onToggleLang,
  });

  final AnimationController controller;
  final bool isEnglish;
  final ValueChanged<bool> onToggleLang;

  @override
  State<Gate> createState() => _GateState();
}

class _GateState extends State<Gate> with SingleTickerProviderStateMixin {
  late final AnimationController _ambient = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  @override
  void dispose() {
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([widget.controller, _ambient]),
      builder: (context, _) {
        if (widget.controller.value >= 1) return const SizedBox.shrink();
        final open = Curves.easeInOutCubic.transform(widget.controller.value);
        final angle = open * math.pi * 0.54;
        final width = MediaQuery.of(context).size.width;
        final pulse = 0.5 + 0.5 * math.sin(_ambient.value * 2 * math.pi);
        // Warm light bloom peaking midway as the doors part
        final seamGlow = math.sin(open * math.pi).clamp(0.0, 1.0);

        return Stack(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: widget.controller.forward,
              onHorizontalDragUpdate: (d) {
                widget.controller.value =
                    (widget.controller.value + d.delta.dx.abs() / (width * 0.45))
                        .clamp(0.0, 1.0);
              },
              onHorizontalDragEnd: (_) => widget.controller.value > 0.35
                  ? widget.controller.forward()
                  : widget.controller.reverse(),
              child: Stack(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Transform(
                          alignment: Alignment.centerLeft,
                          transform: perspective()..rotateY(-angle),
                          child: const _Door(left: true),
                        ),
                      ),
                      Expanded(
                        child: Transform(
                          alignment: Alignment.centerRight,
                          transform: perspective()..rotateY(angle),
                          child: const _Door(left: false),
                        ),
                      ),
                    ],
                  ),
                  if (seamGlow > 0.01)
                    IgnorePointer(
                      child: Center(
                        child: Container(
                          width: 140 * seamGlow + 20,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                kGoldLight.withAlpha((110 * seamGlow).round()),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Center(
                    child: IgnorePointer(
                      child: Opacity(
                        opacity: (1 - open * 2.5).clamp(0.0, 1.0),
                        child: Transform.scale(
                          scale: 1.0 + 0.03 * pulse + 0.14 * open,
                          child: _Seal(
                            isEnglish: widget.isEnglish,
                            pulse: pulse,
                            spin: _ambient.value * 2 * math.pi,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 36,
                    child: IgnorePointer(
                      child: Opacity(
                        opacity: (1 - open * 3).clamp(0.0, 1.0),
                        child: Transform.translate(
                          offset: Offset(0, -3 * pulse),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 8),
                              decoration: BoxDecoration(
                                color: kMaroon.withAlpha(215),
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: kGold.withAlpha(150 + (70 * pulse).round()),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: kGold.withAlpha((45 * pulse).round()),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                              child: Text(
                                widget.isEnglish
                                    ? 'Tap or swipe to open'
                                    : 'খুলতে ট্যাপ করুন বা টেনে সরান',
                                textAlign: TextAlign.center,
                                style: t(14, color: kCream, spacing: 0.4),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: SafeArea(
                child: IgnorePointer(
                  ignoring: open > 0.05,
                  child: Opacity(
                    opacity: (1 - open * 3).clamp(0.0, 1.0),
                    child: LangToggle(
                      isEnglish: widget.isEnglish,
                      onChanged: widget.onToggleLang,
                      darkSurface: true,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Door extends StatelessWidget {
  const _Door({required this.left});
  final bool left;

  @override
  Widget build(BuildContext context) => ClipRect(
        child: CustomPaint(
          painter: DoorPainter(left: left),
          child: const SizedBox.expand(),
        ),
      );
}

class _Seal extends StatelessWidget {
  const _Seal({
    required this.isEnglish,
    required this.pulse,
    required this.spin,
  });

  final bool isEnglish;
  final double pulse;
  final double spin;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 190,
        height: 190,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Transform.rotate(
              angle: spin,
              child: CustomPaint(
                size: const Size(190, 190),
                painter: _HaloRingPainter(pulse: pulse),
              ),
            ),
            Container(
              width: 162,
              height: 162,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: kGoldGradient,
                boxShadow: [
                  BoxShadow(
                    color: kGold.withAlpha(95 + (55 * pulse).round()),
                    blurRadius: 34 + 12 * pulse,
                  ),
                  BoxShadow(color: Colors.black.withAlpha(130), blurRadius: 18),
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    colors: [Color(0xFF75151B), kMaroon],
                  ),
                  border:
                      Border.all(color: kGoldLight.withAlpha(170), width: 1.2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isEnglish ? 'WEDDING INVITE' : 'শুভ পরিণয়',
                      style: t(isEnglish ? 9.5 : 10.5,
                          color: kGoldLight.withAlpha(220), spacing: 1),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isEnglish ? 'Subho Bibaho' : InviteConfig.title,
                      style: t(isEnglish ? 19 : 23,
                          color: kGoldLight, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 46,
                      height: 1,
                      color: kGold.withAlpha(160),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      isEnglish
                          ? '${InviteConfig.groomEn} ♥ ${InviteConfig.brideEn}'
                          : '${InviteConfig.groomBn} ♥ ${InviteConfig.brideBn}',
                      style: t(13.5, color: kCream, weight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}

class _HaloRingPainter extends CustomPainter {
  _HaloRingPainter({required this.pulse});
  final double pulse;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width * 0.48;
    final dotPaint = Paint()..color = kGoldLight.withAlpha(150 + (70 * pulse).round());
    final arcPaint = Paint()
      ..color = kGold.withAlpha(110)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(c, r * 0.94, arcPaint);
    for (var i = 0; i < 16; i++) {
      final a = i * math.pi / 8;
      canvas.drawCircle(c + Offset.fromDirection(a, r), i.isEven ? 2.4 : 1.3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _HaloRingPainter old) => old.pulse != pulse;
}
