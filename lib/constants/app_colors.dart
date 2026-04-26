import 'package:flutter/material.dart';

class AppColors {
  // Light mode colors - Warm, earthy FitWoody style
  static const Color lightPrimary = Color(0xFF6B9E67);        // Warm green
  static const Color lightSecondary = Color(0xFF9B8B5C);      // Warm tan/brown
  static const Color lightTertiary = Color(0xFFD4A574);       // Warm orange/tan
  static const Color lightBackground = Color(0xFFFCFBF7);    // Warm off-white
  static const Color lightSurface = Color(0xFFFFFEFC);        // Cream white
  static const Color lightText = Color(0xFF2C2416);           // Warm dark
  static const Color lightTextSecondary = Color(0xFF7A6F66);  // Warm gray
  static const Color lightBorder = Color(0xFFE8DFD3);         // Warm light tan
  static const Color lightError = Color(0xFFD07C63);          // Warm red/coral
  static const Color lightSuccess = Color(0xFF7FAD6B);        // Warm green
  static const Color lightWarning = Color(0xFFD4A574);        // Warm orange

  // Dark mode colors - Warm dark theme
  static const Color darkPrimary = Color(0xFF7FAD6B);
  static const Color darkSecondary = Color(0xFFB8956A);
  static const Color darkTertiary = Color(0xFF3D4A2D);
  static const Color darkBackground = Color(0xFF1A1612);
  static const Color darkSurface = Color(0xFF2B251C);
  static const Color darkText = Color(0xFFF5F2ED);
  static const Color darkTextSecondary = Color(0xFFB8A88F);
  static const Color darkBorder = Color(0xFF3F3735);
  static const Color darkError = Color(0xFFD07C63);
  static const Color darkSuccess = Color(0xFF7FAD6B);
  static const Color darkWarning = Color(0xFFD4A574);

  // Warm accent colors
  static const Color shadowColor = Color.fromARGB(20, 44, 36, 22);
  static const Color accentLight = Color(0xFFFCF7F1);
  static const Color accentDark = Color(0xFF1A1612);

  // FitWoody-inspired chart colors
  static const List<Color> chartColors = [
    Color(0xFF6B9E67),  // Warm green
    Color(0xFF9B8B5C),  // Warm tan
    Color(0xFFD4A574),  // Warm orange
    Color(0xFF7FAD6B),  // Light green
    Color(0xFFB8956A),  // Dark tan
  ];

  // Warm shadow definitions for FitWoody-style elevation
  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color.fromARGB(12, 44, 36, 22),
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> mediumShadow = [
    BoxShadow(
      color: Color.fromARGB(14, 44, 36, 22),
      blurRadius: 24,
      offset: Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> largeShadow = [
    BoxShadow(
      color: Color.fromARGB(16, 44, 36, 22),
      blurRadius: 32,
      offset: Offset(0, 8),
    ),
  ];
}
