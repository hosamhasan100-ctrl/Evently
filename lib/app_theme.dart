import 'package:flutter/material.dart';

class AppTheme {
  static const Color primarylight = Color(0xFF0E3A99);
  static const Color primaryDark = Color(0xFF457AED);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offwhite = Color(0xfff0f0f0);
  static const Color black = Color(0xFF1C1C1C);
  static const Color grey = Color(0xFF686868);
  static const Color lightgrey = Color(0xFFE9EAEB);
  static const Color backgroundlight = Color(0xFFF4F7FF);
  static const Color backgroundDark = Color(0xFF000F30);
  static const Color red = Color(0xFFE53935);

  static ThemeData lightTheme = ThemeData(
    primaryColor: primarylight,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: white,
      selectedItemColor: primarylight,
      unselectedItemColor: grey,
      type: BottomNavigationBarType.fixed,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primarylight,
      foregroundColor: white,
      shape: CircleBorder(),
    ),
    listTileTheme: ListTileThemeData(
      tileColor: white,
      minTileHeight: 0,
      contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: black,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: white,
      hintStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: grey,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: offwhite),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: offwhite),
      ),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: black,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: black,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: grey,
      ),
    ),
  );
  static ThemeData darkTheme = ThemeData();

  static get primarycolor => null;
}
