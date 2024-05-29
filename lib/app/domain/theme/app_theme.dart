import 'package:flutter/material.dart';

class AppTheme {
  static get colorScheme => ColorScheme(
    primary: Colors.blue,
    secondary: Color(0xFF67a7db), //#2196F3
    surface: Colors.white70,
    background: Colors.white,
    error: Colors.red,
    onPrimary: Colors.black87,
    onSecondary: Color(0xFFffc144), //Color.fromRGBO(236, 171, 114, 1.0),
    onSurface: Colors.black87,
    onBackground: Colors.black87,
    onError: Colors.red,
    brightness: Brightness.light,
  );

  static ThemeData light({bool? useMaterial3 = false}) => ThemeData(
        useMaterial3: useMaterial3,
        colorScheme: colorScheme,
  );
}
