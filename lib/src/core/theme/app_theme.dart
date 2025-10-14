import 'package:flutter/material.dart';

class AppTheme {
  static const Color portalGreen = Color.fromARGB(255, 3, 252, 15);
  static const Color portalGreenLight = Color.fromARGB(255, 255, 255, 255);
  static const Color spaceBlue = Color(0xFF0D182A);
  static const Color lightBackground = Color(0xFFF2F2F2);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.transparent,
      primaryColor: portalGreenLight,
      colorScheme: const ColorScheme.light(
        primary: portalGreenLight,
        secondary: spaceBlue,
        surface: lightBackground,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'GetSchwifty',
          fontSize: 32,
          color: portalGreenLight,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: spaceBlue,
        unselectedItemColor: Colors.black54,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.transparent,
      primaryColor: portalGreen,
      colorScheme: const ColorScheme.dark(
        primary: portalGreen,
        secondary: lightBackground,
        surface: spaceBlue,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'GetSchwifty',
          fontSize: 32,
          color: portalGreen,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: portalGreen,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
