import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pokeapitest/config/colors.dart';

class AppTheme {
  // Tema claro
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: IdentityColors.primaryColor,
    scaffoldBackgroundColor: IdentityColors.background,
    colorScheme: ColorScheme.light(primary: IdentityColors.primaryColor,onPrimary: IdentityColors.white),
    cardColor: IdentityColors.white,
    textTheme: TextTheme(
      headlineLarge: AppTextStyles.headlineBold,
      titleLarge: AppTextStyles.subtitle1Bold,
      titleMedium: AppTextStyles.subtitle2Bold,
      titleSmall: AppTextStyles.subtitle3Bold,
      bodyLarge: AppTextStyles.body1Regular,
      bodyMedium: AppTextStyles.body2Regular,
      bodySmall: AppTextStyles.body3Regular,
      labelSmall: AppTextStyles.captionRegular,
    ),
    primaryColorLight: IdentityColors.primaryColor,
    appBarTheme: AppBarTheme(
      backgroundColor: IdentityColors.primaryColor,
      foregroundColor: IdentityColors.white,
      titleTextStyle: AppTextStyles.headlineBold.copyWith(color: IdentityColors.white),
      iconTheme: IconThemeData(color: IdentityColors.white),
    )
  );
}

class AppTextStyles {
  static final TextStyle headlineBold = GoogleFonts.poppins(
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle subtitle1Bold = GoogleFonts.poppins(
    fontSize: 14,
    height: 16  / 14,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle subtitle2Bold = GoogleFonts.poppins(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle subtitle3Bold = GoogleFonts.poppins(
    fontSize: 10,
    height: 16 / 10,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle body1Regular = GoogleFonts.poppins(
    fontSize: 14,
    height: 16 / 14,
    fontWeight: FontWeight.w400,
      color: IdentityColors.dark
  );

  static final TextStyle body2Regular = GoogleFonts.poppins(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
      color: IdentityColors.dark
  );

  static final TextStyle body3Regular = GoogleFonts.poppins(
    fontSize: 10,
    height: 16 / 10,
    fontWeight: FontWeight.w400,
    color: IdentityColors.dark
  );

  static final TextStyle captionRegular = GoogleFonts.poppins(
    fontSize: 8,
    height: 12 / 8,
    fontWeight: FontWeight.w400,
      color: IdentityColors.dark
  );
}
