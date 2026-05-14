import 'package:flutter/material.dart';
import 'color_pallete.dart';

abstract class ThemeManager {
  static ThemeData getLightTheme() {
    return ThemeData(
      useMaterial3: true,
      primaryColor: ColorPallete.primaryColor,
      scaffoldBackgroundColor: ColorPallete.scaffoldBackgroungColor,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: ColorPallete.primaryColor),
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500,
          color: ColorPallete.primaryColor,
        ),
      ),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w500,
          fontFamily: "Inter",
          color: ColorPallete.generalTextColor,
        ),
        headlineSmall: TextStyle(
          fontSize: 24,
          fontFamily: "Inter",
          fontWeight: FontWeight.w700,
          color: ColorPallete.generalTextColor,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          fontFamily: "Inter",
          color: ColorPallete.generalTextColor,
        ),
        titleMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          fontFamily: "Inter",
          color: Colors.white,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          fontFamily: "Inter",
          color: Colors.white,
        ),
      ),
    );
  }

  static ThemeData getDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: ColorPallete.primaryColor,
      scaffoldBackgroundColor: const Color(0xFF121212),
      cardColor: const Color(0xFF1E1E1E),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF1E1E1E),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: ColorPallete.primaryColor),
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500,
          color: ColorPallete.primaryColor,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF1E1E1E),
        selectedItemColor: Color(0xff4d6aff),
        unselectedItemColor: Colors.grey,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w500,
          fontFamily: "Inter",
          color: Colors.white,
        ),
        headlineSmall: TextStyle(
          fontSize: 24,
          fontFamily: "Inter",
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          fontFamily: "Inter",
          color: Colors.white,
        ),
        titleMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          fontFamily: "Inter",
          color: Colors.white70,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          fontFamily: "Inter",
          color: Colors.white70,
        ),
      ),
    );
  }
}