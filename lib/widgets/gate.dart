import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../config/invite_config.dart';
import '../painters/alpona.dart';
import '../theme/palette.dart';

/// The 3D double-door gate (dwar). Tap or swipe to open.
/// Removes itself from the tree once fully open.
class Gate extends StatelessWidget {
  const Gate({super.key, required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        if (controller.value >= 1) return const SizedBox.shrink();
        final open = Curves.easeInOutCubic.transform(controller.value);
        final angle = open * math.pi * 0.52;
        final width = MediaQuery.of(context).size.width;

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: controller.forward,
          onHorizontalDragUpdate: (d) {
            controller.value =
                (controller.value + d.delta.dx.abs() / (width * 0.45))
                    .clamp(0.0, 1.0);
          },
          onHorizontalDragEnd: (_) => controller.value > 0.35
              ? controller.forward()
              : controller.reverse(),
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
              Center(
                child: IgnorePointer(
                  child: Opacity(
                    opacity: (1 - open * 2.5).clamp(0.0, 1.0),
                    child: const _Seal(),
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
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 8),
                        decoration: BoxDecoration(
                          color: kMaroon.withAlpha(210),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: kGold.withAlpha(180)),
                        ),
                        child: Text(
                          'খুলতে ট্যাপ করুন বা টেনে সরান',
                          textAlign: TextAlign.center,
                          style: t(14, color: kCream, spacing: 0.4),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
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
  const _Seal();

  @override
  Widget build(BuildContext context) => Container(
        width: 158,
        height: 158,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: kGoldGradient,
          boxShadow: [
            BoxShadow(color: kGold.withAlpha(120), blurRadius: 36),
            BoxShadow(color: Colors.black.withAlpha(120), blurRadius: 18),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              colors: [Color(0xFF6B1318), kMaroon],
            ),
            border: Border.all(color: kGoldLight.withAlpha(160), width: 1.2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('শুভ পরিণয়',
                  style: t(10.5, color: kGoldLight.withAlpha(220), spacing: 1)),
              const SizedBox(height: 2),
              Text(InviteConfig.title,
                  style: t(23, color: kGoldLight, weight: FontWeight.w700)),
              const SizedBox(height: 4),
              Container(
                width: 46,
                height: 1,
                color: kGold.withAlpha(160),
              ),
              const SizedBox(height: 5),
              Text('${InviteConfig.brideBn} ♥ ${InviteConfig.groomBn}',
                  style: t(13.5, color: kCream, weight: FontWeight.w600)),
            ],
          ),
        ),
      );
}
