import 'package:flutter/material.dart';

const picturePhoto = Color.fromRGBO(116, 116, 128, 1);
const blackTextStyle = Colors.black;
const whiteTextStyle = Colors.white;
const blueAccentTextStyle = Colors.blueAccent;
const greenTextStyle = Colors.green;
const greyTextStyle = Colors.grey;

enum AppTheme { light, dark }

class AppThemes {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF4285F4),
    scaffoldBackgroundColor: const Color(0xFFF8FAFC),
    cardColor: Colors.white,

    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.orange;
        }
        return Colors.green;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.orangeAccent;
        }
        return Colors.greenAccent;
      }),
    ),

    bottomAppBarTheme: const BottomAppBarThemeData(
      color: Colors.white,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF4285F4),
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),

    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFFF1F5F9),
      hintStyle: TextStyle(color: Color(0xFF64748B)),
      prefixIconColor: Color(0xFF64748B),
      contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        borderSide: BorderSide(color: Color(0xFF4285F4), width: 2),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4285F4),
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
      ),
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF111827)),
      bodyMedium: TextStyle(color: Color(0xFF111827)),
      titleLarge: TextStyle(color: Color(0xFF111827)),
      titleMedium: TextStyle(color: Color(0xFF111827)),
    ),
  );

  static final darkTheme = lightTheme;
}
