
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

class AppDivider extends StatelessWidget {
  final String? text;
  final double thickness;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  const AppDivider({
    Key? key,
    this.text,
    this.thickness = 1,
    this.color,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (text == null) {
      return Divider(color: color ?? AppColors.divider, thickness: thickness);
    }

    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: color ?? AppColors.divider,
              thickness: thickness,
            ),
          ),
          Padding(
            padding: AppSpacing.paddingHorizontalMD,
            child: Text(text!, style: AppTextStyles.caption.grey),
          ),
          Expanded(
            child: Divider(
              color: color ?? AppColors.divider,
              thickness: thickness,
            ),
          ),
        ],
      ),
    );
  }
}