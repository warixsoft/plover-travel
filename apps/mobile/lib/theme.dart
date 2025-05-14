import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const sea = Color(0xFF0E4D5C);
const sand = Color(0xFFEDE4D4);
const coral = Color(0xFFE07A5F);
const ink = Color(0xFF16323A);

ThemeData ploverTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(primary: coral, secondary: sea, surface: sand, onPrimary: Colors.white, onSurface: ink),
    scaffoldBackgroundColor: sand,
  );
  return base.copyWith(
    textTheme: GoogleFonts.outfitTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(backgroundColor: sea, foregroundColor: sand, elevation: 0),
  );
}
