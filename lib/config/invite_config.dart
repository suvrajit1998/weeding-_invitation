/// ───────────── EDIT THIS FILE WITH YOUR DETAILS ─────────────
class InviteEvent {
  const InviteEvent({
    required this.bn,
    required this.en,
    required this.date,
    required this.time,
  });
  final String bn, en, date, time;
}

class InviteConfig {
  // Couple Names
  static const brideBn = 'রিয়া';
  static const groomBn = 'শুভ্রজিৎ';
  static const brideEn = 'Riya';
  static const groomEn = 'Suvrajit';

  // Parents Names (leave mother fields empty if not needed)
  static const brideFatherBn = 'শ্রী শঙ্কর মণ্ডল';
  static const brideMotherBn = '';
  static const groomFatherBn = 'শ্রী ইন্দ্রজিৎ নস্কর';
  static const groomMotherBn = '';

  static const brideFatherEn = 'Sankar Mondal';
  static const brideMotherEn = '';
  static const groomFatherEn = 'Indrajit Naskar';
  static const groomMotherEn = '';

  // Texts
  static const blessing = '॥ শ্রী শ্রী গণেশায় নমঃ ॥';
  static const title = 'শুভ বিবাহ';
  static const subtitle = 'শুভ পরিণয়';
  static const invitation =
      'পরম করুণাময়ের আশীর্বাদে আমাদের প্রিয় সন্তানদের শুভ বিবাহ অনুষ্ঠানে আপনার সাদর উপস্থিতি ও আশীর্বাদ একান্তভাবে কাম্য';
  static const footer = 'আপনাদের সস্নেহ উপস্থিতি ও আশীর্বাদই আমাদের পরম পাথেয়';

  // Countdown + calendar. Use UTC so it is correct for every viewer.
  // 20:00 IST (8:00 PM) = 14:30 UTC (IST is UTC+5:30).
  static final DateTime weddingStartUtc = DateTime.utc(2027, 3, 14, 14, 30);
  static final DateTime weddingEndUtc = DateTime.utc(2027, 3, 14, 18, 30);

  // Ceremonies (display text only; write dates however you like)
  static const events = [
    InviteEvent(
        bn: 'গায়ে হলুদ',
        en: 'Gaye Holud',
        date: '১৪ মার্চ ২০২৭',
        time: 'সকাল ১০টা'),
    InviteEvent(
        bn: 'শুভ বিবাহ',
        en: 'Subho Bibaho',
        date: '১৪ মার্চ ২০২৭',
        time: 'রাত ৮টা'),
    InviteEvent(
        bn: 'বৌভাত',
        en: 'Bou Bhat',
        date: '১৬ মার্চ ২০২৭',
        time: 'সন্ধ্যা ৭টা'),
  ];

  // Venue
  static const venueName = 'আপ্যায়ন (Appayon)';
  static const venueAddress = '8CXM+C6V, Sashan, Baruipur, West Bengal 700144';
  static const mapsUrl = 'https://maps.app.goo.gl/EbF87E9xSEyAu87MA';

  // RSVP goes to this WhatsApp number: country code + number, digits only.
  static const whatsappNumber = '917003217081';
}
