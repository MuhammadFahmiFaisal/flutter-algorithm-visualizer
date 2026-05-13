import 'package:flutter/material.dart';

class AppColors {
  // Prevent instantiation
  AppColors._();

  // Core Theme Colors
  static const Color scaffoldBg = Color(0xFF0F0E17);
  static const Color cardBg = Color(0xFF161424);
  static const Color inputBg = Color(0xFF1F1D2F);
  
  // Brand Colors
  static const Color primary = Colors.deepPurple;
  static const Color accent = Colors.amberAccent;
  
  // Gradient Colors
  static final List<Color> primaryGradient = [
    Colors.deepPurple.shade900,
    Colors.indigo.shade900,
  ];
  
  static final List<Color> activeGradient = [
    Colors.deepPurple.shade500,
    Colors.indigo.shade500,
  ];

  // Visualizer Bar Colors
  static final Color defaultBar = Colors.deepPurple.shade400;
  static final Color sortedBar = Colors.green.shade400;
  
  // Animation / Step Highlighting Colors
  static final Color highlightCompare = Colors.amberAccent.shade400; // Compare / Mid
  static final Color highlightFound = Colors.greenAccent.shade400;   // Target found
  static final Color highlightLinear = Colors.cyanAccent.shade400;  // Linear search current
  static final Color highlightLow = Colors.blueAccent.shade400;     // Binary low
  static final Color highlightHigh = Colors.redAccent.shade400;     // Binary high
  
  // Alert / Status Colors
  static const Color success = Colors.green;
  static const Color warning = Colors.amber;
  static const Color error = Colors.red;
}
