import 'package:url_launcher/url_launcher.dart';

import '../config/invite_config.dart';

Future<void> openLink(String url) async {
  await launchUrl(
    Uri.parse(url),
    mode: LaunchMode.externalApplication,
    webOnlyWindowName: '_blank',
  );
}

String _stamp(DateTime d) {
  final s = d.toUtc().toIso8601String().replaceAll('-', '').replaceAll(':', '');
  return '${s.split('.').first}Z';
}

/// "Add to Google Calendar" link for the wedding.
String calendarUrl() => Uri.https('calendar.google.com', '/calendar/render', {
      'action': 'TEMPLATE',
      'text': '${InviteConfig.groomEn} & ${InviteConfig.brideEn} - Wedding',
      'dates':
          '${_stamp(InviteConfig.weddingStartUtc)}/${_stamp(InviteConfig.weddingEndUtc)}',
      'location': '${InviteConfig.venueNameEn}, ${InviteConfig.venueAddress}',
    }).toString();

/// Opens WhatsApp with a ready RSVP message.
String whatsappRsvpUrl(String? guest, {bool isEnglish = false}) {
  final who = (guest == null || guest.isEmpty) ? '' : ' ($guest)';
  final msg = isEnglish
      ? 'Namaskar! I$who will be delighted to attend the wedding of ${InviteConfig.groomEn} & ${InviteConfig.brideEn}.'
      : 'নমস্কার! আমি$who ${InviteConfig.groomBn} ও ${InviteConfig.brideBn}-এর বিয়েতে আসছি।';
  return 'https://wa.me/${InviteConfig.whatsappNumber}?text=${Uri.encodeComponent(msg)}';
}

/// Relative URL to the printable bilingual invitation PDF hosted alongside web/.
String pdfUrl() =>
    Uri.base.resolve('Suvrajit_Riya_Wedding_Invitation.pdf').toString();
