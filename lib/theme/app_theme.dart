import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ألوان ميديكازون المأخوذة من اللوجو والتصميم المعتمد.
class AppColors {
  static const blue = Color(0xFF0E75B6);
  static const blueDark = Color(0xFF0A5A8C);
  static const navy = Color(0xFF14213D);
  static const red = Color(0xFFBE1622);
  static const bg = Color(0xFFF4F7FB);
  static const muted = Color(0xFF5B6577);
  static const tint = Color(0xFFE6F0F8);
  static const tintRed = Color(0xFFFDECEE);
  static const line = Color(0xFFDDE4EE);
  static const placeholder = Color(0xFFCFE2F2);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blue,
      primary: AppColors.blue,
      secondary: AppColors.red,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.bg,
  );
  final text = GoogleFonts.cairoTextTheme(base.textTheme)
      .apply(bodyColor: AppColors.navy, displayColor: AppColors.navy);
  return base.copyWith(
    textTheme: text,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.tint,
      height: 72,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return GoogleFonts.cairo(
          fontSize: 11.5,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
          color: selected ? AppColors.blue : AppColors.muted,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.blue
                : AppColors.muted,
          )),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: GoogleFonts.cairo(fontWeight: FontWeight.w700, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.blueDark,
        side: const BorderSide(color: AppColors.blue, width: 1.5),
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: GoogleFonts.cairo(fontWeight: FontWeight.w700, fontSize: 14),
      ),
    ),
  );
}
