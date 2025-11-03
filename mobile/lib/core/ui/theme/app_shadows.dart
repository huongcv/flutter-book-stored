import 'package:flutter/material.dart';
import 'app_colors.dart';

/// App shadow styles
/// Consistent shadow effects throughout the application
class AppShadows {
  // Private constructor to prevent instantiation
  AppShadows._();

  // No shadow
  static const List<BoxShadow> none = [];

  // Extra small shadow
  static const List<BoxShadow> xs = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  // Small shadow
  static const List<BoxShadow> sm = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];

  // Medium shadow (default)
  static const List<BoxShadow> md = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 4),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];

  // Large shadow
  static const List<BoxShadow> lg = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 8),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];

  // Extra large shadow
  static const List<BoxShadow> xl = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 12),
      blurRadius: 24,
      spreadRadius: 0,
    ),
  ];

  // 2XL shadow
  static const List<BoxShadow> xxl = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 16),
      blurRadius: 32,
      spreadRadius: 0,
    ),
  ];

  // Inner shadow (for pressed states)
  static const List<BoxShadow> inner = [
    BoxShadow(
      color: AppColors.shadowDark,
      offset: Offset(0, -2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  // Card shadows
  static const List<BoxShadow> card = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 2),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> cardHover = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
  ];

  // Button shadows
  static const List<BoxShadow> button = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> buttonPressed = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  // App bar shadow
  static const List<BoxShadow> appBar = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];

  // Bottom sheet shadow
  static const List<BoxShadow> bottomSheet = [
    BoxShadow(
      color: AppColors.shadowDark,
      offset: Offset(0, -4),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];

  // Dialog/Modal shadow
  static const List<BoxShadow> dialog = [
    BoxShadow(
      color: AppColors.shadowDark,
      offset: Offset(0, 10),
      blurRadius: 40,
      spreadRadius: 0,
    ),
  ];

  // Floating action button shadow
  static const List<BoxShadow> fab = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> fabPressed = [
    BoxShadow(
      color: AppColors.shadow,
      offset: Offset(0, 2),
      blurRadius: 6,
      spreadRadius: 0,
    ),
  ];

  // Custom colored shadows
  static List<BoxShadow> colored({
    required Color color,
    double opacity = 0.3,
    Offset offset = const Offset(0, 4),
    double blurRadius = 8,
    double spreadRadius = 0,
  }) {
    return [
      BoxShadow(
        color: color.withOpacity(opacity),
        offset: offset,
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
      ),
    ];
  }

  // Primary colored shadow
  static List<BoxShadow> primaryShadow({double opacity = 0.3}) {
    return colored(color: AppColors.primary, opacity: opacity);
  }

  // Secondary colored shadow
  static List<BoxShadow> secondaryShadow({double opacity = 0.3}) {
    return colored(color: AppColors.secondary, opacity: opacity);
  }

  // Error colored shadow
  static List<BoxShadow> errorShadow({double opacity = 0.3}) {
    return colored(color: AppColors.error, opacity: opacity);
  }

  // Success colored shadow
  static List<BoxShadow> successShadow({double opacity = 0.3}) {
    return colored(color: AppColors.success, opacity: opacity);
  }

  // Custom elevation shadows (Material Design inspired)
  static List<BoxShadow> elevation(double elevation) {
    if (elevation <= 0) return none;
    if (elevation <= 1) return xs;
    if (elevation <= 2) return sm;
    if (elevation <= 4) return md;
    if (elevation <= 8) return lg;
    if (elevation <= 16) return xl;
    return xxl;
  }

  // Neumorphic shadows (for neumorphic design)
  static List<BoxShadow> neumorphic({
    Color lightColor = AppColors.white,
    Color darkColor = AppColors.shadow,
    double distance = 4,
  }) {
    return [
      BoxShadow(
        color: darkColor,
        offset: Offset(distance, distance),
        blurRadius: distance * 2,
        spreadRadius: 0,
      ),
      BoxShadow(
        color: lightColor,
        offset: Offset(-distance, -distance),
        blurRadius: distance * 2,
        spreadRadius: 0,
      ),
    ];
  }

  // Glow effect
  static List<BoxShadow> glow({
    Color color = AppColors.primary,
    double opacity = 0.5,
    double blurRadius = 20,
  }) {
    return [
      BoxShadow(
        color: color.withOpacity(opacity),
        offset: const Offset(0, 0),
        blurRadius: blurRadius,
        spreadRadius: 0,
      ),
    ];
  }

  // Multiple shadows for complex effects
  static const List<BoxShadow> complex = [
    BoxShadow(
      color: Color(0x0F000000),
      offset: Offset(0, 0),
      blurRadius: 1,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Color(0x1A000000),
      offset: Offset(0, 2),
      blurRadius: 6,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Color(0x24000000),
      offset: Offset(0, 8),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];
}