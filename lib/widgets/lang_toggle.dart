import 'package:flutter/material.dart';

import '../theme/palette.dart';

/// Compact Bengali / English segmented pill switch.
class LangToggle extends StatelessWidget {
  const LangToggle({
    super.key,
    required this.isEnglish,
    required this.onChanged,
    this.darkSurface = false,
  });

  final bool isEnglish;
  final ValueChanged<bool> onChanged;
  final bool darkSurface;

  @override
  Widget build(BuildContext context) {
    final bg = darkSurface ? kMaroon.withAlpha(215) : kIvory.withAlpha(235);
    final unselectedColor = darkSurface ? kCream.withAlpha(220) : kMaroon;

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: kGold.withAlpha(190), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(darkSurface ? 80 : 28),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _option('বাংলা', selected: !isEnglish, unselectedColor: unselectedColor,
              onTap: () => onChanged(false)),
          _option('EN', selected: isEnglish, unselectedColor: unselectedColor,
              onTap: () => onChanged(true)),
        ],
      ),
    );
  }

  Widget _option(
    String label, {
    required bool selected,
    required Color unselectedColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: selected
              ? const LinearGradient(colors: [kRed, kSilkRed])
              : null,
        ),
        child: Text(
          label,
          style: t(
            12,
            color: selected ? kCream : unselectedColor,
            weight: FontWeight.w700,
            spacing: 0.4,
          ),
        ),
      ),
    );
  }
}
