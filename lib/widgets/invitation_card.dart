import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../config/invite_config.dart';
import '../painters/alpona.dart';
import '../theme/palette.dart';
import '../utils/links.dart';
import 'countdown.dart';
import 'event_tile.dart';

/// The invitation card. Tilts in 3D toward the pointer (mouse hover or touch
/// drag). A [Listener] is used so scrolling the card's content still works.
class InvitationCard extends StatefulWidget {
  const InvitationCard({super.key, this.guest});

  /// Optional guest name, from the `?guest=Name` URL parameter.
  final String? guest;

  @override
  State<InvitationCard> createState() => _InvitationCardState();
}

class _InvitationCardState extends State<InvitationCard> {
  Offset _tilt = Offset.zero;
  bool _touching = false;

  static const _eventIcons = [
    Icons.spa_outlined,
    Icons.favorite_border,
    Icons.celebration_outlined,
  ];

  void _setTilt(Offset p, Size s) {
    final dx = (((p.dx / s.width) - 0.5) * 2).clamp(-1.0, 1.0);
    final dy = (((p.dy / s.height) - 0.5) * 2).clamp(-1.0, 1.0);
    setState(() => _tilt = Offset(dx, dy));
  }

  void _reset() => setState(() {
        _touching = false;
        _tilt = Offset.zero;
      });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = math.min(c.maxWidth - 24, 500.0);
      final h = c.maxHeight - 34;
      final size = Size(w, h);
      return Center(
        child: SizedBox(
          width: w,
          height: h,
          child: MouseRegion(
            onHover: (e) => _setTilt(e.localPosition, size),
            onExit: (_) => _reset(),
            child: Listener(
              onPointerDown: (_) => _touching = true,
              onPointerMove: (e) => _setTilt(e.localPosition, size),
              onPointerUp: (_) => _reset(),
              onPointerCancel: (_) => _reset(),
              child: TweenAnimationBuilder<Offset>(
                tween: Tween<Offset>(end: _tilt),
                duration: Duration(milliseconds: _touching ? 90 : 650),
                curve: Curves.easeOutCubic,
                builder: (context, tilt, _) => Transform(
                  alignment: Alignment.center,
                  transform: perspective()
                    ..rotateX(-tilt.dy * 0.08)
                    ..rotateY(tilt.dx * 0.12),
                  child: _body(context, tilt),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _body(BuildContext context, Offset tilt) {
    final guest = widget.guest;
    return Container(
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: kGoldGradient,
        boxShadow: [
          BoxShadow(
            color: kGold.withAlpha(105),
            blurRadius: 42,
            offset: Offset(-tilt.dx * 22, -tilt.dy * 22 + 10),
          ),
          BoxShadow(
            color: Colors.black.withAlpha(90),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(23.5),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kIvory, kCream, Color(0xFFF9E4B7)],
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(23.5),
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: CardBorderPainter())),
              SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(26, 26, 26, 32),
                child: Column(
                  children: [
                    Transform.translate(
                      offset: Offset(tilt.dx * 6, tilt.dy * 4),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: kGoldGradient,
                          boxShadow: [
                            BoxShadow(
                              color: kGoldDark.withAlpha(55),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: AspectRatio(
                            aspectRatio: 4 / 3,
                            child: Image.asset(
                              'assets/images/bengali_couple.jpg',
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      InviteConfig.blessing,
                      style: t(15,
                          color: kRed, weight: FontWeight.w600, spacing: 0.8),
                    ),
                    const SizedBox(height: 10),
                    Transform.translate(
                      offset: Offset(tilt.dx * 5, tilt.dy * 3),
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [kRed, kMaroon, kRed],
                        ).createShader(bounds),
                        child: Text(
                          InviteConfig.title,
                          style: t(42,
                              color: Colors.white, weight: FontWeight.w800),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 3),
                      decoration: BoxDecoration(
                        color: kGold.withAlpha(32),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: kGold.withAlpha(120)),
                      ),
                      child: Text(
                        InviteConfig.subtitle,
                        style: t(12,
                            color: kGoldDark,
                            weight: FontWeight.w700,
                            spacing: 1.5),
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (guest != null && guest.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: kRed.withAlpha(15),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: kRed.withAlpha(70)),
                        ),
                        child: Text(
                          'প্রিয় $guest,',
                          style: t(17, color: kRed, weight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    Text(
                      InviteConfig.invitation,
                      textAlign: TextAlign.center,
                      style: t(13.5,
                          color: kMaroon.withAlpha(220), height: 1.55),
                    ),
                    const SizedBox(height: 22),

                    // Bride & Groom with Parents Info
                    const _PersonCard(
                      roleBn: 'পাত্রী · Bride',
                      nameBn: InviteConfig.brideBn,
                      nameEn: InviteConfig.brideEn,
                      fatherBn: InviteConfig.brideFatherBn,
                      motherBn: InviteConfig.brideMotherBn,
                      lineagePrefixEn: 'D/o',
                      fatherEn: InviteConfig.brideFatherEn,
                      motherEn: InviteConfig.brideMotherEn,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        children: [
                          Expanded(
                              child: Container(
                                  height: 1, color: kGold.withAlpha(130))),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: kGoldGradient,
                              boxShadow: [
                                BoxShadow(
                                  color: kGold.withAlpha(90),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text('♥',
                                  style:
                                      TextStyle(color: kMaroon, fontSize: 18)),
                            ),
                          ),
                          Expanded(
                              child: Container(
                                  height: 1, color: kGold.withAlpha(130))),
                        ],
                      ),
                    ),
                    const _PersonCard(
                      roleBn: 'পাত্র · Groom',
                      nameBn: InviteConfig.groomBn,
                      nameEn: InviteConfig.groomEn,
                      fatherBn: InviteConfig.groomFatherBn,
                      motherBn: InviteConfig.groomMotherBn,
                      lineagePrefixEn: 'S/o',
                      fatherEn: InviteConfig.groomFatherEn,
                      motherEn: InviteConfig.groomMotherEn,
                    ),

                    const SizedBox(height: 22),
                    _divider('শুভক্ষণ আসতে আর মাত্র'),
                    const SizedBox(height: 12),
                    Countdown(target: InviteConfig.weddingStartUtc),

                    const SizedBox(height: 24),
                    _divider('অনুষ্ঠানসূচি'),
                    const SizedBox(height: 14),
                    for (var i = 0; i < InviteConfig.events.length; i++)
                      EventTile(
                        InviteConfig.events[i],
                        icon: _eventIcons[i % _eventIcons.length],
                      ),

                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: kIvory.withAlpha(200),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: kGold.withAlpha(150)),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: kRed.withAlpha(18),
                              border: Border.all(color: kGold.withAlpha(140)),
                            ),
                            child: const Icon(Icons.location_on,
                                color: kRed, size: 22),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            InviteConfig.venueName,
                            textAlign: TextAlign.center,
                            style: t(17, color: kRed, weight: FontWeight.w700),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            InviteConfig.venueAddress,
                            textAlign: TextAlign.center,
                            style: t(13.5, color: kMaroon.withAlpha(210)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: kRed,
                            foregroundColor: kCream,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                              side: BorderSide(color: kGold.withAlpha(180)),
                            ),
                          ),
                          onPressed: () => openLink(whatsappRsvpUrl(guest)),
                          icon: const Icon(Icons.favorite, size: 17),
                          label: Text('আসছি (RSVP)',
                              style: t(13.5,
                                  color: kCream, weight: FontWeight.w600)),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: kRed,
                            backgroundColor: kIvory.withAlpha(200),
                            side: const BorderSide(color: kGold, width: 1.2),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          onPressed: () => openLink(InviteConfig.mapsUrl),
                          icon: const Icon(Icons.map_outlined, size: 17),
                          label: Text('ম্যাপ',
                              style: t(13.5,
                                  color: kRed, weight: FontWeight.w600)),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: kRed,
                            backgroundColor: kIvory.withAlpha(200),
                            side: const BorderSide(color: kGold, width: 1.2),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          onPressed: () => openLink(calendarUrl()),
                          icon: const Icon(Icons.event_outlined, size: 17),
                          label: Text('ক্যালেন্ডার',
                              style: t(13.5,
                                  color: kRed, weight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _divider('❁'),
                    const SizedBox(height: 12),
                    Text(
                      InviteConfig.footer,
                      textAlign: TextAlign.center,
                      style: t(13.5,
                          color: kRed, weight: FontWeight.w600, height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider(String label) => Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, kGold.withAlpha(190)],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              label,
              style: t(13.5, color: kRed, weight: FontWeight.w700),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [kGold.withAlpha(190), Colors.transparent],
                ),
              ),
            ),
          ),
        ],
      );
}

class _PersonCard extends StatelessWidget {
  const _PersonCard({
    required this.roleBn,
    required this.nameBn,
    required this.nameEn,
    required this.fatherBn,
    required this.motherBn,
    required this.lineagePrefixEn,
    required this.fatherEn,
    required this.motherEn,
  });

  final String roleBn;
  final String nameBn;
  final String nameEn;
  final String fatherBn;
  final String motherBn;
  final String lineagePrefixEn;
  final String fatherEn;
  final String motherEn;

  @override
  Widget build(BuildContext context) {
    final parentsEn = motherEn.isEmpty ? fatherEn : '$fatherEn & $motherEn';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            kIvory.withAlpha(240),
            const Color(0xFFFFEECA).withAlpha(200),
          ],
        ),
        border: Border.all(color: kGold.withAlpha(175), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: kGoldDark.withAlpha(28),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2.5),
            decoration: BoxDecoration(
              color: kRed.withAlpha(16),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kGold.withAlpha(120)),
            ),
            child: Text(
              roleBn,
              style: t(11.5, color: kRed, weight: FontWeight.w700, spacing: 0.6),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            nameBn,
            style: t(34, color: kMaroon, weight: FontWeight.w800),
          ),
          Text(
            nameEn.toUpperCase(),
            style: t(12, color: kRed, weight: FontWeight.w700, spacing: 3.2),
          ),
          const SizedBox(height: 8),
          Container(width: 64, height: 1, color: kGold.withAlpha(130)),
          const SizedBox(height: 8),
          if (fatherBn.isNotEmpty)
            Text(
              'পিতা: $fatherBn',
              textAlign: TextAlign.center,
              style: t(13.5, color: kMaroon, weight: FontWeight.w600),
            ),
          if (motherBn.isNotEmpty)
            Text(
              'মাতা: $motherBn',
              textAlign: TextAlign.center,
              style: t(13.5, color: kMaroon, weight: FontWeight.w600),
            ),
          if (parentsEn.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              '$lineagePrefixEn $parentsEn',
              textAlign: TextAlign.center,
              style: t(11.5, color: kMaroon.withAlpha(180), spacing: 0.4),
            ),
          ],
        ],
      ),
    );
  }
}
