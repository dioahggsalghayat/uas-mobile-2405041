import 'package:flutter/material.dart';

import 'data/product_repository.dart';
import 'screens/login_screen.dart';

void main() => runApp(const UmkmApp());

class UmkmApp extends StatefulWidget {
  const UmkmApp({super.key});

  @override
  State<UmkmApp> createState() => _UmkmAppState();
}

class _UmkmAppState extends State<UmkmApp> {
  final ProductRepository _repository = ProductRepository();
  ThemeMode _themeMode = ThemeMode.light;

  void _setDarkMode(bool enabled) {
    setState(() => _themeMode = enabled ? ThemeMode.dark : ThemeMode.light);
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF146C5A),
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF101614)
          : const Color(0xFFF7F8F6),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF1C2421) : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: isDark ? const Color(0xFF35423D) : const Color(0xFFE5E9E6),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Katalog UMKM',
    debugShowCheckedModeBanner: false,
    theme: _buildTheme(Brightness.light),
    darkTheme: _buildTheme(Brightness.dark),
    themeMode: _themeMode,
    home: LoginScreen(
      repository: _repository,
      isDarkMode: _themeMode == ThemeMode.dark,
      onDarkModeChanged: _setDarkMode,
    ),
  );
}
