import 'dart:math';

import 'package:flutter/material.dart';

/// Device type enumeration
enum DeviceType {
  mobile,
  tablet,
  desktop,
}

/// Orientation helper
enum OrientationType {
  portrait,
  landscape,
}

/// Screen size breakpoints
class Breakpoints {
  // Width breakpoints
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 900;
  static const double desktopMinWidth = 900;

  // Common device widths
  static const double mobileSmall = 320;  // Small phones
  static const double mobileMedium = 375; // iPhone 6/7/8
  static const double mobileLarge = 414;  // iPhone 6+/7+/8+
  static const double mobileXLarge = 480; // Large phones

  static const double tabletSmall = 600;  // Small tablets
  static const double tabletMedium = 768; // iPad
  static const double tabletLarge = 834;  // iPad Pro 11"
  static const double tabletXLarge = 900; // Large tablets

  static const double desktopSmall = 900;  // Small desktop
  static const double desktopMedium = 1200; // Medium desktop
  static const double desktopLarge = 1440;  // Large desktop
  static const double desktopXLarge = 1920; // Full HD
  static const double desktop4K = 3840;     // 4K
}

/// Responsive utility functions
class ResponsiveUtils {
  // Private constructor to prevent instantiation
  ResponsiveUtils._();

  /// Get current device type based on screen width
  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width < Breakpoints.mobileMaxWidth) {
      return DeviceType.mobile;
    } else if (width < Breakpoints.tabletMaxWidth) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }

  /// Get current orientation type
  static OrientationType getOrientation(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    return orientation == Orientation.portrait
        ? OrientationType.portrait
        : OrientationType.landscape;
  }

  /// Check if device is mobile
  static bool isMobile(BuildContext context) {
    return getDeviceType(context) == DeviceType.mobile;
  }

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    return getDeviceType(context) == DeviceType.tablet;
  }

  /// Check if device is desktop
  static bool isDesktop(BuildContext context) {
    return getDeviceType(context) == DeviceType.desktop;
  }

  /// Check if device is in portrait mode
  static bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Check if device is in landscape mode
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Get screen width
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Get screen diagonal
  static double screenDiagonal(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return sqrt(size.width * size.width + size.height * size.height);
  }

  /// Get aspect ratio
  static double aspectRatio(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return size.width / size.height;
  }

  /// Get status bar height
  static double statusBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top;
  }

  /// Get navigation bar height
  static double navigationBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.bottom;
  }

  /// Get safe area padding
  static EdgeInsets safeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Get keyboard height
  static double keyboardHeight(BuildContext context) {
    return MediaQuery.of(context).viewInsets.bottom;
  }

  /// Check if keyboard is visible
  static bool isKeyboardVisible(BuildContext context) {
    return MediaQuery.of(context).viewInsets.bottom > 0;
  }

  /// Get responsive value based on device type
  static T responsiveValue<T>({
    required BuildContext context,
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    final deviceType = getDeviceType(context);

    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
    }
  }

  /// Get responsive value based on screen width
  static T responsiveByWidth<T>({
    required BuildContext context,
    required T defaultValue,
    T? small,
    T? medium,
    T? large,
    T? xLarge,
  }) {
    final width = screenWidth(context);

    if (width < Breakpoints.mobileSmall && small != null) {
      return small;
    } else if (width < Breakpoints.tabletSmall && medium != null) {
      return medium;
    } else if (width < Breakpoints.desktopMedium && large != null) {
      return large;
    } else if (width >= Breakpoints.desktopMedium && xLarge != null) {
      return xLarge;
    }

    return defaultValue;
  }

  /// Calculate responsive font size
  static double responsiveFontSize({
    required BuildContext context,
    required double baseSize,
    double? minSize,
    double? maxSize,
  }) {
    final width = screenWidth(context);
    final deviceType = getDeviceType(context);

    double scale = 1.0;

    switch (deviceType) {
      case DeviceType.mobile:
        if (width < 360) {
          scale = 0.85;
        } else if (width < 414) {
          scale = 0.95;
        }
        break;
      case DeviceType.tablet:
        scale = 1.1;
        break;
      case DeviceType.desktop:
        scale = 1.2;
        break;
    }

    double responsiveSize = baseSize * scale;

    if (minSize != null && responsiveSize < minSize) {
      responsiveSize = minSize;
    }
    if (maxSize != null && responsiveSize > maxSize) {
      responsiveSize = maxSize;
    }

    return responsiveSize;
  }

  /// Calculate responsive spacing
  static double responsiveSpacing({
    required BuildContext context,
    required double baseSpacing,
  }) {
    final deviceType = getDeviceType(context);

    switch (deviceType) {
      case DeviceType.mobile:
        return baseSpacing * 0.9;
      case DeviceType.tablet:
        return baseSpacing * 1.1;
      case DeviceType.desktop:
        return baseSpacing * 1.2;
    }
  }

  /// Get number of grid columns based on screen size
  static int gridColumns({
    required BuildContext context,
    int mobileColumns = 2,
    int tabletColumns = 3,
    int desktopColumns = 4,
  }) {
    return responsiveValue(
      context: context,
      mobile: mobileColumns,
      tablet: tabletColumns,
      desktop: desktopColumns,
    );
  }

  /// Get flex value for responsive layouts
  static int flexValue({
    required BuildContext context,
    int mobileFlex = 1,
    int tabletFlex = 2,
    int desktopFlex = 3,
  }) {
    return responsiveValue(
      context: context,
      mobile: mobileFlex,
      tablet: tabletFlex,
      desktop: desktopFlex,
    );
  }

  /// Calculate percentage width
  static double percentageWidth({
    required BuildContext context,
    required double percentage,
    double? maxWidth,
  }) {
    assert(percentage >= 0 && percentage <= 100, 'Percentage must be between 0 and 100');

    final width = screenWidth(context) * (percentage / 100);

    if (maxWidth != null && width > maxWidth) {
      return maxWidth;
    }

    return width;
  }

  /// Calculate percentage height
  static double percentageHeight({
    required BuildContext context,
    required double percentage,
    double? maxHeight,
  }) {
    assert(percentage >= 0 && percentage <= 100, 'Percentage must be between 0 and 100');

    final height = screenHeight(context) * (percentage / 100);

    if (maxHeight != null && height > maxHeight) {
      return maxHeight;
    }

    return height;
  }
}

/// Responsive builder widget
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceType deviceType) builder;
  final Widget? mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveBuilder({
    Key? key,
    required this.builder,
    this.mobile,
    this.tablet,
    this.desktop,
  }) : super(key: key);

  factory ResponsiveBuilder.simple({
    Key? key,
    required Widget mobile,
    Widget? tablet,
    Widget? desktop,
  }) {
    return ResponsiveBuilder(
      key: key,
      builder: (context, deviceType) {
        switch (deviceType) {
          case DeviceType.mobile:
            return mobile;
          case DeviceType.tablet:
            return tablet ?? mobile;
          case DeviceType.desktop:
            return desktop ?? tablet ?? mobile;
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);

    if (mobile != null || tablet != null || desktop != null) {
      switch (deviceType) {
        case DeviceType.mobile:
          return mobile ?? builder(context, deviceType);
        case DeviceType.tablet:
          return tablet ?? mobile ?? builder(context, deviceType);
        case DeviceType.desktop:
          return desktop ?? tablet ?? mobile ?? builder(context, deviceType);
      }
    }

    return builder(context, deviceType);
  }
}

/// Responsive visibility widget
class ResponsiveVisibility extends StatelessWidget {
  final Widget child;
  final bool hiddenOnMobile;
  final bool hiddenOnTablet;
  final bool hiddenOnDesktop;
  final bool visibleOnMobile;
  final bool visibleOnTablet;
  final bool visibleOnDesktop;
  final Widget? replacement;

  const ResponsiveVisibility({
    Key? key,
    required this.child,
    this.hiddenOnMobile = false,
    this.hiddenOnTablet = false,
    this.hiddenOnDesktop = false,
    this.visibleOnMobile = true,
    this.visibleOnTablet = true,
    this.visibleOnDesktop = true,
    this.replacement,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    bool isVisible = true;

    switch (deviceType) {
      case DeviceType.mobile:
        isVisible = !hiddenOnMobile && visibleOnMobile;
        break;
      case DeviceType.tablet:
        isVisible = !hiddenOnTablet && visibleOnTablet;
        break;
      case DeviceType.desktop:
        isVisible = !hiddenOnDesktop && visibleOnDesktop;
        break;
    }

    if (!isVisible) {
      return replacement ?? const SizedBox.shrink();
    }

    return child;
  }
}

/// Responsive padding widget
class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry mobilePadding;
  final EdgeInsetsGeometry? tabletPadding;
  final EdgeInsetsGeometry? desktopPadding;

  const ResponsivePadding({
    super.key,
    required this.child,
    required this.mobilePadding,
    this.tabletPadding,
    this.desktopPadding,
  });

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveUtils.responsiveValue(
      context: context,
      mobile: mobilePadding,
      tablet: tabletPadding,
      desktop: desktopPadding,
    );

    return Padding(
      padding: padding,
      child: child,
    );
  }
}