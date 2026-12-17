import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../config/invite_config.dart';
import '../painters/alpona.dart';
import '../theme/palette.dart';
import '../utils/links.dart';
import 'countdown.dart';
import 'event_tile.dart';
import 'lang_toggle.dart';

/// The invitation card. Tilts in 3D toward the pointer (mouse hover or touch
/// drag) with subtle ambient levitation, staggered reveal, and metallic sheen.
class InvitationCard extends StatefulWidget {
  const InvitationCard({
    super.key,
    this.guest,
    required this.isEnglish,
    required this.onToggleLang,
    this.revealed = true,
  });

  /// Optional guest name, from the `?guest=Name` URL parameter.
  final String? guest;
  final bool isEnglish;
  final ValueChanged<bool> onToggleLang;
  final bool revealed;

  @override
  State<InvitationCard> createState() => _InvitationCardState();
}

class _InvitationCardState extends State<InvitationCard>
    with TickerProviderStateMixin {
  Offset _tilt = Offset.zero;
  bool _touching = false;
  bool _hovering = false;

  late final AnimationController _ambient = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  )..repeat();

  late final AnimationController _reveal = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
    value: widget.revealed ? 1.0 : 0.0,
  );

  static const _eventIcons = [
    Icons.spa_outlined,
    Icons.favorite_border,
    Icons.celebration_outlined,
  ];

  @override
  void didUpdateWidget(covariant InvitationCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.revealed && !oldWidget.revealed) {
      _reveal.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ambient.dispose();
    _reveal.dispose();
    super.dispose();
  }

  void _setTilt(Offset p, Size s) {
    final dx = (((p.dx / s.width) - 0.5) * 2).clamp(-1.0, 1.0);
    final dy = (((p.dy / s.height) - 0.5) * 2).clamp(-1.0, 1.0);
    setState(() {
      _hovering = true;
      _tilt = Offset(dx, dy);
    });
  }

  void _reset() => setState(() {
        _touching = false;
        _hovering = false;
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
                builder: (context, pointerTilt, _) => AnimatedBuilder(
                  animation: _ambient,
                  builder: (context, _) {
                    final angle = _ambient.value * 2 * math.pi;
                    final idleWeight = (_hovering || _touching) ? 0.25 : 1.0;
                    final idleTilt = Offset(
                      math.sin(angle) * 0.14 * idleWeight,
                      math.cos(angle * 0.8) * 0.10 * idleWeight,
                    );
                    final tilt = pointerTilt + idleTilt;
                    final floatY = math.sin(angle) * 3.5;

                    return Transform(
                      alignment: Alignment.center,
                      transform: perspective()
                        ..translateByDouble(0.0, floatY, 0.0, 1.0)
                        ..rotateX(-tilt.dy * 0.085)
                        ..rotateY(tilt.dx * 0.125),
                      child: _body(context, tilt, _ambient.value),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _stagger(double start, double end, Widget child) {
    final curve = CurvedAnimation(
      parent: _reveal,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: curve,
      child: child,
      builder: (_, c) {
        final v = curve.value;
        return Transform(
          alignment: Alignment.center,
          transform: perspective()
            ..translateByDouble(0.0, (1 - v) * 20, 0.0, 1.0)
            ..rotateX((1 - v) * 0.18),
          child: Opacity(opacity: v, child: c),
        );
      },
    );
  }

  Widget _body(BuildContext context, Offset tilt, double sheenPhase) {
    final guest = widget.guest;
    final en = widget.isEnglish;
    final sheenShift = (math.sin(sheenPhase * 2 * math.pi) * 0.45) +
        (tilt.dx * 0.35) -
        (tilt.dy * 0.2);

    return Container(
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: kGoldGradient,
        boxShadow: [
          BoxShadow(
            color: kGold.withAlpha(110),
            blurRadius: 44,
            offset: Offset(-tilt.dx * 22, -tilt.dy * 22 + 10),
          ),
          BoxShadow(
            color: Colors.black.withAlpha(95),
            blurRadius: 26,
            offset: const Offset(0, 16),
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
                padding: const EdgeInsets.fromLTRB(26, 20, 26, 32),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: LangToggle(
                        isEnglish: en,
                        onChanged: widget.onToggleLang,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _stagger(
                      0.0,
                      0.45,
                      Transform.translate(
                        offset: Offset(tilt.dx * 9, tilt.dy * 6),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: kGoldGradient,
                            boxShadow: [
                              BoxShadow(
                                color: kGoldDark.withAlpha(65),
                                blurRadius: 18,
                                offset: Offset(-tilt.dx * 6, 8),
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
                    ),
                    const SizedBox(height: 14),
                    _stagger(
                      0.12,
                      0.55,
                      Column(
                        children: [
                          Text(
                            en
                                ? InviteConfig.blessingEn
                                : InviteConfig.blessing,
                            textAlign: TextAlign.center,
                            style: t(en ? 13.5 : 15,
                                color: kRed,
                                weight: FontWeight.w600,
                                spacing: 0.8),
                          ),
                          const SizedBox(height: 10),
                          Transform.translate(
                            offset: Offset(tilt.dx * 6, tilt.dy * 4),
                            child: ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [kRed, kMaroon, kRed],
                              ).createShader(bounds),
                              child: Text(
                                en ? InviteConfig.titleEn : InviteConfig.title,
                                textAlign: TextAlign.center,
                                style: t(en ? 33 : 42,
                                    color: Colors.white,
                                    weight: FontWeight.w800),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 3),
                            decoration: BoxDecoration(
                              color: kGold.withAlpha(32),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: kGold.withAlpha(120)),
                            ),
                            child: Text(
                              en
                                  ? InviteConfig.subtitleEn
                                  : InviteConfig.subtitle,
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
                                en ? 'Dear $guest,' : 'প্রিয় $guest,',
                                style:
                                    t(17, color: kRed, weight: FontWeight.w700),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                          Text(
                            en
                                ? InviteConfig.invitationEn
                                : InviteConfig.invitation,
                            textAlign: TextAlign.center,
                            style: t(13.5,
                                color: kMaroon.withAlpha(220), height: 1.55),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Groom & Bride with Parents Info (elevated parallax layer)
                    _stagger(
                      0.25,
                      0.72,
                      Transform.translate(
                        offset: Offset(tilt.dx * 4.5, tilt.dy * 3),
                        child: Column(
                          children: [
                            _PersonCard(
                              isEnglish: en,
                              roleLabel: en ? 'GROOM' : 'পাত্র · Groom',
                              nameBn: InviteConfig.groomBn,
                              nameEn: InviteConfig.groomEn,
                              fatherBn: InviteConfig.groomFatherBn,
                              motherBn: InviteConfig.groomMotherBn,
                              lineagePrefixEn: en ? 'Son of' : 'S/o',
                              fatherEn: InviteConfig.groomFatherEn,
                              motherEn: InviteConfig.groomMotherEn,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          height: 1,
                                          color: kGold.withAlpha(130))),
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 12),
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
                                          style: TextStyle(
                                              color: kMaroon, fontSize: 18)),
                                    ),
                                  ),
                                  Expanded(
                                      child: Container(
                                          height: 1,
                                          color: kGold.withAlpha(130))),
                                ],
                              ),
                            ),
                            _PersonCard(
                              isEnglish: en,
                              roleLabel: en ? 'BRIDE' : 'পাত্রী · Bride',
                              nameBn: InviteConfig.brideBn,
                              nameEn: InviteConfig.brideEn,
                              fatherBn: InviteConfig.brideFatherBn,
                              motherBn: InviteConfig.brideMotherBn,
                              lineagePrefixEn: en ? 'Daughter of' : 'D/o',
                              fatherEn: InviteConfig.brideFatherEn,
                              motherEn: InviteConfig.brideMotherEn,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),
                    _stagger(
                      0.42,
                      0.86,
                      Column(
                        children: [
                          _divider(en
                              ? 'Counting Down To The Big Day'
                              : 'শুভক্ষণ আসতে আর মাত্র'),
                          const SizedBox(height: 12),
                          Countdown(
                            target: InviteConfig.weddingStartUtc,
                            isEnglish: en,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    _stagger(
                      0.55,
                      1.0,
                      Column(
                        children: [
                          _divider(
                              en ? 'Wedding Ceremonies' : 'অনুষ্ঠানসূচি'),
                          const SizedBox(height: 14),
                          for (var i = 0; i < InviteConfig.events.length; i++)
                            EventTile(
                              InviteConfig.events[i],
                              icon: _eventIcons[i % _eventIcons.length],
                              isEnglish: en,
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
                                    border:
                                        Border.all(color: kGold.withAlpha(140)),
                                  ),
                                  child: const Icon(Icons.location_on,
                                      color: kRed, size: 22),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  en
                                      ? InviteConfig.venueNameEn
                                      : InviteConfig.venueName,
                                  textAlign: TextAlign.center,
                                  style: t(17,
                                      color: kRed, weight: FontWeight.w700),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  InviteConfig.venueAddress,
                                  textAlign: TextAlign.center,
                                  style:
                                      t(13.5, color: kMaroon.withAlpha(210)),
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
                                    side:
                                        BorderSide(color: kGold.withAlpha(180)),
                                  ),
                                ),
                                onPressed: () => openLink(
                                    whatsappRsvpUrl(guest, isEnglish: en)),
                                icon: const Icon(Icons.favorite, size: 17),
                                label: Text(
                                  en ? 'RSVP on WhatsApp' : 'আসছি (RSVP)',
                                  style: t(13.5,
                                      color: kCream, weight: FontWeight.w600),
                                ),
                              ),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: kRed,
                                  backgroundColor: kIvory.withAlpha(200),
                                  side: const BorderSide(
                                      color: kGold, width: 1.2),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                                onPressed: () =>
                                    openLink(InviteConfig.mapsUrl),
                                icon:
                                    const Icon(Icons.map_outlined, size: 17),
                                label: Text(
                                  en ? 'Directions' : 'ম্যাপ',
                                  style: t(13.5,
                                      color: kRed, weight: FontWeight.w600),
                                ),
                              ),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: kRed,
                                  backgroundColor: kIvory.withAlpha(200),
                                  side: const BorderSide(
                                      color: kGold, width: 1.2),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                                onPressed: () => openLink(calendarUrl()),
                                icon: const Icon(Icons.event_outlined,
                                    size: 17),
                                label: Text(
                                  en ? 'Save Date' : 'ক্যালেন্ডার',
                                  style: t(13.5,
                                      color: kRed, weight: FontWeight.w600),
                                ),
                              ),
                              if (kIsWeb)
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: kRed,
                                    backgroundColor: kIvory.withAlpha(200),
                                    side: const BorderSide(
                                        color: kGold, width: 1.2),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                  ),
                                  onPressed: () => openLink(pdfUrl()),
                                  icon: const Icon(
                                      Icons.picture_as_pdf_outlined,
                                      size: 17),
                                  label: Text(
                                    en ? 'Download PDF' : 'পিডিএফ',
                                    style: t(13.5,
                                        color: kRed, weight: FontWeight.w600),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          _divider('❁'),
                          const SizedBox(height: 12),
                          Text(
                            en ? InviteConfig.footerEn : InviteConfig.footer,
                            textAlign: TextAlign.center,
                            style: t(13.5,
                                color: kRed,
                                weight: FontWeight.w600,
                                height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Subtle diagonal specular foil sheen reacting to 3D tilt
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment(-1.0 + sheenShift, -1.0),
                        end: Alignment(1.0 + sheenShift, 1.0),
                        colors: [
                          Colors.transparent,
                          kGoldLight.withAlpha(26),
                          Colors.white.withAlpha(28),
                          Colors.transparent,
                        ],
                        stops: const [0.22, 0.45, 0.52, 0.78],
                      ),
                    ),
                  ),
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
    required this.isEnglish,
    required this.roleLabel,
    required this.nameBn,
    required this.nameEn,
    required this.fatherBn,
    required this.motherBn,
    required this.lineagePrefixEn,
    required this.fatherEn,
    required this.motherEn,
  });

  final bool isEnglish;
  final String roleLabel;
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
              roleLabel,
              style: t(11.5, color: kRed, weight: FontWeight.w700, spacing: 0.8),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isEnglish ? nameEn : nameBn,
            style: t(isEnglish ? 32 : 34,
                color: kMaroon, weight: FontWeight.w800),
          ),
          if (!isEnglish)
            Text(
              nameEn.toUpperCase(),
              style: t(12, color: kRed, weight: FontWeight.w700, spacing: 3.2),
            ),
          const SizedBox(height: 8),
          Container(width: 64, height: 1, color: kGold.withAlpha(130)),
          const SizedBox(height: 8),
          if (!isEnglish) ...[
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
          ],
          if (parentsEn.isNotEmpty) ...[
            if (!isEnglish) const SizedBox(height: 2),
            Text(
              '$lineagePrefixEn $parentsEn',
              textAlign: TextAlign.center,
              style: t(isEnglish ? 13.5 : 11.5,
                  color: isEnglish ? kMaroon : kMaroon.withAlpha(180),
                  weight: isEnglish ? FontWeight.w600 : FontWeight.w500,
                  spacing: 0.4),
            ),
          ],
        ],
      ),
    );
  }
}
