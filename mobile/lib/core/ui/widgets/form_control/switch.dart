import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart'; // 👈 thêm dòng này

/// Switch field
class AppSwitchField extends StatelessWidget {
  final String name;
  final String label;
  final String? subtitle;
  final bool initialValue;
  final bool enabled;
  final void Function(bool?)? onChanged;

  const AppSwitchField({
    Key? key,
    required this.name,
    required this.label,
    this.subtitle,
    this.initialValue = false,
    this.enabled = true,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FormBuilderSwitch(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      decoration: const InputDecoration(
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
      ),
      title: Text(label, style: AppTextStyles.bodyMedium),
      subtitle: subtitle != null
          ? Text(subtitle!, style: AppTextStyles.caption.grey)
          : null,
      activeColor: AppColors.primary,
      controlAffinity: ListTileControlAffinity.trailing,
      contentPadding: EdgeInsets.zero,
      onChanged: onChanged,
    );
  }
}
