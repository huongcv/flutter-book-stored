import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

/// Checkbox field
class AppCheckbox extends StatelessWidget {
  final String name;
  final String label;
  final String? subtitle;
  final bool initialValue;
  final bool enabled;
  final bool isRequired;
  final ValueChanged<bool?>? onChanged;

  const AppCheckbox({
    Key? key,
    required this.name,
    required this.label,
    this.subtitle,
    this.initialValue = false,
    this.enabled = true,
    this.isRequired = false,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FormBuilderCheckbox(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      decoration: const InputDecoration(
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
      ),
      title: Row(
        children: [
          Expanded(child: Text(label, style: AppTextStyles.bodyMedium)),
          if (isRequired) Text(' *', style: AppTextStyles.bodyMedium.error),
        ],
      ),
      subtitle: subtitle != null
          ? Text(subtitle!, style: AppTextStyles.caption.grey)
          : null,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      activeColor: AppColors.primary,
      onChanged: onChanged,
      validator: isRequired
          ? FormBuilderValidators.equal(
              true,
              errorText: 'This field is required',
            )
          : null,
    );
  }
}
