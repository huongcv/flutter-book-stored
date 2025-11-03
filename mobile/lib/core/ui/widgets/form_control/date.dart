import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:intl/intl.dart';

import '../../theme/app_borders.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

class AppDateField extends StatelessWidget {
  final String name;
  final String label;
  final String? hintText;
  final bool enabled;
  final bool isRequired;
  final DateTime? initialValue;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final void Function(DateTime?)? onChanged;
  final InputType inputType;

  const AppDateField({
    Key? key,
    required this.name,
    required this.label,
    this.hintText,
    this.enabled = true,
    this.isRequired = false,
    this.initialValue,
    this.firstDate,
    this.lastDate,
    this.onChanged,
    this.inputType = InputType.date,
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
        FormBuilderDateTimePicker(
          name: name,
          enabled: enabled,
          initialValue: initialValue,
          inputType: inputType,
          format: DateFormat('dd/MM/yyyy'),
          // ✅ định dạng ngày tại đây
          decoration: InputDecoration(
            hintText: hintText ?? 'Select $label',
            hintStyle: AppTextStyles.bodyMedium.grey,
            filled: true,
            fillColor: enabled
                ? AppColors.greyLight.withOpacity(0.3)
                : AppColors.greyLight.withOpacity(0.1),
            prefixIcon: Icon(
              Icons.calendar_today,
              color: AppColors.grey,
              size: 20,
            ),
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
          firstDate: firstDate ?? DateTime(1900),
          lastDate: lastDate ?? DateTime(2100),
          onChanged: onChanged,
          validator: isRequired
              ? FormBuilderValidators.required(errorText: '$label is required')
              : null,
          style: AppTextStyles.bodyMedium,
        ),
      ],
    );
  }
}
