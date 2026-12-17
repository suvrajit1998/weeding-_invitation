import 'package:flutter/material.dart';

import '../config/invite_config.dart';
import '../theme/palette.dart';

class EventTile extends StatefulWidget {
  const EventTile(
    this.event, {
    super.key,
    this.icon = Icons.spa_outlined,
    this.isEnglish = false,
  });

  final InviteEvent event;
  final IconData icon;
  final bool isEnglish;

  @override
  State<EventTile> createState() => _EventTileState();
}

class _EventTileState extends State<EventTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final en = widget.isEnglish;
    final title = en ? event.en : event.bn;
    final subtitle = en ? event.bn : event.en;
    final date = en ? event.dateEn : event.date;
    final time = en ? event.timeEn : event.time;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        transform: Matrix4.translationValues(0, _hovered ? -2.0 : 0.0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              kIvory.withAlpha(240),
              (_hovered ? const Color(0xFFFFE5A6) : const Color(0xFFFFEFC9))
                  .withAlpha(215),
            ],
          ),
          border: Border.all(
            color: _hovered ? kGold : kGold.withAlpha(185),
            width: _hovered ? 1.5 : 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: kGoldDark.withAlpha(_hovered ? 52 : 24),
              blurRadius: _hovered ? 16 : 10,
              offset: Offset(0, _hovered ? 6 : 3),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 5,
                decoration: const BoxDecoration(
                  borderRadius:
                      BorderRadius.horizontal(left: Radius.circular(14)),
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
                        child: Icon(widget.icon, size: 18, color: kRed),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(title,
                                style: t(en ? 16 : 18,
                                    color: kRed, weight: FontWeight.w700)),
                            Text(subtitle,
                                style: t(11.5,
                                    color: kMaroon.withAlpha(180),
                                    spacing: en ? 0.3 : 1.3)),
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
                            Text(date,
                                style: t(12.5,
                                    color: kMaroon, weight: FontWeight.w700)),
                            Text(time,
                                style: t(12,
                                    color: kRed, weight: FontWeight.w600)),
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
      ),
    );
  }
}
