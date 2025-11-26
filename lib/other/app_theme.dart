import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  primaryColor: const Color(0xFF9F35B1),
  brightness: Brightness.light,
  colorScheme: lightColorScheme,
);

final ThemeData darkTheme = ThemeData(
  primaryColor: const Color(0xFFCE63E2),
  brightness: Brightness.dark,
  colorScheme: darkColorScheme,
);

final lightColorScheme = ColorScheme.light(
  primary: const Color(0xFF9F35B1),
  secondary: const Color(0xFFFFFFFF),
  surface: Colors.white,
);

final darkColorScheme = ColorScheme.dark(
  primary: const Color(0xFFCE63E2),
  secondary: const Color(0xFF2C1A3E),
  surface: Color(0xFF1E1E1E),
);
