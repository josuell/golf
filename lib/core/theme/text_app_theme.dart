import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TextAppTheme {
  static final appTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorsPallete.blue80,
      surfaceTint: Colors.white,
    ),
    useMaterial3: true,
    fontFamily: "RedHatDisplay",
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: ColorsPallete.blue80,
        height: 1,
      ),
      titleMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: ColorsPallete.blue80,
        height: 1,
      ),
      titleSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: ColorsPallete.blue80,
        height: 1,
      ),
      displayLarge: TextStyle(
        fontSize: 16,
        color: ColorsPallete.blue80,
      ),
      displayMedium: TextStyle(
        fontSize: 14,
        color: ColorsPallete.blue80,
      ),
      displaySmall: TextStyle(
        fontSize: 12,
        color: ColorsPallete.blue80,
      ),
    ),
  );
}
