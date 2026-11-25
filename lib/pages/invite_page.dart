import 'package:flutter/material.dart';

import '../theme/palette.dart';
import '../widgets/gate.dart';
import '../widgets/invitation_card.dart';
import '../widgets/petal_field.dart';

class InvitePage extends StatefulWidget {
  const InvitePage({super.key});

  @override
  State<InvitePage> createState() => _InvitePageState();
}

class _InvitePageState extends State<InvitePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _door = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1700),
  );

  // Personal links: https://your-site/?guest=Rahul
  final String? _guest = Uri.base.queryParameters['guest'];

  @override
  void dispose() {
    _door.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.2),
            radius: 1.2,
            colors: [Color(0xFF6B1519), kMaroon],
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: PetalField()),
            // The card waits behind the gate and grows into view as it opens.
            AnimatedBuilder(
              animation: _door,
              builder: (context, child) {
                final p = Curves.easeInOutCubic.transform(_door.value);
                return Transform.scale(
                  scale: 0.9 + 0.1 * p,
                  child: Opacity(opacity: 0.25 + 0.75 * p, child: child),
                );
              },
              child: InvitationCard(guest: _guest),
            ),
            Gate(controller: _door),
          ],
        ),
      ),
    );
  }
}
