/// ───────────── EDIT THIS FILE WITH YOUR DETAILS ─────────────
class InviteEvent {
  const InviteEvent({
    required this.bn,
    required this.en,
    required this.date,
    required this.dateEn,
    required this.time,
    required this.timeEn,
  });
  final String bn, en, date, dateEn, time, timeEn;
}

class InviteConfig {
  // Couple Names
  static const brideBn = 'রিয়া';
  static const groomBn = 'শুভ্রজিৎ';
  static const brideEn = 'Riya';
  static const groomEn = 'Suvrajit';

  // Parents Names
  static const brideFatherBn = 'শ্রী শঙ্কর মণ্ডল';
  static const brideMotherBn = 'শ্রীমতী অলকা মণ্ডল';
  static const groomFatherBn = 'শ্রী ইন্দ্রজিৎ নস্কর';
  static const groomMotherBn = 'শ্রীমতী সঞ্চয়িতা নস্কর';

  static const brideFatherEn = 'Mr. Sankar Mondal';
  static const brideMotherEn = 'Mrs. Aloka Mondal';
  static const groomFatherEn = 'Mr. Indrajit Naskar';
  static const groomMotherEn = 'Mrs. Sanchayita Naskar';

  // Texts (Bengali)
  static const blessing = '॥ শ্রী শ্রী গণেশায় নমঃ ॥';
  static const title = 'শুভ বিবাহ';
  static const subtitle = 'শুভ পরিণয়';
  static const invitation =
      'পরম করুণাময়ের আশীর্বাদে আমাদের প্রিয় সন্তানদের শুভ বিবাহ অনুষ্ঠানে আপনার সাদর উপস্থিতি ও আশীর্বাদ একান্তভাবে কাম্য';
  static const footer = 'আপনাদের সস্নেহ উপস্থিতি ও আশীর্বাদই আমাদের পরম পাথেয়';

  // Texts (English)
  static const blessingEn = '॥ Om Shri Ganeshaya Namah ॥';
  static const titleEn = 'Wedding Invitation';
  static const subtitleEn = 'SHUBHO BIBAHO';
  static const invitationEn =
      'With the blessings of the Almighty, we cordially invite you and your family to grace the auspicious wedding ceremony of';
  static const footerEn =
      'Your gracious presence and blessings are the greatest gift of all';

  // Countdown + calendar. Use UTC so it is correct for every viewer.
  // 20:00 IST (8:00 PM) = 14:30 UTC (IST is UTC+5:30).
  static final DateTime weddingStartUtc = DateTime.utc(2027, 3, 14, 14, 30);
  static final DateTime weddingEndUtc = DateTime.utc(2027, 3, 14, 18, 30);

  // Ceremonies (display text only; write dates however you like)
  static const events = [
    InviteEvent(
      bn: 'গায়ে হলুদ',
      en: 'Gaye Holud (Haldi)',
      date: '১৪ মার্চ ২০২৭',
      dateEn: '14 March 2027',
      time: 'সকাল ১০টা',
      timeEn: '10:00 AM',
    ),
    InviteEvent(
      bn: 'শুভ বিবাহ',
      en: 'Subho Bibaho (Wedding)',
      date: '১৪ মার্চ ২০২৭',
      dateEn: '14 March 2027',
      time: 'রাত ৮টা',
      timeEn: '8:00 PM',
    ),
    InviteEvent(
      bn: 'বৌভাত',
      en: 'Bou Bhat (Reception)',
      date: '১৬ মার্চ ২০২৭',
      dateEn: '16 March 2027',
      time: 'সন্ধ্যা ৭টা',
      timeEn: '7:00 PM',
    ),
  ];

  // Venue
  static const venueName = 'আপ্যায়ন (Appayon)';
  static const venueNameEn = 'Appayon';
  static const venueAddress = '8CXM+C6V, Sashan, Baruipur, West Bengal 700144';
  static const mapsUrl = 'https://maps.app.goo.gl/EbF87E9xSEyAu87MA';

  // RSVP goes to this WhatsApp number: country code + number, digits only.
  static const whatsappNumber = '917003217081';
}
