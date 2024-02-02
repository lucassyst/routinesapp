import 'package:flutter/material.dart';

class AppTheme {
  static get colorScheme => const ColorScheme(
        primary: Color(0xFF163969),
        onPrimary: Colors.white,
        secondary: Color(0xFF2397D3),
        surface: Color(0xFF163969),
        background: Color(0xFFf2f4f7),
        error: Colors.red,
        onSecondary: Colors.white,
        onSurface: Colors.white,
        onBackground: Color(0xFF163969),
        onError: Colors.red,
        brightness: Brightness.light,
      );

  static ThemeData light({bool? useMaterial3 = false}) => ThemeData(
        useMaterial3: useMaterial3,
        colorScheme: colorScheme,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF163969),
          foregroundColor: Colors.white,
        ),
        switchTheme: SwitchThemeData(
          trackColor: MaterialStateProperty.all<Color>(const Color(0xFFD9D9D9)),
          thumbColor: MaterialStateProperty.all<Color>(const Color(0xFF163969)),
        ),
        bottomAppBarTheme: const BottomAppBarTheme(
          color: Color(0xFF163969),
        ),
        primaryColor: const Color(0xFF163969),
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.all<Color>(const Color(0xFF163969)),
        ),
        scaffoldBackgroundColor: const Color(0xFFf2f4f7),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF163969),
          foregroundColor: Colors.white,
        ),
      );
}
