import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../theme/app_borders.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

/// Dropdown field
class AppDropdownField<T> extends StatelessWidget {
  final String name;
  final String label;
  final String? hintText;
  final bool enabled;
  final bool isRequired;
  final T? initialValue;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?)? onChanged;
  final String? Function(T?)? validator;
  final Widget? prefixIcon;

  const AppDropdownField({
    Key? key,
    required this.name,
    required this.label,
    required this.items,
    this.hintText,
    this.enabled = true,
    this.isRequired = false,
    this.initialValue,
    this.onChanged,
    this.validator,
    this.prefixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: AppTextStyles.labelLarge.semiBold),
            if (isRequired)
              Text(' *', style: AppTextStyles.labelLarge.error.semiBold),
          ],
        ),
        AppSpacing.verticalSpaceSM,
        FormBuilderDropdown<T>(
          name: name,
          enabled: enabled,
          initialValue: initialValue,
          decoration: InputDecoration(
            hintText: hintText ?? 'Select $label',
            hintStyle: AppTextStyles.bodyMedium.grey,
            filled: true,
            fillColor: enabled
                ? AppColors.greyLight.withOpacity(0.3)
                : AppColors.greyLight.withOpacity(0.1),
            prefixIcon: prefixIcon,
            border: OutlineInputBorder(
              borderRadius: AppBorders.md,
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppBorders.md,
              borderSide: BorderSide(
                color: AppColors.divider,
                width: AppBorders.widthLight,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppBorders.md,
              borderSide: BorderSide(
                color: AppColors.primary,
                width: AppBorders.widthRegular,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: AppBorders.md,
              borderSide: BorderSide(
                color: AppColors.error,
                width: AppBorders.widthLight,
              ),
            ),
            contentPadding: AppSpacing.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 6,
            ),
            errorStyle: AppTextStyles.error,
          ),
          items: items,
          onChanged: onChanged,
          validator: validator ??
              (isRequired
                  ? FormBuilderValidators.required(
                  errorText: '$label is required')
                  : null),
          style: AppTextStyles.bodyMedium,
          dropdownColor: AppColors.white,
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.grey),
        ),
      ],
    );
  }
}