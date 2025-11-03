import 'package:flutter/material.dart';
import 'app_colors.dart';

/// App text styles
/// Consistent typography throughout the application
class AppTextStyles {
  // Private constructor to prevent instantiation
  AppTextStyles._();

  // Font families
  static const String fontFamilyPrimary = 'Roboto';
  static const String fontFamilySecondary = 'Montserrat';
  static const String fontFamilyMono = 'RobotoMono';

  // Font weights
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;

  // Base text style
  static const TextStyle _baseTextStyle = TextStyle(
    fontFamily: fontFamilyPrimary,
    color: AppColors.textPrimary,
    fontWeight: regular,
  );

  // Display styles (largest text)
  static const TextStyle displayLarge = TextStyle(
    fontSize: 57,
    fontWeight: regular,
    letterSpacing: -0.25,
    height: 1.12,
  );

  static const TextStyle displayMedium = TextStyle(
    fontSize: 45,
    fontWeight: regular,
    letterSpacing: 0,
    height: 1.16,
  );

  static const TextStyle displaySmall = TextStyle(
    fontSize: 36,
    fontWeight: regular,
    letterSpacing: 0,
    height: 1.22,
  );

  // Headline styles
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 32,
    fontWeight: regular,
    letterSpacing: 0,
    height: 1.25,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 28,
    fontWeight: regular,
    letterSpacing: 0,
    height: 1.29,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontSize: 24,
    fontWeight: regular,
    letterSpacing: 0,
    height: 1.33,
  );

  // Title styles
  static const TextStyle titleLarge = TextStyle(
    fontSize: 22,
    fontWeight: regular,
    letterSpacing: 0,
    height: 1.27,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: medium,
    letterSpacing: 0.15,
    height: 1.50,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    letterSpacing: 0.1,
    height: 1.43,
  );

  // Body styles
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: regular,
    letterSpacing: 0.5,
    height: 1.50,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: regular,
    letterSpacing: 0.25,
    height: 1.43,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    letterSpacing: 0.4,
    height: 1.33,
  );

  // Label styles
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: medium,
    letterSpacing: 0.5,
    height: 1.33,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: medium,
    letterSpacing: 0.5,
    height: 1.45,
  );

  // Semantic styles
  static const TextStyle button = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    letterSpacing: 1.25,
    height: 1.43,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    letterSpacing: 0.4,
    height: 1.33,
    color: AppColors.textSecondary,
  );

  static const TextStyle overline = TextStyle(
    fontSize: 10,
    fontWeight: regular,
    letterSpacing: 1.5,
    height: 1.60,
  );

  static const TextStyle subtitle1 = TextStyle(
    fontSize: 16,
    fontWeight: regular,
    letterSpacing: 0.15,
    height: 1.50,
  );

  static const TextStyle subtitle2 = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    letterSpacing: 0.1,
    height: 1.43,
  );

  // Custom semantic styles
  static const TextStyle error = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    color: AppColors.error,
    letterSpacing: 0.4,
    height: 1.33,
  );

  static const TextStyle success = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    color: AppColors.success,
    letterSpacing: 0.4,
    height: 1.33,
  );

  static const TextStyle warning = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    color: AppColors.warning,
    letterSpacing: 0.4,
    height: 1.33,
  );

  static const TextStyle info = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    color: AppColors.info,
    letterSpacing: 0.4,
    height: 1.33,
  );

  static const TextStyle link = TextStyle(
    fontSize: 14,
    fontWeight: regular,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
    letterSpacing: 0.25,
    height: 1.43,
  );

  static const TextStyle code = TextStyle(
    fontSize: 14,
    fontWeight: regular,
    fontFamily: fontFamilyMono,
    letterSpacing: 0,
    height: 1.43,
  );

  // Legacy heading styles (for backward compatibility)
  static const TextStyle heading1 = headlineLarge;
  static const TextStyle heading2 = headlineMedium;
  static const TextStyle heading3 = headlineSmall;
  static const TextStyle heading4 = titleLarge;
  static const TextStyle heading5 = titleMedium;
  static const TextStyle heading6 = titleSmall;

  static const TextStyle body1 = bodyLarge;
  static const TextStyle body2 = bodyMedium;

  // Helper methods
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }

  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }

  static TextStyle withHeight(TextStyle style, double height) {
    return style.copyWith(height: height);
  }

  static TextStyle withLetterSpacing(TextStyle style, double letterSpacing) {
    return style.copyWith(letterSpacing: letterSpacing);
  }

  static TextStyle withFamily(TextStyle style, String fontFamily) {
    return style.copyWith(fontFamily: fontFamily);
  }
}

// Extension for easier text style modifications
extension TextStyleExtensions on TextStyle {
  // Weight modifiers
  TextStyle get thin => copyWith(fontWeight: AppTextStyles.thin);
  TextStyle get extraLight => copyWith(fontWeight: AppTextStyles.extraLight);
  TextStyle get light => copyWith(fontWeight: AppTextStyles.light);
  TextStyle get regular => copyWith(fontWeight: AppTextStyles.regular);
  TextStyle get medium => copyWith(fontWeight: AppTextStyles.medium);
  TextStyle get semiBold => copyWith(fontWeight: AppTextStyles.semiBold);
  TextStyle get bold => copyWith(fontWeight: AppTextStyles.bold);
  TextStyle get extraBold => copyWith(fontWeight: AppTextStyles.extraBold);

  // Style modifiers
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);
  TextStyle get underline => copyWith(decoration: TextDecoration.underline);
  TextStyle get lineThrough => copyWith(decoration: TextDecoration.lineThrough);
  TextStyle get overline => copyWith(decoration: TextDecoration.overline);

  // Color modifiers
  TextStyle get primary => copyWith(color: AppColors.primary);
  TextStyle get secondary => copyWith(color: AppColors.secondary);
  TextStyle get error => copyWith(color: AppColors.error);
  TextStyle get success => copyWith(color: AppColors.success);
  TextStyle get warning => copyWith(color: AppColors.warning);
  TextStyle get info => copyWith(color: AppColors.info);
  TextStyle get grey => copyWith(color: AppColors.grey);
  TextStyle get white => copyWith(color: AppColors.white);
  TextStyle get black => copyWith(color: AppColors.black);

  // Custom modifiers
  TextStyle withColor(Color color) => copyWith(color: color);
  TextStyle withSize(double size) => copyWith(fontSize: size);
  TextStyle withWeight(FontWeight weight) => copyWith(fontWeight: weight);
  TextStyle withHeight(double height) => copyWith(height: height);
  TextStyle withLetterSpacing(double letterSpacing) => copyWith(letterSpacing: letterSpacing);
  TextStyle withOpacity(double opacity) => copyWith(color: color?.withOpacity(opacity));
}