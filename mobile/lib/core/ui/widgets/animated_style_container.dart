import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_borders.dart';
import '../theme/app_shadows.dart';

/// Animated container with predefined style transitions
class AnimatedStyleContainer extends StatelessWidget {
  final Widget? child;
  final Duration duration;
  final Curve curve;

  // Dimensions
  final double? width;
  final double? height;
  final BoxConstraints? constraints;

  // Styling
  final Color? color;
  final Gradient? gradient;
  final BorderRadius? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final BoxShape shape;

  // Padding and margin
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  // Alignment
  final AlignmentGeometry? alignment;

  // Transform
  final Matrix4? transform;
  final AlignmentGeometry? transformAlignment;

  // Callbacks
  final VoidCallback? onEnd;

  // Predefined styles
  final bool isHovered;
  final bool isPressed;
  final bool isSelected;
  final bool isDisabled;
  final AnimatedContainerStyle? style;

  const AnimatedStyleContainer({
    Key? key,
    this.child,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
    this.width,
    this.height,
    this.constraints,
    this.color,
    this.gradient,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.shape = BoxShape.rectangle,
    this.padding,
    this.margin,
    this.alignment,
    this.transform,
    this.transformAlignment,
    this.onEnd,
    this.isHovered = false,
    this.isPressed = false,
    this.isSelected = false,
    this.isDisabled = false,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = _getEffectiveStyle();

    return AnimatedContainer(
      duration: duration,
      curve: curve,
      width: effectiveStyle.width ?? width,
      height: effectiveStyle.height ?? height,
      constraints: effectiveStyle.constraints ?? constraints,
      decoration: BoxDecoration(
        color: effectiveStyle.color ?? color,
        gradient: effectiveStyle.gradient ?? gradient,
        borderRadius: shape == BoxShape.rectangle
            ? (effectiveStyle.borderRadius ?? borderRadius)
            : null,
        border: effectiveStyle.border ?? border,
        boxShadow: effectiveStyle.boxShadow ?? boxShadow,
        shape: shape,
      ),
      padding: effectiveStyle.padding ?? padding,
      margin: effectiveStyle.margin ?? margin,
      alignment: effectiveStyle.alignment ?? alignment,
      transform: effectiveStyle.transform ?? transform,
      transformAlignment: transformAlignment,
      onEnd: onEnd,
      child: child,
    );
  }

  AnimatedContainerStyle _getEffectiveStyle() {
    if (style != null) return style!;

    if (isDisabled) {
      return AnimatedContainerStyle.disabled();
    } else if (isPressed) {
      return AnimatedContainerStyle.pressed();
    } else if (isSelected) {
      return AnimatedContainerStyle.selected();
    } else if (isHovered) {
      return AnimatedContainerStyle.hovered();
    } else {
      return const AnimatedContainerStyle();
    }
  }
}

/// Style configuration for AnimatedStyleContainer
class AnimatedContainerStyle {
  final double? width;
  final double? height;
  final BoxConstraints? constraints;
  final Color? color;
  final Gradient? gradient;
  final BorderRadius? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;
  final Matrix4? transform;

  const AnimatedContainerStyle({
    this.width,
    this.height,
    this.constraints,
    this.color,
    this.gradient,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.padding,
    this.margin,
    this.alignment,
    this.transform,
  });

  // Predefined styles
  factory AnimatedContainerStyle.hovered() {
    return AnimatedContainerStyle(
      color: AppColors.primary.withOpacity(0.1),
      boxShadow: AppShadows.lg,
      transform: Matrix4.identity()..scale(1.02),
    );
  }

  factory AnimatedContainerStyle.pressed() {
    return AnimatedContainerStyle(
      color: AppColors.primary.withOpacity(0.2),
      boxShadow: AppShadows.sm,
      transform: Matrix4.identity()..scale(0.98),
    );
  }

  factory AnimatedContainerStyle.selected() {
    return AnimatedContainerStyle(
      color: AppColors.primary.withOpacity(0.15),
      border: AppBorders.all(color: AppColors.primary, width: 2),
      boxShadow: AppShadows.md,
    );
  }

  factory AnimatedContainerStyle.disabled() {
    return AnimatedContainerStyle(
      color: AppColors.grey.withOpacity(0.1),
      boxShadow: AppShadows.none,
    );
  }

  factory AnimatedContainerStyle.elevated() {
    return const AnimatedContainerStyle(boxShadow: AppShadows.lg);
  }

  AnimatedContainerStyle copyWith({
    double? width,
    double? height,
    BoxConstraints? constraints,
    Color? color,
    Gradient? gradient,
    BorderRadius? borderRadius,
    Border? border,
    List<BoxShadow>? boxShadow,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    AlignmentGeometry? alignment,
    Matrix4? transform,
  }) {
    return AnimatedContainerStyle(
      width: width ?? this.width,
      height: height ?? this.height,
      constraints: constraints ?? this.constraints,
      color: color ?? this.color,
      gradient: gradient ?? this.gradient,
      borderRadius: borderRadius ?? this.borderRadius,
      border: border ?? this.border,
      boxShadow: boxShadow ?? this.boxShadow,
      padding: padding ?? this.padding,
      margin: margin ?? this.margin,
      alignment: alignment ?? this.alignment,
      transform: transform ?? this.transform,
    );
  }
}

/// Interactive animated container that responds to user interaction
class InteractiveAnimatedContainer extends StatefulWidget {
  final Widget? child;
  final Duration duration;
  final Curve curve;
  final double? width;
  final double? height;
  final Color? color;
  final Color? hoverColor;
  final Color? pressedColor;
  final BorderRadius? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final List<BoxShadow>? hoverShadow;
  final List<BoxShadow>? pressedShadow;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enableHover;
  final bool enablePress;
  final double? hoverScale;
  final double? pressScale;

  const InteractiveAnimatedContainer({
    Key? key,
    this.child,
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOut,
    this.width,
    this.height,
    this.color,
    this.hoverColor,
    this.pressedColor,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.hoverShadow,
    this.pressedShadow,
    this.padding,
    this.margin,
    this.onTap,
    this.onLongPress,
    this.enableHover = true,
    this.enablePress = true,
    this.hoverScale = 1.02,
    this.pressScale = 0.98,
  }) : super(key: key);

  @override
  State<InteractiveAnimatedContainer> createState() =>
      _InteractiveAnimatedContainerState();
}

class _InteractiveAnimatedContainerState
    extends State<InteractiveAnimatedContainer> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    Color? effectiveColor = widget.color;
    List<BoxShadow>? effectiveShadow = widget.boxShadow;
    double scale = 1.0;

    if (_isPressed && widget.enablePress) {
      effectiveColor = widget.pressedColor ?? widget.color?.withOpacity(0.8);
      effectiveShadow = widget.pressedShadow ?? AppShadows.sm;
      scale = widget.pressScale ?? 0.98;
    } else if (_isHovered && widget.enableHover) {
      effectiveColor = widget.hoverColor ?? widget.color?.withOpacity(0.9);
      effectiveShadow = widget.hoverShadow ?? AppShadows.lg;
      scale = widget.hoverScale ?? 1.02;
    }

    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: widget.enablePress
          ? (_) => setState(() => _isPressed = true)
          : null,
      onTapUp: widget.enablePress
          ? (_) => setState(() => _isPressed = false)
          : null,
      onTapCancel: widget.enablePress
          ? () => setState(() => _isPressed = false)
          : null,
      child: MouseRegion(
        onEnter: widget.enableHover
            ? (_) => setState(() => _isHovered = true)
            : null,
        onExit: widget.enableHover
            ? (_) => setState(() => _isHovered = false)
            : null,
        cursor: widget.onTap != null
            ? SystemMouseCursors.click
            : MouseCursor.defer,
        child: AnimatedContainer(
          duration: widget.duration,
          curve: widget.curve,
          width: widget.width,
          height: widget.height,
          padding: widget.padding,
          margin: widget.margin,
          transform: Matrix4.identity()..scale(scale),
          transformAlignment: Alignment.center,
          decoration: BoxDecoration(
            color: effectiveColor,
            borderRadius: widget.borderRadius,
            border: widget.border,
            boxShadow: effectiveShadow,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Animated card with hover effects
class AnimatedCard extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final Color? color;
  final double? elevation;
  final double? hoverElevation;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final bool enableHover;

  const AnimatedCard({
    Key? key,
    required this.child,
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOut,
    this.color,
    this.elevation = 2,
    this.hoverElevation = 8,
    this.borderRadius,
    this.padding,
    this.margin,
    this.onTap,
    this.enableHover = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InteractiveAnimatedContainer(
      duration: duration,
      curve: curve,
      color: color ?? Theme.of(context).cardColor,
      borderRadius: borderRadius ?? AppBorders.md,
      boxShadow: AppShadows.elevation(elevation ?? 2),
      hoverShadow: enableHover
          ? AppShadows.elevation(hoverElevation ?? 8)
          : null,
      padding: padding ?? const EdgeInsets.all(16),
      margin: margin,
      onTap: onTap,
      enableHover: enableHover,
      enablePress: onTap != null,
      child: child,
    );
  }
}
