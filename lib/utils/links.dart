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
      'text': '${InviteConfig.brideEn} & ${InviteConfig.groomEn} - Wedding',
      'dates':
          '${_stamp(InviteConfig.weddingStartUtc)}/${_stamp(InviteConfig.weddingEndUtc)}',
      'location': '${InviteConfig.venueName}, ${InviteConfig.venueAddress}',
    }).toString();

/// Opens WhatsApp with a ready RSVP message.
String whatsappRsvpUrl(String? guest) {
  final who = (guest == null || guest.isEmpty) ? '' : ' ($guest)';
  final msg =
      'নমস্কার! আমি$who ${InviteConfig.brideBn} ও ${InviteConfig.groomBn}-এর বিয়েতে আসছি।';
  return 'https://wa.me/${InviteConfig.whatsappNumber}?text=${Uri.encodeComponent(msg)}';
}
