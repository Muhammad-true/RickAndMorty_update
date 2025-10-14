import 'package:flutter/material.dart';

class AppTheme {
  static const Color portalGreen = Color(0xFF97F19B);
  static const Color spaceBlue = Color(0xFF0D182A);
  static const Color lightBackground = Color(0xFFF2F2F2);
  static const Color darkSurface = Color(0xFF1B1F3B);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBackground,
      primaryColor: portalGreen,
      colorScheme: const ColorScheme.light(
        primary: portalGreen,
        secondary: spaceBlue,
        surface: lightBackground,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'GetSchwifty',
          fontSize: 32,
          color: Color.fromARGB(255, 61, 61, 61),
        ),
        iconTheme: IconThemeData(color: Colors.black87),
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
      scaffoldBackgroundColor: darkSurface,
      primaryColor: portalGreen,
      colorScheme: const ColorScheme.dark(
        primary: portalGreen,
        secondary: lightBackground,
        surface: darkSurface,
        onPrimary: Colors.black,
        onSecondary: Colors.black,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'GetSchwifty',
          fontSize: 32,
          color: portalGreen,
        ),
        iconTheme: IconThemeData(color: Colors.white70),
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
