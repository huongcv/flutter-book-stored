import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';
import '../utils/responsive_utils.dart';

/// Responsive text widget that automatically adjusts font size based on screen size
class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final bool? softWrap;
  final TextOverflow? overflow;
  final double? textScaleFactor;
  final int? maxLines;
  final String? semanticsLabel;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;

  // Responsive scaling options
  final bool enableScaling;
  final double? minFontSize;
  final double? maxFontSize;
  final double? mobileScale;
  final double? tabletScale;
  final double? desktopScale;

  const ResponsiveText(
      this.text, {
        Key? key,
        this.style,
        this.textAlign,
        this.textDirection,
        this.softWrap,
        this.overflow,
        this.textScaleFactor,
        this.maxLines,
        this.semanticsLabel,
        this.textWidthBasis,
        this.textHeightBehavior,
        this.selectionColor,
        this.enableScaling = true,
        this.minFontSize,
        this.maxFontSize,
        this.mobileScale,
        this.tabletScale,
        this.desktopScale,
      }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!enableScaling) {
      return _buildText(context, style);
    }

    final responsiveStyle = _getResponsiveTextStyle(context);
    return _buildText(context, responsiveStyle);
  }

  Widget _buildText(BuildContext context, TextStyle? textStyle) {
    return Text(
      text,
      style: textStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      softWrap: softWrap,
      overflow: overflow,
      textScaleFactor: textScaleFactor,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,
    );
  }

  TextStyle? _getResponsiveTextStyle(BuildContext context) {
    if (style == null) return null;

    final baseFontSize = style!.fontSize ?? 14.0;
    final deviceType = ResponsiveUtils.getDeviceType(context);
    final screenWidth = MediaQuery.of(context).size.width;

    double scale = 1.0;

    // Apply custom scales if provided
    if (deviceType == DeviceType.mobile && mobileScale != null) {
      scale = mobileScale!;
    } else if (deviceType == DeviceType.tablet && tabletScale != null) {
      scale = tabletScale!;
    } else if (deviceType == DeviceType.desktop && desktopScale != null) {
      scale = desktopScale!;
    } else {
      // Default scaling based on device type
      switch (deviceType) {
        case DeviceType.mobile:
          if (screenWidth < 360) {
            scale = 0.85;
          } else if (screenWidth < 400) {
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
    }

    double responsiveFontSize = baseFontSize * scale;

    // Apply min and max constraints
    if (minFontSize != null && responsiveFontSize < minFontSize!) {
      responsiveFontSize = minFontSize!;
    }
    if (maxFontSize != null && responsiveFontSize > maxFontSize!) {
      responsiveFontSize = maxFontSize!;
    }

    return style!.copyWith(fontSize: responsiveFontSize);
  }

  // Static factory methods for common text styles
  static ResponsiveText display({
    required String text,
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return ResponsiveText(
      text,
      key: key,
      style: AppTextStyles.displayLarge.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static ResponsiveText headline({
    required String text,
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return ResponsiveText(
      text,
      key: key,
      style: AppTextStyles.headlineMedium.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static ResponsiveText title({
    required String text,
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return ResponsiveText(
      text,
      key: key,
      style: AppTextStyles.titleLarge.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static ResponsiveText body({
    required String text,
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return ResponsiveText(
      text,
      key: key,
      style: AppTextStyles.bodyMedium.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static ResponsiveText caption({
    required String text,
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return ResponsiveText(
      text,
      key: key,
      style: AppTextStyles.caption.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static ResponsiveText button({
    required String text,
    Key? key,
    TextAlign? textAlign,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return ResponsiveText(
      text,
      key: key,
      style: AppTextStyles.button.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
    );
  }
}

/// Auto-sizing text that fits within its bounds
class AutoSizeText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double minFontSize;
  final double maxFontSize;
  final double stepGranularity;
  final List<double>? presetFontSizes;
  final int maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final bool? softWrap;
  final String? semanticsLabel;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;

  const AutoSizeText(
      this.text, {
        Key? key,
        this.style,
        this.minFontSize = 12,
        this.maxFontSize = double.infinity,
        this.stepGranularity = 1,
        this.presetFontSizes,
        this.maxLines = 1,
        this.overflow,
        this.textAlign,
        this.textDirection,
        this.softWrap,
        this.semanticsLabel,
        this.textWidthBasis,
        this.textHeightBehavior,
      }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textStyle = style ?? DefaultTextStyle.of(context).style;
        final fontSize = _calculateFontSize(
          text: text,
          style: textStyle,
          maxWidth: constraints.maxWidth,
          maxHeight: constraints.maxHeight,
        );

        return Text(
          text,
          style: textStyle.copyWith(fontSize: fontSize),
          maxLines: maxLines,
          overflow: overflow,
          textAlign: textAlign,
          textDirection: textDirection,
          softWrap: softWrap,
          semanticsLabel: semanticsLabel,
          textWidthBasis: textWidthBasis,
          textHeightBehavior: textHeightBehavior,
        );
      },
    );
  }

  double _calculateFontSize({
    required String text,
    required TextStyle style,
    required double maxWidth,
    required double maxHeight,
  }) {
    final baseFontSize = style.fontSize ?? 14.0;
    double fontSize = baseFontSize.clamp(minFontSize, maxFontSize);

    if (presetFontSizes != null && presetFontSizes!.isNotEmpty) {
      // Use preset font sizes
      for (final size in presetFontSizes!.reversed) {
        if (size < minFontSize || size > maxFontSize) continue;

        if (_textFits(
          text: text,
          style: style.copyWith(fontSize: size),
          maxWidth: maxWidth,
          maxHeight: maxHeight,
        )) {
          return size;
        }
      }
      return minFontSize;
    } else {
      // Use step granularity
      while (fontSize > minFontSize) {
        if (_textFits(
          text: text,
          style: style.copyWith(fontSize: fontSize),
          maxWidth: maxWidth,
          maxHeight: maxHeight,
        )) {
          return fontSize;
        }
        fontSize -= stepGranularity;
      }
      return minFontSize;
    }
  }

  bool _textFits({
    required String text,
    required TextStyle style,
    required double maxWidth,
    required double maxHeight,
  }) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: maxLines,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

    return textPainter.size.width <= maxWidth &&
        textPainter.size.height <= maxHeight;
  }
}