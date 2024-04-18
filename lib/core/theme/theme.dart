import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';

class AppTheme {
  static final appTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blue80,
      surfaceTint: Colors.white,
    ),
    useMaterial3: true,
    fontFamily: "RedHatDisplay",
    textTheme: const TextTheme(
      titleLarge: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          height: 1),
      titleMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          height: 1),
      titleSmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          height: 1),
      displayLarge: TextStyle(
        fontSize: 16,
        color: Colors.black,
      ),
      displayMedium: TextStyle(
        fontSize: 14,
        color: Colors.black,
      ),
      displaySmall: TextStyle(
        fontSize: 12.8,
        color: Colors.black,
      ),
    ),
  );
}
