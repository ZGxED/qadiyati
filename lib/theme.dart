import 'package:flutter/material.dart';

// Brand colors used across the app.
const olive = Color(0xFF55652F);
const beige = Color(0xFFF7F1E3);
const palestinianRed = Color(0xFFB3262E);

final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: olive,
    primary: olive,
    error: palestinianRed,
    surface: beige,
  ),
  scaffoldBackgroundColor: beige,
  appBarTheme: const AppBarTheme(
    backgroundColor: beige,
    foregroundColor: olive,
    centerTitle: true,
  ),
  cardTheme: const CardThemeData(color: Colors.white, elevation: 0),
  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
  ),
);
