import 'package:flutter/material.dart';
import '../../../core/ui/ui.dart';

// ============================================================================
// PRIMARY BUTTONS
// ============================================================================

/// Primary button with loading state
class AppPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final Widget? customIcon;
  final double? width;
  final double height;
  final Color? backgroundColor;
  final Color? textColor;
  final ButtonSize size;
  final bool fullWidth;

  const AppPrimaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.customIcon,
    this.width,
    this.height = 52,
    this.backgroundColor,
    this.textColor,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final buttonHeight = _getButtonHeight();
    final horizontalPadding = _getHorizontalPadding();
    final fontSize = _getFontSize();
    final iconSize = _getIconSize();

    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: buttonHeight,
      child: InteractiveAnimatedContainer(
        duration: const Duration(milliseconds: 200),
        color: isDisabled
            ? AppColors.greyLight
            : backgroundColor ?? AppColors.primary,
        hoverColor: isDisabled
            ? AppColors.greyLight
            : (backgroundColor?.withOpacity(0.9) ?? AppColors.primaryDark),
        pressedColor: isDisabled
            ? AppColors.greyLight
            : (backgroundColor?.withOpacity(0.8) ??
            AppColors.primaryDark.withOpacity(0.9)),
        borderRadius: AppBorders.md,
        onTap: isDisabled || isLoading ? null : onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Center(
            child: isLoading
                ? SizedBox(
              height: iconSize,
              width: iconSize,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: textColor ?? AppColors.white,
              ),
            )
                : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (customIcon != null) ...[
                  customIcon!,
                  SizedBox(width: AppSpacing.sm),
                ] else if (icon != null) ...[
                  Icon(
                    icon,
                    size: iconSize,
                    color: isDisabled
                        ? AppColors.textDisabled
                        : textColor ?? AppColors.white,
                  ),
                  SizedBox(width: AppSpacing.sm),
                ],
                Flexible(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: AppTextStyles.semiBold,
                      color: isDisabled
                          ? AppColors.textDisabled
                          : textColor ?? AppColors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _getButtonHeight() {
    switch (size) {
      case ButtonSize.small:
        return 36;
      case ButtonSize.medium:
        return height;
      case ButtonSize.large:
        return 60;
    }
  }

  double _getHorizontalPadding() {
    switch (size) {
      case ButtonSize.small:
        return AppSpacing.md;
      case ButtonSize.medium:
        return AppSpacing.lg;
      case ButtonSize.large:
        return AppSpacing.xl;
    }
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.large:
        return 18;
    }
  }

  double _getIconSize() {
    switch (size) {
      case ButtonSize.small:
        return 16;
      case ButtonSize.medium:
        return 20;
      case ButtonSize.large:
        return 24;
    }
  }
}

// ============================================================================
// SECONDARY BUTTONS
// ============================================================================

/// Outlined button with hover effects
class AppOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final Widget? icon;
  final double? width;
  final double height;
  final Color? borderColor;
  final Color? textColor;
  final ButtonSize size;
  final bool fullWidth;

  const AppOutlinedButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height = 52,
    this.borderColor,
    this.textColor,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final buttonHeight = _getButtonHeight();
    final horizontalPadding = _getHorizontalPadding();
    final fontSize = _getFontSize();
    final iconSize = _getIconSize();

    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: buttonHeight,
      child: InteractiveAnimatedContainer(
        duration: const Duration(milliseconds: 200),
        color: AppColors.white,
        hoverColor: isDisabled
            ? AppColors.white
            : (borderColor ?? AppColors.primary).withOpacity(0.1),
        pressedColor: isDisabled
            ? AppColors.white
            : (borderColor ?? AppColors.primary).withOpacity(0.2),
        borderRadius: AppBorders.md,
        border: AppBorders.all(
          color: isDisabled
              ? AppColors.divider
              : borderColor ?? AppColors.primary,
          width: AppBorders.widthLight,
        ),
        onTap: isDisabled || isLoading ? null : onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Center(
            child: isLoading
                ? SizedBox(
              height: iconSize,
              width: iconSize,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: textColor ?? AppColors.primary,
              ),
            )
                : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  icon!,
                  SizedBox(width: AppSpacing.sm),
                ],
                Flexible(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: AppTextStyles.medium,
                      color: isDisabled
                          ? AppColors.textDisabled
                          : textColor ?? AppColors.primary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _getButtonHeight() {
    switch (size) {
      case ButtonSize.small:
        return 36;
      case ButtonSize.medium:
        return height;
      case ButtonSize.large:
        return 60;
    }
  }

  double _getHorizontalPadding() {
    switch (size) {
      case ButtonSize.small:
        return AppSpacing.md;
      case ButtonSize.medium:
        return AppSpacing.lg;
      case ButtonSize.large:
        return AppSpacing.xl;
    }
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.large:
        return 18;
    }
  }

  double _getIconSize() {
    switch (size) {
      case ButtonSize.small:
        return 16;
      case ButtonSize.medium:
        return 20;
      case ButtonSize.large:
        return 24;
    }
  }
}

// ============================================================================
// TEXT BUTTONS
// ============================================================================

/// Text button with minimal styling
class AppTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? textColor;
  final TextStyle? style;
  final IconData? icon;
  final Widget? customIcon;
  final bool isDisabled;
  final ButtonSize size;

  const AppTextButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.textColor,
    this.style,
    this.icon,
    this.customIcon,
    this.isDisabled = false,
    this.size = ButtonSize.medium,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fontSize = _getFontSize();
    final iconSize = _getIconSize();

    return TextButton(
      onPressed: isDisabled ? null : onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (customIcon != null) ...[
            customIcon!,
            SizedBox(width: AppSpacing.xs),
          ] else if (icon != null) ...[
            Icon(
              icon,
              size: iconSize,
              color: isDisabled
                  ? AppColors.textDisabled
                  : textColor ?? AppColors.primary,
            ),
            SizedBox(width: AppSpacing.xs),
          ],
          Text(
            text,
            style: style ??
                TextStyle(
                  fontSize: fontSize,
                  color: isDisabled
                      ? AppColors.textDisabled
                      : textColor ?? AppColors.primary,
                  fontWeight: AppTextStyles.medium,
                ),
          ),
        ],
      ),
    );
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.large:
        return 18;
    }
  }

  double _getIconSize() {
    switch (size) {
      case ButtonSize.small:
        return 16;
      case ButtonSize.medium:
        return 18;
      case ButtonSize.large:
        return 20;
    }
  }
}

// ============================================================================
// ICON BUTTONS
// ============================================================================

/// Icon button with background
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;
  final double iconSize;
  final bool isDisabled;
  final String? tooltip;
  final bool showBorder;

  const AppIconButton({
    Key? key,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size = 40,
    this.iconSize = 20,
    this.isDisabled = false,
    this.tooltip,
    this.showBorder = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget button = InteractiveAnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size,
      height: size,
      color: isDisabled
          ? AppColors.greyLight
          : backgroundColor ?? AppColors.primary.withOpacity(0.1),
      hoverColor: isDisabled
          ? AppColors.greyLight
          : (backgroundColor ?? AppColors.primary).withOpacity(0.2),
      pressedColor: isDisabled
          ? AppColors.greyLight
          : (backgroundColor ?? AppColors.primary).withOpacity(0.3),
      borderRadius: BorderRadius.circular(size / 2),
      border: showBorder
          ? AppBorders.all(
        color: AppColors.divider,
        width: AppBorders.widthLight,
      )
          : null,
      onTap: isDisabled ? null : onPressed,
      child: Center(
        child: Icon(
          icon,
          size: iconSize,
          color: isDisabled
              ? AppColors.textDisabled
              : iconColor ?? AppColors.primary,
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(
        message: tooltip!,
        child: button,
      );
    }

    return button;
  }
}

// ============================================================================
// FLOATING ACTION BUTTON
// ============================================================================

/// Custom FAB
class AppFAB extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String? label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool isExtended;
  final bool mini;
  final String? heroTag;

  const AppFAB({
    Key? key,
    required this.icon,
    required this.onPressed,
    this.label,
    this.backgroundColor,
    this.foregroundColor,
    this.isExtended = false,
    this.mini = false,
    this.heroTag,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isExtended && label != null) {
      return FloatingActionButton.extended(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label!),
        backgroundColor: backgroundColor ?? AppColors.primary,
        foregroundColor: foregroundColor ?? AppColors.white,
        heroTag: heroTag,
      );
    }

    return FloatingActionButton(
      onPressed: onPressed,
      mini: mini,
      backgroundColor: backgroundColor ?? AppColors.primary,
      foregroundColor: foregroundColor ?? AppColors.white,
      heroTag: heroTag,
      child: Icon(icon, size: mini ? 20 : 24),
    );
  }
}

// ============================================================================
// SPECIAL BUTTONS
// ============================================================================

/// Social login button
class AppSocialButton extends StatelessWidget {
  final SocialPlatform platform;
  final VoidCallback? onPressed;
  final String? customText;
  final bool isLoading;
  final ButtonSize size;
  final bool fullWidth;

  const AppSocialButton({
    Key? key,
    required this.platform,
    required this.onPressed,
    this.customText,
    this.isLoading = false,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final platformConfig = _getPlatformConfig();

    return AppOutlinedButton(
      text: customText ?? platformConfig.text,
      onPressed: onPressed,
      isLoading: isLoading,
      size: size,
      fullWidth: fullWidth,
      borderColor: platformConfig.borderColor,
      textColor: platformConfig.textColor,
      icon: Icon(
        platformConfig.icon,
        color: platformConfig.iconColor,
        size: 20,
      ),
    );
  }

  _SocialPlatformConfig _getPlatformConfig() {
    switch (platform) {
      case SocialPlatform.google:
        return _SocialPlatformConfig(
          text: 'Continue with Google',
          icon: Icons.g_mobiledata,
          iconColor: const Color(0xFF4285F4),
          textColor: AppColors.textPrimary,
          borderColor: AppColors.divider,
        );
      case SocialPlatform.apple:
        return _SocialPlatformConfig(
          text: 'Continue with Apple',
          icon: Icons.apple,
          iconColor: AppColors.black,
          textColor: AppColors.textPrimary,
          borderColor: AppColors.divider,
        );
      case SocialPlatform.facebook:
        return _SocialPlatformConfig(
          text: 'Continue with Facebook',
          icon: Icons.facebook,
          iconColor: const Color(0xFF1877F2),
          textColor: AppColors.textPrimary,
          borderColor: AppColors.divider,
        );
      case SocialPlatform.twitter:
        return _SocialPlatformConfig(
          text: 'Continue with Twitter',
          icon: Icons.alternate_email,
          iconColor: const Color(0xFF1DA1F2),
          textColor: AppColors.textPrimary,
          borderColor: AppColors.divider,
        );
      case SocialPlatform.github:
        return _SocialPlatformConfig(
          text: 'Continue with GitHub',
          icon: Icons.code,
          iconColor: AppColors.black,
          textColor: AppColors.textPrimary,
          borderColor: AppColors.divider,
        );
    }
  }
}

/// Gradient button
class AppGradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Gradient gradient;
  final IconData? icon;
  final bool isLoading;
  final bool isDisabled;
  final ButtonSize size;
  final bool fullWidth;

  const AppGradientButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.gradient,
    this.icon,
    this.isLoading = false,
    this.isDisabled = false,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final buttonHeight = _getButtonHeight();

    return Container(
      width: fullWidth ? double.infinity : null,
      height: buttonHeight,
      decoration: BoxDecoration(
        gradient: isDisabled ? null : gradient,
        color: isDisabled ? AppColors.greyLight : null,
        borderRadius: AppBorders.md,
        boxShadow: isDisabled ? null : AppShadows.sm,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isDisabled || isLoading ? null : onPressed,
          borderRadius: AppBorders.md,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.white,
                ),
              )
                  : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20, color: AppColors.white),
                    SizedBox(width: AppSpacing.sm),
                  ],
                  Text(
                    text,
                    style: AppTextStyles.button.white.semiBold,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  double _getButtonHeight() {
    switch (size) {
      case ButtonSize.small:
        return 36;
      case ButtonSize.medium:
        return 52;
      case ButtonSize.large:
        return 60;
    }
  }
}

// ============================================================================
// BUTTON GROUPS
// ============================================================================

/// Button group for related actions
class AppButtonGroup extends StatelessWidget {
  final List<Widget> buttons;
  final Axis direction;
  final double spacing;
  final MainAxisAlignment alignment;

  const AppButtonGroup({
    Key? key,
    required this.buttons,
    this.direction = Axis.horizontal,
    this.spacing = 12,
    this.alignment = MainAxisAlignment.center,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (direction == Axis.horizontal) {
      return Row(
        mainAxisAlignment: alignment,
        children: _buildButtonsWithSpacing(),
      );
    } else {
      return Column(
        mainAxisAlignment: alignment,
        children: _buildButtonsWithSpacing(),
      );
    }
  }

  List<Widget> _buildButtonsWithSpacing() {
    final List<Widget> result = [];
    for (int i = 0; i < buttons.length; i++) {
      result.add(buttons[i]);
      if (i < buttons.length - 1) {
        result.add(SizedBox(
          width: direction == Axis.horizontal ? spacing : 0,
          height: direction == Axis.vertical ? spacing : 0,
        ));
      }
    }
    return result;
  }
}

// ============================================================================
// ENUMS & CONFIGS
// ============================================================================

/// Button sizes
enum ButtonSize {
  small,
  medium,
  large,
}

/// Social platforms
enum SocialPlatform {
  google,
  apple,
  facebook,
  twitter,
  github,
}

/// Social platform configuration
class _SocialPlatformConfig {
  final String text;
  final IconData icon;
  final Color iconColor;
  final Color textColor;
  final Color borderColor;

  _SocialPlatformConfig({
    required this.text,
    required this.icon,
    required this.iconColor,
    required this.textColor,
    required this.borderColor,
  });
}