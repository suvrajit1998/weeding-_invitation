import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/palette.dart';
import '../utils/bn.dart';

/// Live countdown with a 3D flip transition on each ticking unit.
class Countdown extends StatefulWidget {
  const Countdown({
    super.key,
    required this.target,
    this.isEnglish = false,
  });

  final DateTime target;
  final bool isEnglish;

  @override
  State<Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<Countdown> {
  Timer? _timer;
  Duration _left = Duration.zero;

  @override
  void initState() {
    super.initState();
    _update();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _update());
  }

  void _update() {
    final d = widget.target.difference(DateTime.now().toUtc());
    if (mounted) setState(() => _left = d.isNegative ? Duration.zero : d);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _fmt(int n) {
    final s = n.toString().padLeft(2, '0');
    return widget.isEnglish ? s : bnDigits(s);
  }

  @override
  Widget build(BuildContext context) {
    final en = widget.isEnglish;
    return Row(
      children: [
        _Box(_fmt(_left.inDays), en ? 'Days' : 'দিন'),
        const SizedBox(width: 8),
        _Box(_fmt(_left.inHours % 24), en ? 'Hours' : 'ঘণ্টা'),
        const SizedBox(width: 8),
        _Box(_fmt(_left.inMinutes % 60), en ? 'Mins' : 'মিনিট'),
        const SizedBox(width: 8),
        _Box(_fmt(_left.inSeconds % 60), en ? 'Secs' : 'সেকেন্ড'),
      ],
    );
  }
}

class _Box extends StatelessWidget {
  const _Box(this.value, this.label);
  final String value, label;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: kGoldGradient,
            boxShadow: [
              BoxShadow(
                color: kMaroon.withAlpha(45),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.5),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [kRed, kSilkRed],
              ),
            ),
            child: Column(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 360),
                  transitionBuilder: (child, anim) {
                    final rotate = Tween(begin: math.pi * 0.45, end: 0.0)
                        .animate(CurvedAnimation(
                      parent: anim,
                      curve: Curves.easeOutBack,
                    ));
                    return AnimatedBuilder(
                      animation: rotate,
                      child: child,
                      builder: (_, c) => Transform(
                        alignment: Alignment.center,
                        transform: perspective()..rotateX(rotate.value),
                        child: Opacity(opacity: anim.value, child: c),
                      ),
                    );
                  },
                  child: Text(
                    value,
                    key: ValueKey(value),
                    style: t(23, color: kCream, weight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 2),
                Text(label, style: t(11, color: kGoldLight)),
              ],
            ),
          ),
        ),
      );
}
