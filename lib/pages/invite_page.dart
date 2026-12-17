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

  // Personal links: https://your-site/?guest=Rahul&lang=en
  final String? _guest = Uri.base.queryParameters['guest'];
  late bool _isEnglish =
      Uri.base.queryParameters['lang']?.toLowerCase() == 'en';

  void _setLang(bool english) {
    if (_isEnglish != english) {
      setState(() => _isEnglish = english);
    }
  }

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
            radius: 1.25,
            colors: [Color(0xFF74161B), Color(0xFF4F0D12), kMaroon],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: PetalField()),
            // The card rises and settles in 3D behind the opening gate.
            AnimatedBuilder(
              animation: _door,
              builder: (context, _) {
                final p = Curves.easeOutCubic.transform(_door.value);
                final tiltIn = (1 - p) * 0.14;
                final s = 0.88 + 0.12 * p;
                return Transform(
                  alignment: Alignment.center,
                  transform: perspective()
                    ..rotateX(tiltIn)
                    ..scaleByDouble(s, s, 1.0, 1.0),
                  child: Opacity(
                    opacity: 0.25 + 0.75 * p,
                    child: InvitationCard(
                      guest: _guest,
                      isEnglish: _isEnglish,
                      onToggleLang: _setLang,
                      revealed: _door.value > 0.25,
                    ),
                  ),
                );
              },
            ),
            Gate(
              controller: _door,
              isEnglish: _isEnglish,
              onToggleLang: _setLang,
            ),
          ],
        ),
      ),
    );
  }
}
