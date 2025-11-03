import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../ui.dart';

// ============================================================================
// TEXT INPUT FIELDS
// ============================================================================

/// Custom styled text form field for the app
class AppFormField extends StatelessWidget {
  final String name;
  final String label;
  final String? hintText;
  final bool enabled;
  final bool readOnly;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final void Function(String?)? onSubmitted;
  final void Function(String?)? onChanged;
  final void Function()? onTap;
  final String? initialValue;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final bool showCounter;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final bool isRequired;
  final String? helperText;

  const AppFormField({
    Key? key,
    required this.name,
    required this.label,
    this.hintText,
    this.enabled = true,
    this.readOnly = false,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.autovalidateMode,
    this.onSubmitted,
    this.onChanged,
    this.onTap,
    this.initialValue,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.showCounter = false,
    this.focusNode,
    this.controller,
    this.isRequired = false,
    this.helperText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(),
        AppSpacing.verticalSpaceSM,
        FormBuilderTextField(
          name: name,
          enabled: enabled,
          readOnly: readOnly,
          controller: controller,
          focusNode: focusNode,
          initialValue: initialValue,
          style: AppTextStyles.bodyMedium,
          maxLines: maxLines,
          minLines: minLines,
          maxLength: maxLength,
          inputFormatters: inputFormatters,
          textCapitalization: textCapitalization,
          decoration: _buildDecoration(),
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          validator: validator,
          autovalidateMode: autovalidateMode,
          onSubmitted: onSubmitted,
          onChanged: onChanged,
          onTap: onTap,
        ),
      ],
    );
  }

  Widget _buildLabel() {
    return Row(
      children: [
        Text(label, style: AppTextStyles.labelLarge.semiBold),
        if (isRequired)
          Text(' *', style: AppTextStyles.labelLarge.error.semiBold),
      ],
    );
  }

  InputDecoration _buildDecoration() {
    return InputDecoration(
      hintText: hintText,
      hintStyle: AppTextStyles.bodyMedium.grey,
      helperText: helperText,
      helperStyle: AppTextStyles.caption,
      filled: true,
      fillColor: enabled
          ? AppColors.greyLight.withOpacity(0.3)
          : AppColors.greyLight.withOpacity(0.1),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      counterText: showCounter ? null : '',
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
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppBorders.md,
        borderSide: BorderSide(
          color: AppColors.error,
          width: AppBorders.widthRegular,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: AppBorders.md,
        borderSide: BorderSide(
          color: AppColors.divider.withOpacity(0.5),
          width: AppBorders.widthLight,
        ),
      ),
      contentPadding: AppSpacing.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 6,
      ),
      errorStyle: AppTextStyles.error,
    );
  }
}

/// Email field with validation
class AppEmailField extends StatelessWidget {
  final String name;
  final String label;
  final String? hintText;
  final bool enabled;
  final bool isRequired;
  final void Function(String?)? onChanged;
  final String? initialValue;

  const AppEmailField({
    Key? key,
    this.name = 'email',
    this.label = 'Email Address',
    this.hintText = 'yourname@example.com',
    this.enabled = true,
    this.isRequired = true,
    this.onChanged,
    this.initialValue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      name: name,
      label: label,
      hintText: hintText,
      enabled: enabled,
      isRequired: isRequired,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      prefixIcon: Icon(Icons.email_outlined, color: AppColors.grey, size: 20),
      validator: FormBuilderValidators.compose([
        if (isRequired)
          FormBuilderValidators.required(errorText: 'Email is required'),
        FormBuilderValidators.email(errorText: 'Please enter a valid email'),
      ]),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: onChanged,
      initialValue: initialValue,
    );
  }
}

/// Phone field with formatting
class AppPhoneField extends StatelessWidget {
  final String name;
  final String label;
  final String? hintText;
  final bool enabled;
  final bool isRequired;
  final void Function(String?)? onChanged;
  final String? initialValue;
  final String? countryCode;

  const AppPhoneField({
    Key? key,
    this.name = 'phone',
    this.label = 'Phone Number',
    this.hintText = '(123) 456-7890',
    this.enabled = true,
    this.isRequired = false,
    this.onChanged,
    this.initialValue,
    this.countryCode = '+1',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      name: name,
      label: label,
      hintText: hintText,
      enabled: enabled,
      isRequired: isRequired,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 12, right: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.phone_outlined, color: AppColors.grey, size: 20),
            AppSpacing.horizontalSpaceXS,
            Text(countryCode!, style: AppTextStyles.bodyMedium),
          ],
        ),
      ),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
        _PhoneNumberFormatter(),
      ],
      validator: isRequired
          ? FormBuilderValidators.compose([
              FormBuilderValidators.required(errorText: 'Phone is required'),
              FormBuilderValidators.minLength(
                10,
                errorText: 'Phone must be at least 10 digits',
              ),
            ])
          : null,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: onChanged,
      initialValue: initialValue,
    );
  }
}

/// Password field with visibility toggle
class AppPasswordField extends StatefulWidget {
  final String name;
  final String label;
  final String? hintText;
  final bool enabled;
  final bool isRequired;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final void Function(String?)? onSubmitted;
  final void Function(String?)? onChanged;
  final Widget? forgotPasswordButton;
  final bool showStrengthIndicator;

  const AppPasswordField({
    Key? key,
    required this.name,
    this.label = 'Password',
    this.hintText = '••••••••',
    this.enabled = true,
    this.isRequired = true,
    this.validator,
    this.autovalidateMode,
    this.onSubmitted,
    this.onChanged,
    this.forgotPasswordButton,
    this.showStrengthIndicator = false,
  }) : super(key: key);

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _isPasswordVisible = false;
  String _password = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(widget.label, style: AppTextStyles.labelLarge.semiBold),
                if (widget.isRequired)
                  Text(' *', style: AppTextStyles.labelLarge.error.semiBold),
              ],
            ),
            if (widget.forgotPasswordButton != null)
              widget.forgotPasswordButton!,
          ],
        ),
        AppSpacing.verticalSpaceSM,
        FormBuilderTextField(
          name: widget.name,
          enabled: widget.enabled,
          style: AppTextStyles.bodyMedium,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: AppTextStyles.bodyMedium.grey,
            filled: true,
            fillColor: AppColors.greyLight.withOpacity(0.3),
            prefixIcon: Icon(
              Icons.lock_outline,
              color: AppColors.grey,
              size: 20,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                _isPasswordVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.grey,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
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
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: AppBorders.md,
              borderSide: BorderSide(
                color: AppColors.error,
                width: AppBorders.widthRegular,
              ),
            ),
            contentPadding: AppSpacing.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 6,
            ),
            errorStyle: AppTextStyles.error,
          ),
          obscureText: !_isPasswordVisible,
          textInputAction: TextInputAction.done,
          onSubmitted: widget.onSubmitted,
          validator:
              widget.validator ??
              (widget.isRequired
                  ? FormBuilderValidators.compose([
                      FormBuilderValidators.required(
                        errorText: 'Password is required',
                      ),
                      FormBuilderValidators.minLength(
                        6,
                        errorText: 'Password must be at least 6 characters',
                      ),
                    ])
                  : null),
          autovalidateMode: widget.autovalidateMode,
          onChanged: (value) {
            if (widget.showStrengthIndicator) {
              setState(() {
                _password = value ?? '';
              });
            }
            widget.onChanged?.call(value);
          },
        ),
        if (widget.showStrengthIndicator && _password.isNotEmpty)
          _PasswordStrengthIndicator(password: _password),
      ],
    );
  }
}

/// Multi-line text area
class AppTextArea extends StatelessWidget {
  final String name;
  final String label;
  final String? hintText;
  final bool enabled;
  final bool isRequired;
  final int minLines;
  final int maxLines;
  final int? maxLength;
  final void Function(String?)? onChanged;
  final String? initialValue;

  const AppTextArea({
    Key? key,
    required this.name,
    required this.label,
    this.hintText,
    this.enabled = true,
    this.isRequired = false,
    this.minLines = 3,
    this.maxLines = 5,
    this.maxLength,
    this.onChanged,
    this.initialValue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      name: name,
      label: label,
      hintText: hintText,
      enabled: enabled,
      isRequired: isRequired,
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      showCounter: maxLength != null,
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      validator: isRequired
          ? FormBuilderValidators.required(errorText: '${label} is required')
          : null,
      onChanged: onChanged,
      initialValue: initialValue,
    );
  }
}

/// Radio group field
class AppRadioGroup<T> extends StatelessWidget {
  final String name;
  final String label;
  final List<FormBuilderFieldOption<T>> options;
  final T? initialValue;
  final bool enabled;
  final bool isRequired;
  final void Function(T?)? onChanged;
  final OptionsOrientation orientation;

  const AppRadioGroup({
    Key? key,
    required this.name,
    required this.label,
    required this.options,
    this.initialValue,
    this.enabled = true,
    this.isRequired = false,
    this.onChanged,
    this.orientation = OptionsOrientation.vertical,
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
        FormBuilderRadioGroup<T>(
          name: name,
          initialValue: initialValue,
          enabled: enabled,
          options: options,
          onChanged: onChanged,
          validator: isRequired
              ? FormBuilderValidators.required(
                  errorText: 'Please select an option',
                )
              : null,
          activeColor: AppColors.primary,
          orientation: orientation,
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }
}

/// Checkbox group field
class AppCheckboxGroup<T> extends StatelessWidget {
  final String name;
  final String label;
  final List<FormBuilderFieldOption<T>> options;
  final List<T>? initialValue;
  final bool enabled;
  final bool isRequired;
  final void Function(List<T>?)? onChanged;
  final OptionsOrientation orientation;
  final int? minRequired;
  final int? maxRequired;

  const AppCheckboxGroup({
    Key? key,
    required this.name,
    required this.label,
    required this.options,
    this.initialValue,
    this.enabled = true,
    this.isRequired = false,
    this.onChanged,
    this.orientation = OptionsOrientation.vertical,
    this.minRequired,
    this.maxRequired,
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
        FormBuilderCheckboxGroup<T>(
          name: name,
          initialValue: initialValue,
          enabled: enabled,
          options: options,
          onChanged: onChanged,
          activeColor: AppColors.primary,
          orientation: orientation,
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
          validator: FormBuilderValidators.compose([
            if (isRequired || minRequired != null)
              FormBuilderValidators.minLength(
                minRequired ?? 1,
                errorText: minRequired != null
                    ? 'Select at least $minRequired options'
                    : 'Please select at least one option',
              ),
            if (maxRequired != null)
              FormBuilderValidators.maxLength(
                maxRequired!,
                errorText: 'Select maximum $maxRequired options',
              ),
          ]),
        ),
      ],
    );
  }
}

// ============================================================================
// SLIDER & RATING FIELDS
// ============================================================================

/// Slider field
class AppSliderField extends StatelessWidget {
  final String name;
  final String label;
  final double initialValue;
  final double min;
  final double max;
  final int? divisions;
  final bool enabled;
  final void Function(double?)? onChanged;
  final bool showValue;

  const AppSliderField({
    Key? key,
    required this.name,
    required this.label,
    this.initialValue = 0,
    this.min = 0,
    this.max = 100,
    this.divisions,
    this.enabled = true,
    this.onChanged,
    this.showValue = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.labelLarge.semiBold),
            if (showValue)
              FormBuilderField<double>(
                name: '${name}_display',
                enabled: false,
                builder: (field) {
                  return Text(
                    field.value?.toStringAsFixed(0) ?? '0',
                    style: AppTextStyles.bodyMedium.primary.semiBold,
                  );
                },
              ),
          ],
        ),
        FormBuilderSlider(
          name: name,
          initialValue: initialValue,
          min: min,
          max: max,
          divisions: divisions,
          enabled: enabled,
          onChanged: onChanged,
          activeColor: AppColors.primary,
          inactiveColor: AppColors.greyLight,
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(min.toStringAsFixed(0), style: AppTextStyles.caption.grey),
            Text(max.toStringAsFixed(0), style: AppTextStyles.caption.grey),
          ],
        ),
      ],
    );
  }
}

// ============================================================================
// HELPER WIDGETS
// ============================================================================

/// Password strength indicator
class _PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const _PasswordStrengthIndicator({required this.password});

  @override
  Widget build(BuildContext context) {
    final strength = _calculateStrength(password);
    final color = _getStrengthColor(strength);
    final text = _getStrengthText(strength);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSpacing.verticalSpaceSM,
        LinearProgressIndicator(
          value: strength / 4,
          backgroundColor: AppColors.greyLight,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
        AppSpacing.verticalSpaceXS,
        Text(text, style: AppTextStyles.caption.copyWith(color: color)),
      ],
    );
  }

  int _calculateStrength(String password) {
    int strength = 0;
    if (password.length >= 8) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;
    return strength;
  }

  Color _getStrengthColor(int strength) {
    switch (strength) {
      case 0:
      case 1:
        return AppColors.error;
      case 2:
        return AppColors.warning;
      case 3:
        return AppColors.info;
      case 4:
        return AppColors.success;
      default:
        return AppColors.grey;
    }
  }

  String _getStrengthText(int strength) {
    switch (strength) {
      case 0:
      case 1:
        return 'Weak password';
      case 2:
        return 'Fair password';
      case 3:
        return 'Good password';
      case 4:
        return 'Strong password';
      default:
        return '';
    }
  }
}

/// Phone number formatter
class _PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    if (text.length <= 3) {
      return newValue;
    }
    if (text.length <= 6) {
      return TextEditingValue(
        text: '(${text.substring(0, 3)}) ${text.substring(3)}',
        selection: TextSelection.collapsed(offset: text.length + 2),
      );
    }
    if (text.length <= 10) {
      return TextEditingValue(
        text:
            '(${text.substring(0, 3)}) ${text.substring(3, 6)}-${text.substring(6)}',
        selection: TextSelection.collapsed(offset: text.length + 3),
      );
    }
    return newValue;
  }
}

// Note: Add these imports at the top of the file
// import 'package:intl/intl.dart'; // For DateFormat
// import 'package:form_builder_validators/form_builder_validators.dart';
