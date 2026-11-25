import 'package:flutter/material.dart';

import '../config/invite_config.dart';
import '../theme/palette.dart';

class EventTile extends StatelessWidget {
  const EventTile(this.event, {super.key, this.icon = Icons.spa_outlined});
  final InviteEvent event;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            kIvory.withAlpha(235),
            const Color(0xFFFFEFC9).withAlpha(210),
          ],
        ),
        border: Border.all(color: kGold.withAlpha(185), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: kGoldDark.withAlpha(24),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 5,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.horizontal(left: Radius.circular(14)),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kGold, kRed, kGold],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: kRed.withAlpha(18),
                        border: Border.all(color: kGold.withAlpha(170)),
                      ),
                      child: Icon(icon, size: 18, color: kRed),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(event.bn,
                              style:
                                  t(18, color: kRed, weight: FontWeight.w700)),
                          Text(event.en,
                              style: t(11.5,
                                  color: kMaroon.withAlpha(185), spacing: 1.3)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: kRed.withAlpha(12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: kGold.withAlpha(110)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(event.date,
                              style: t(12.5,
                                  color: kMaroon, weight: FontWeight.w700)),
                          Text(event.time,
                              style: t(12, color: kRed, weight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
