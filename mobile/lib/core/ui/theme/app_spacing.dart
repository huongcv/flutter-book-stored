import 'package:flutter/material.dart';

/// App spacing constants
/// Consistent spacing values throughout the application
class AppSpacing {
  // Private constructor to prevent instantiation
  AppSpacing._();

  // Base spacing values
  static const double space0 = 0.0;
  static const double space2 = 2.0;
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space28 = 28.0;
  static const double space32 = 32.0;
  static const double space36 = 36.0;
  static const double space40 = 40.0;
  static const double space48 = 48.0;
  static const double space56 = 56.0;
  static const double space64 = 64.0;
  static const double space72 = 72.0;
  static const double space80 = 80.0;

  // Semantic spacing (aliases for better readability)
  static const double none = space0;
  static const double xxs = space2;
  static const double xs = space4;
  static const double sm = space8;
  static const double md = space16;
  static const double lg = space24;
  static const double xl = space32;
  static const double xxl = space48;
  static const double xxxl = space64;

  // Component-specific spacing
  static const double cardPadding = space16;
  static const double cardMargin = space8;
  static const double listItemSpacing = space8;
  static const double sectionSpacing = space24;
  static const double screenPadding = space16;
  static const double buttonPadding = space12;
  static const double iconSpacing = space8;
  static const double labelSpacing = space4;

  // EdgeInsets helpers
  static const EdgeInsets paddingZero = EdgeInsets.zero;

  // All sides
  static const EdgeInsets paddingAllXXS = EdgeInsets.all(xxs);
  static const EdgeInsets paddingAllXS = EdgeInsets.all(xs);
  static const EdgeInsets paddingAllSM = EdgeInsets.all(sm);
  static const EdgeInsets paddingAllMD = EdgeInsets.all(md);
  static const EdgeInsets paddingAllLG = EdgeInsets.all(lg);
  static const EdgeInsets paddingAllXL = EdgeInsets.all(xl);
  static const EdgeInsets paddingAllXXL = EdgeInsets.all(xxl);

  // Horizontal
  static const EdgeInsets paddingHorizontalXS = EdgeInsets.symmetric(horizontal: xs);
  static const EdgeInsets paddingHorizontalSM = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets paddingHorizontalMD = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets paddingHorizontalLG = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets paddingHorizontalXL = EdgeInsets.symmetric(horizontal: xl);

  // Vertical
  static const EdgeInsets paddingVerticalXS = EdgeInsets.symmetric(vertical: xs);
  static const EdgeInsets paddingVerticalSM = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets paddingVerticalMD = EdgeInsets.symmetric(vertical: md);
  static const EdgeInsets paddingVerticalLG = EdgeInsets.symmetric(vertical: lg);
  static const EdgeInsets paddingVerticalXL = EdgeInsets.symmetric(vertical: xl);

  // Common patterns
  static const EdgeInsets paddingCard = EdgeInsets.all(cardPadding);
  static const EdgeInsets paddingScreen = EdgeInsets.all(screenPadding);
  static const EdgeInsets paddingButton = EdgeInsets.symmetric(
    horizontal: buttonPadding * 2,
    vertical: buttonPadding,
  );

  // Helper methods
  static EdgeInsets all(double value) => EdgeInsets.all(value);

  static EdgeInsets symmetric({double horizontal = 0, double vertical = 0}) =>
      EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical);

  static EdgeInsets only({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) =>
      EdgeInsets.only(left: left, top: top, right: right, bottom: bottom);

  static EdgeInsets horizontal(double value) =>
      EdgeInsets.symmetric(horizontal: value);

  static EdgeInsets vertical(double value) =>
      EdgeInsets.symmetric(vertical: value);

  static EdgeInsets top(double value) => EdgeInsets.only(top: value);
  static EdgeInsets bottom(double value) => EdgeInsets.only(bottom: value);
  static EdgeInsets left(double value) => EdgeInsets.only(left: value);
  static EdgeInsets right(double value) => EdgeInsets.only(right: value);

  // SizedBox shortcuts
  static const SizedBox verticalSpaceXXS = SizedBox(height: xxs);
  static const SizedBox verticalSpaceXS = SizedBox(height: xs);
  static const SizedBox verticalSpaceSM = SizedBox(height: sm);
  static const SizedBox verticalSpaceMD = SizedBox(height: md);
  static const SizedBox verticalSpaceLG = SizedBox(height: lg);
  static const SizedBox verticalSpaceXL = SizedBox(height: xl);
  static const SizedBox verticalSpaceXXL = SizedBox(height: xxl);

  static const SizedBox horizontalSpaceXXS = SizedBox(width: xxs);
  static const SizedBox horizontalSpaceXS = SizedBox(width: xs);
  static const SizedBox horizontalSpaceSM = SizedBox(width: sm);
  static const SizedBox horizontalSpaceMD = SizedBox(width: md);
  static const SizedBox horizontalSpaceLG = SizedBox(width: lg);
  static const SizedBox horizontalSpaceXL = SizedBox(width: xl);
  static const SizedBox horizontalSpaceXXL = SizedBox(width: xxl);

  // Dynamic spacer widgets
  static SizedBox vSpace(double height) => SizedBox(height: height);
  static SizedBox hSpace(double width) => SizedBox(width: width);
}