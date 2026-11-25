import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/palette.dart';
import '../utils/bn.dart';

/// Live countdown with its own timer, so only this widget rebuilds each second.
class Countdown extends StatefulWidget {
  const Countdown({super.key, required this.target});
  final DateTime target;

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

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Box(bn2(_left.inDays), 'দিন'),
        const SizedBox(width: 8),
        _Box(bn2(_left.inHours % 24), 'ঘণ্টা'),
        const SizedBox(width: 8),
        _Box(bn2(_left.inMinutes % 60), 'মিনিট'),
        const SizedBox(width: 8),
        _Box(bn2(_left.inSeconds % 60), 'সেকেন্ড'),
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
                Text(value,
                    style: t(23, color: kCream, weight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(label, style: t(11, color: kGoldLight)),
              ],
            ),
          ),
        ),
      );
}
