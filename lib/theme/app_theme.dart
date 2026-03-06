import 'package:flutter/material.dart';

// ─── Color Palette ────────────────────────────────────────────────────────────
const Color kBackground      = Color(0xFF252527);
const Color kCardBg          = Color(0xFF2F2F31);
const Color kBorderRed       = Color(0xFFD32F2F);
const Color kAccentGold      = Color(0xFFD4A843);
const Color kAccentGoldLight = Color(0xFFE8C46A);
const Color kPink            = Color(0xFFE91E8C);
const Color kPurple          = Color(0xFF7C3AED);
const Color kCriticalRed     = Color(0xFFEF4444);
const Color kSuccessGreen    = Color(0xFF22C55E);
const Color kTextPrimary     = Color(0xFFFFFFFF);
const Color kTextSecondary   = Color(0xFF9CA3AF);
const Color kDivider         = Color(0xFF2D2D3D);

// ─── Text Styles ──────────────────────────────────────────────────────────────
TextStyle kHeading()    => const TextStyle(fontFamily: 'Lufga', fontWeight: FontWeight.w700, fontSize: 22, color: kTextPrimary);
TextStyle kSubHeading() => const TextStyle(fontFamily: 'Lufga', fontWeight: FontWeight.w600, fontSize: 14, color: kTextPrimary);
TextStyle kBody()       => const TextStyle(fontFamily: 'Lufga', fontWeight: FontWeight.w400, fontSize: 12, color: kTextSecondary);
TextStyle kMetric()     => const TextStyle(fontFamily: 'Lufga', fontWeight: FontWeight.w800, fontSize: 32, color: kTextPrimary);

// ─── App Theme ─────────────────────────────────────────────────────────────────
ThemeData buildAppTheme() {
  final base = ThemeData.dark();
  return base.copyWith(
    scaffoldBackgroundColor: kBackground,
    colorScheme: const ColorScheme.dark(
      primary: kAccentGold,
      surface: kCardBg,
    ),
    textTheme: base.textTheme.apply(fontFamily: 'Lufga'),
  );
}
