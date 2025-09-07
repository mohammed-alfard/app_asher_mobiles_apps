import 'package:flutter/material.dart';
import 'package:asher_app_customer/core/themes/app_colors.dart';

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  fontFamily: 'Tajawal',
  cardTheme: CardThemeData(color: Colors.white),
  appBarTheme: AppBarTheme(backgroundColor: Colors.white,),
  scaffoldBackgroundColor: Colors.white,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
  ),
  visualDensity: VisualDensity.adaptivePlatformDensity,
  dialogTheme: const DialogThemeData(backgroundColor: Colors.white),
);

final ThemeData dateRangeTheme = ThemeData(
  useMaterial3: false,
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
    secondary: const Color(0xFF03DAC6),
    background: const Color(0xFFF5F5F5),
    surface: const Color(0xFFFFFFFF),
  ),
  fontFamily: 'Tajawal',
  scaffoldBackgroundColor: Colors.white,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
  ),
  visualDensity: VisualDensity.adaptivePlatformDensity,
);
