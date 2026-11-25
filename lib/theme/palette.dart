import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const kMaroon = Color(0xFF3F0A0E);
const kSilkRed = Color(0xFF6B1116);
const kRed = Color(0xFF9B1C1F);
const kSindoor = Color(0xFFB71C1C);
const kGold = Color(0xFFD4AF37);
const kGoldLight = Color(0xFFF3D98B);
const kGoldDark = Color(0xFF9C7A1B);
const kCream = Color(0xFFFFF6E5);
const kIvory = Color(0xFFFFFBF2);
const kMarigold = Color(0xFFF4A300);

const kGoldGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [kGoldDark, kGold, kGoldLight, kGold],
);

/// Text style using Noto Serif Bengali (fetched by google_fonts at runtime).
TextStyle t(
  double size, {
  Color color = kMaroon,
  FontWeight weight = FontWeight.w500,
  double spacing = 0,
  double height = 1.35,
  FontStyle fontStyle = FontStyle.normal,
}) =>
    GoogleFonts.notoSerifBengali(
      fontSize: size,
      color: color,
      fontWeight: weight,
      letterSpacing: spacing,
      height: height,
      fontStyle: fontStyle,
    );

/// Perspective matrix used for every 3D transform.
Matrix4 perspective() => Matrix4.identity()..setEntry(3, 2, 0.0012);
