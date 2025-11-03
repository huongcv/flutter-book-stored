import 'package:flutter/material.dart';
import 'app_colors.dart';

/// App border styles and radius
/// Consistent border styles throughout the application
class AppBorders {
  // Private constructor to prevent instantiation
  AppBorders._();
  // Border radius values
  static const double radiusNone = 0.0;
  static const double radiusXS = 2.0;
  static const double radiusSM = 4.0;
  static const double radiusMD = 8.0;
  static const double radiusLG = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusXXL = 24.0;
  static const double radiusRound = 9999.0;

  // BorderRadius objects
  static const BorderRadius none = BorderRadius.zero;
  static const BorderRadius xs = BorderRadius.all(Radius.circular(radiusXS));
  static const BorderRadius sm = BorderRadius.all(Radius.circular(radiusSM));
  static const BorderRadius md = BorderRadius.all(Radius.circular(radiusMD));
  static const BorderRadius lg = BorderRadius.all(Radius.circular(radiusLG));
  static const BorderRadius xl = BorderRadius.all(Radius.circular(radiusXL));
  static const BorderRadius xxl = BorderRadius.all(Radius.circular(radiusXXL));
  static const BorderRadius round = BorderRadius.all(Radius.circular(radiusRound));

  // Specific corner radius
  static const BorderRadius topSM = BorderRadius.vertical(top: Radius.circular(radiusSM));
  static const BorderRadius topMD = BorderRadius.vertical(top: Radius.circular(radiusMD));
  static const BorderRadius topLG = BorderRadius.vertical(top: Radius.circular(radiusLG));
  static const BorderRadius topXL = BorderRadius.vertical(top: Radius.circular(radiusXL));

  static const BorderRadius bottomSM = BorderRadius.vertical(bottom: Radius.circular(radiusSM));
  static const BorderRadius bottomMD = BorderRadius.vertical(bottom: Radius.circular(radiusMD));
  static const BorderRadius bottomLG = BorderRadius.vertical(bottom: Radius.circular(radiusLG));
  static const BorderRadius bottomXL = BorderRadius.vertical(bottom: Radius.circular(radiusXL));

  static const BorderRadius leftSM = BorderRadius.horizontal(left: Radius.circular(radiusSM));
  static const BorderRadius leftMD = BorderRadius.horizontal(left: Radius.circular(radiusMD));
  static const BorderRadius leftLG = BorderRadius.horizontal(left: Radius.circular(radiusLG));
  static const BorderRadius leftXL = BorderRadius.horizontal(left: Radius.circular(radiusXL));

  static const BorderRadius rightSM = BorderRadius.horizontal(right: Radius.circular(radiusSM));
  static const BorderRadius rightMD = BorderRadius.horizontal(right: Radius.circular(radiusMD));
  static const BorderRadius rightLG = BorderRadius.horizontal(right: Radius.circular(radiusLG));
  static const BorderRadius rightXL = BorderRadius.horizontal(right: Radius.circular(radiusXL));

  // Border width values
  static const double widthNone = 0.0;
  static const double widthThin = 0.5;
  static const double widthLight = 1.0;
  static const double widthRegular = 1.5;
  static const double widthMedium = 2.0;
  static const double widthBold = 3.0;
  static const double widthExtraBold = 4.0;

  // Border styles
  static const Border borderNone = Border();

  static const Border borderThin = Border(
    top: BorderSide(color: AppColors.divider, width: widthThin),
    right: BorderSide(color: AppColors.divider, width: widthThin),
    bottom: BorderSide(color: AppColors.divider, width: widthThin),
    left: BorderSide(color: AppColors.divider, width: widthThin),
  );

  static const Border borderLight = Border(
    top: BorderSide(color: AppColors.divider, width: widthLight),
    right: BorderSide(color: AppColors.divider, width: widthLight),
    bottom: BorderSide(color: AppColors.divider, width: widthLight),
    left: BorderSide(color: AppColors.divider, width: widthLight),
  );

  static const Border borderRegular = Border(
    top: BorderSide(color: AppColors.divider, width: widthRegular),
    right: BorderSide(color: AppColors.divider, width: widthRegular),
    bottom: BorderSide(color: AppColors.divider, width: widthRegular),
    left: BorderSide(color: AppColors.divider, width: widthRegular),
  );

  static const Border borderMedium = Border(
    top: BorderSide(color: AppColors.divider, width: widthMedium),
    right: BorderSide(color: AppColors.divider, width: widthMedium),
    bottom: BorderSide(color: AppColors.divider, width: widthMedium),
    left: BorderSide(color: AppColors.divider, width: widthMedium),
  );

  // BorderSide objects
  static const BorderSide sideNone = BorderSide.none;
  static const BorderSide sideThin = BorderSide(color: AppColors.divider, width: widthThin);
  static const BorderSide sideLight = BorderSide(color: AppColors.divider, width: widthLight);
  static const BorderSide sideRegular = BorderSide(color: AppColors.divider, width: widthRegular);
  static const BorderSide sideMedium = BorderSide(color: AppColors.divider, width: widthMedium);
  static const BorderSide sideBold = BorderSide(color: AppColors.divider, width: widthBold);

  // Colored border sides
  static const BorderSide sidePrimary = BorderSide(color: AppColors.primary, width: widthRegular);
  static const BorderSide sideSecondary = BorderSide(color: AppColors.secondary, width: widthRegular);
  static const BorderSide sideError = BorderSide(color: AppColors.error, width: widthRegular);
  static const BorderSide sideSuccess = BorderSide(color: AppColors.success, width: widthRegular);
  static const BorderSide sideWarning = BorderSide(color: AppColors.warning, width: widthRegular);
  static const BorderSide sideInfo = BorderSide(color: AppColors.info, width: widthRegular);

  // Input borders
  static final OutlineInputBorder inputBorderNone = OutlineInputBorder(
    borderRadius: md,
    borderSide: BorderSide.none,
  );

  static final OutlineInputBorder inputBorderDefault = OutlineInputBorder(
    borderRadius: md,
    borderSide: sideLight,
  );

  static final OutlineInputBorder inputBorderFocused = OutlineInputBorder(
    borderRadius: md,
    borderSide: sidePrimary.copyWith(width: widthMedium),
  );

  static final OutlineInputBorder inputBorderError = OutlineInputBorder(
    borderRadius: md,
    borderSide: sideError,
  );

  static final OutlineInputBorder inputBorderSuccess = OutlineInputBorder(
    borderRadius: md,
    borderSide: sideSuccess,
  );

  static final OutlineInputBorder inputBorderDisabled = OutlineInputBorder(
    borderRadius: md,
    borderSide: sideLight.copyWith(color: AppColors.divider.withOpacity(0.5)),
  );

  // Underline input borders
  static const UnderlineInputBorder underlineBorderDefault = UnderlineInputBorder(
    borderSide: sideLight,
  );

  static const UnderlineInputBorder underlineBorderFocused = UnderlineInputBorder(
    borderSide: sidePrimary,
  );

  static const UnderlineInputBorder underlineBorderError = UnderlineInputBorder(
    borderSide: sideError,
  );

  // Shape borders
  static final RoundedRectangleBorder roundedSM = RoundedRectangleBorder(
    borderRadius: sm,
  );

  static final RoundedRectangleBorder roundedMD = RoundedRectangleBorder(
    borderRadius: md,
  );

  static final RoundedRectangleBorder roundedLG = RoundedRectangleBorder(
    borderRadius: lg,
  );

  static final RoundedRectangleBorder roundedXL = RoundedRectangleBorder(
    borderRadius: xl,
  );

  static const StadiumBorder stadium = StadiumBorder();
  static const CircleBorder circle = CircleBorder();

  // Helper methods
  static BorderRadius radius(double value) {
    return BorderRadius.circular(value);
  }

  static BorderRadius radiusOnly({
    double topLeft = 0,
    double topRight = 0,
    double bottomLeft = 0,
    double bottomRight = 0,
  }) {
    return BorderRadius.only(
      topLeft: Radius.circular(topLeft),
      topRight: Radius.circular(topRight),
      bottomLeft: Radius.circular(bottomLeft),
      bottomRight: Radius.circular(bottomRight),
    );
  }

  static Border all({
    Color color = AppColors.divider,
    double width = widthLight,
    BorderStyle style = BorderStyle.solid,
  }) {
    return Border.all(
      color: color,
      width: width,
      style: style,
    );
  }

  static Border symmetric({
    BorderSide vertical = BorderSide.none,
    BorderSide horizontal = BorderSide.none,
  }) {
    return Border(
      top: horizontal,
      bottom: horizontal,
      left: vertical,
      right: vertical,
    );
  }

  static Border only({
    BorderSide top = BorderSide.none,
    BorderSide right = BorderSide.none,
    BorderSide bottom = BorderSide.none,
    BorderSide left = BorderSide.none,
  }) {
    return Border(
      top: top,
      right: right,
      bottom: bottom,
      left: left,
    );
  }

  static BoxDecoration boxDecoration({
    Color? color,
    BorderRadius? borderRadius,
    Border? border,
    List<BoxShadow>? boxShadow,
    Gradient? gradient,
    BoxShape shape = BoxShape.rectangle,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: shape == BoxShape.rectangle ? borderRadius : null,
      border: border,
      boxShadow: boxShadow,
      gradient: gradient,
      shape: shape,
    );
  }

  // Commonly used decorations
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: AppColors.surfaceLight,
    borderRadius: md,
    border: borderLight,
  );

  static BoxDecoration get inputDecoration => BoxDecoration(
    color: AppColors.greyLight.withOpacity(0.1),
    borderRadius: md,
    border: borderLight,
  );

  static BoxDecoration get buttonDecoration => BoxDecoration(
    color: AppColors.primary,
    borderRadius: md,
  );

  static BoxDecoration get outlinedButtonDecoration => BoxDecoration(
    borderRadius: md,
    border: all(color: AppColors.primary, width: widthRegular),
  );
}