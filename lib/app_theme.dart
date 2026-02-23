import 'package:flutter/material.dart';

class AppTheme {
  static const Color primarylight = Color(0xFF5669FF);
  static const Color primaryDark = Color(
    0xFF101127,
  ); // لون الـ Dark Mode الأساسي
  static const Color white = Color(0xFFFFFFFF);
  static const Color offwhite = Color(0xfff0f0f0);
  static const Color black = Color(0xFF1C1C1C);
  static const Color grey = Color(0xFF7B7B7B);
  static const Color lightgrey = Color(0xFFE9EAEB);
  static const Color backgroundlight = Color(0xFFF2F2F2);
  static const Color backgroundDark = Color(0xFF101127);
  static const Color red = Color(0xFFFF5659);

  static ThemeData lightTheme = ThemeData(
    primaryColor: primarylight,
    scaffoldBackgroundColor: backgroundlight,

    // إعدادات الـ AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: primarylight),
      titleTextStyle: TextStyle(
        color: primarylight,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),

    // تعديل الـ Bottom Navigation ليناسب فيجما (الشريط الأزرق)
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor:
          Colors.transparent, // شفاف عشان الـ BottomAppBar يظهر لونه
      selectedItemColor: white, // الأيقونة المختارة بيضاء
      unselectedItemColor: Color(0xFFBDBDBD), // غير المختارة رمادي فاتح
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
      elevation: 0,
    ),

    // إعدادات الـ Floating Action Button (الزرار الزائد)
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primarylight,
      foregroundColor: white,
      iconSize: 32,
      shape: CircleBorder(side: BorderSide(color: white, width: 4)),
    ),

    // إعدادات مربعات الإدخال (Text Fields)
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: white,
      hintStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: grey,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: grey), // الحواف العادية رمادي
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: primarylight, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: red),
      ),
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: primarylight,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: black,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: black,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: grey,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: primaryDark,
    scaffoldBackgroundColor: backgroundDark,
    // تقدر تكمل باقي إعدادات الـ Dark Mode هنا بنفس المنطق
  );
}
