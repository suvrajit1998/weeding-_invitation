# শুভ বিবাহ: 3D Bengali wedding invitation (Flutter Web)

A 3D gate (*dwar*) opens to reveal a tilting invitation card with a live
countdown, ceremony details, WhatsApp RSVP, map and calendar links, and falling
marigold petals.

## Run

```bash
flutter pub get
flutter run -d chrome
```

For Android/iOS folders (optional): `flutter create . --platforms=android,ios`

## Make it yours

Everything personal lives in **`lib/config/invite_config.dart`**:
names, ceremonies, venue, map link, WhatsApp number, and the countdown time.

The countdown uses **UTC** so it is right for every guest. 18:30 IST is 13:00 UTC.

## Personal links for each guest

`https://your-site/?guest=Rahul` greets the guest as "প্রিয় Rahul,".
Bengali names work too (URL-encode them, or just paste into the browser).

## Deploy (Firebase Hosting)

```bash
flutter build web --release
firebase init hosting   # public dir: build/web, single-page app: yes
firebase deploy
```

`firebase.json` is already included. For nice WhatsApp link previews, host a
1200x630 image and uncomment the `og:image` / `og:url` lines in `web/index.html`.

## Structure

```
lib/
  main.dart
  config/invite_config.dart   <- edit this
  theme/palette.dart          colors, Bengali text style, 3D perspective
  pages/invite_page.dart      gate + card + petals
  widgets/                    gate, invitation_card, countdown, event_tile, petal_field
  painters/alpona.dart        door, lotus and border artwork
  utils/                      Bengali digits, WhatsApp/calendar links
```

## Notes

- Fonts: Noto Serif Bengali is loaded at runtime by `google_fonts`. To work
  offline, download the font into `assets/fonts/` and declare it in `pubspec.yaml`.
- Music: browsers only allow audio after a user tap, so start it from the gate's
  `onTap` (add `audioplayers` and an mp3 in `assets/`).
