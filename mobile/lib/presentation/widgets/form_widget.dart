// import 'package:flutter/material.dart';
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// import '../../../core/ui/ui.dart';
//
// /// Custom styled text form field for the app
// class AppFormField extends StatelessWidget {
//   final String name;
//   final String label;
//   final String? hintText;
//   final bool enabled;
//   final bool obscureText;
//   final Widget? suffixIcon;
//   final TextInputType? keyboardType;
//   final TextInputAction? textInputAction;
//   final String? Function(String?)? validator;
//   final AutovalidateMode? autovalidateMode;
//   final void Function(String?)? onSubmitted;
//   final void Function(String?)? onChanged;
//   final String? initialValue;
//   final int? maxLines;
//
//   const AppFormField({
//     Key? key,
//     required this.name,
//     required this.label,
//     this.hintText,
//     this.enabled = true,
//     this.obscureText = false,
//     this.suffixIcon,
//     this.keyboardType,
//     this.textInputAction,
//     this.validator,
//     this.autovalidateMode,
//     this.onSubmitted,
//     this.onChanged,
//     this.initialValue,
//     this.maxLines = 1,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: AppTextStyles.labelLarge.semiBold),
//         AppSpacing.verticalSpaceSM,
//         FormBuilderTextField(
//           name: name,
//           enabled: enabled,
//           initialValue: initialValue,
//           style: AppTextStyles.bodyMedium,
//           maxLines: maxLines,
//           decoration: InputDecoration(
//             hintText: hintText,
//             hintStyle: AppTextStyles.bodyMedium.grey,
//             filled: true,
//             fillColor: AppColors.greyLight.withOpacity(0.3),
//             border: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide.none,
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.divider,
//                 width: AppBorders.widthLight,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.primary,
//                 width: AppBorders.widthRegular,
//               ),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.error,
//                 width: AppBorders.widthLight,
//               ),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.error,
//                 width: AppBorders.widthRegular,
//               ),
//             ),
//             suffixIcon: suffixIcon,
//             contentPadding: AppSpacing.symmetric(
//               horizontal: AppSpacing.md,
//               vertical: AppSpacing.sm + 6,
//             ),
//             errorStyle: AppTextStyles.error,
//           ),
//           obscureText: obscureText,
//           keyboardType: keyboardType,
//           textInputAction: textInputAction,
//           validator: validator,
//           autovalidateMode: autovalidateMode,
//           onSubmitted: onSubmitted,
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }
// }
//
// /// Password field with visibility toggle
// class AppPasswordField extends StatefulWidget {
//   final String name;
//   final String label;
//   final String? hintText;
//   final bool enabled;
//   final String? Function(String?)? validator;
//   final AutovalidateMode? autovalidateMode;
//   final void Function(String?)? onSubmitted;
//   final void Function(String?)? onChanged;
//   final Widget? forgotPasswordButton;
//
//   const AppPasswordField({
//     Key? key,
//     required this.name,
//     this.label = 'Password',
//     this.hintText = '••••••••',
//     this.enabled = true,
//     this.validator,
//     this.autovalidateMode,
//     this.onSubmitted,
//     this.onChanged,
//     this.forgotPasswordButton,
//   }) : super(key: key);
//
//   @override
//   State<AppPasswordField> createState() => _AppPasswordFieldState();
// }
//
// class _AppPasswordFieldState extends State<AppPasswordField> {
//   bool _isPasswordVisible = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(widget.label, style: AppTextStyles.labelLarge.semiBold),
//             if (widget.forgotPasswordButton != null)
//               widget.forgotPasswordButton!,
//           ],
//         ),
//         AppSpacing.verticalSpaceSM,
//         FormBuilderTextField(
//           name: widget.name,
//           enabled: widget.enabled,
//           style: AppTextStyles.bodyMedium,
//           decoration: InputDecoration(
//             hintText: widget.hintText,
//             hintStyle: AppTextStyles.bodyMedium.grey,
//             filled: true,
//             fillColor: AppColors.greyLight.withOpacity(0.3),
//             border: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide.none,
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.divider,
//                 width: AppBorders.widthLight,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.primary,
//                 width: AppBorders.widthRegular,
//               ),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.error,
//                 width: AppBorders.widthLight,
//               ),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: AppBorders.md,
//               borderSide: BorderSide(
//                 color: AppColors.error,
//                 width: AppBorders.widthRegular,
//               ),
//             ),
//             suffixIcon: IconButton(
//               icon: Icon(
//                 _isPasswordVisible
//                     ? Icons.visibility_off_outlined
//                     : Icons.visibility_outlined,
//                 color: AppColors.grey,
//                 size: 20,
//               ),
//               onPressed: () {
//                 setState(() {
//                   _isPasswordVisible = !_isPasswordVisible;
//                 });
//               },
//             ),
//             contentPadding: AppSpacing.symmetric(
//               horizontal: AppSpacing.md,
//               vertical: AppSpacing.sm + 6,
//             ),
//             errorStyle: AppTextStyles.error,
//           ),
//           obscureText: !_isPasswordVisible,
//           textInputAction: TextInputAction.done,
//           onSubmitted: widget.onSubmitted,
//           validator: widget.validator,
//           autovalidateMode: widget.autovalidateMode,
//           onChanged: widget.onChanged,
//         ),
//       ],
//     );
//   }
// }
//
// /// Primary button with loading state
// class AppPrimaryButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//   final IconData? icon;
//   final double? width;
//   final double height;
//   final Color? backgroundColor;
//   final Color? textColor;
//
//   const AppPrimaryButton({
//     Key? key,
//     required this.text,
//     required this.onPressed,
//     this.isLoading = false,
//     this.icon,
//     this.width,
//     this.height = 52,
//     this.backgroundColor,
//     this.textColor,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: width,
//       height: height,
//       child: InteractiveAnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         color: backgroundColor ?? AppColors.primary,
//         hoverColor: backgroundColor?.withOpacity(0.9) ?? AppColors.primaryDark,
//         pressedColor:
//             backgroundColor?.withOpacity(0.8) ??
//             AppColors.primaryDark.withOpacity(0.9),
//         borderRadius: AppBorders.md,
//         onTap: isLoading ? null : onPressed,
//         child: Center(
//           child: isLoading
//               ? SizedBox(
//                   height: 20,
//                   width: 20,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2,
//                     color: textColor ?? AppColors.white,
//                   ),
//                 )
//               : Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     if (icon != null) ...[
//                       Icon(icon, size: 20, color: textColor ?? AppColors.white),
//                       AppSpacing.horizontalSpaceSM,
//                     ],
//                     Text(
//                       text,
//                       style: AppTextStyles.button.copyWith(
//                         color: textColor ?? AppColors.white,
//                         fontWeight: AppTextStyles.semiBold,
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }
//
// /// Outlined button with hover effects
// class AppOutlinedButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//   final Widget? icon;
//   final double? width;
//   final double height;
//   final Color? borderColor;
//   final Color? textColor;
//
//   const AppOutlinedButton({
//     Key? key,
//     required this.text,
//     required this.onPressed,
//     this.isLoading = false,
//     this.icon,
//     this.width,
//     this.height = 52,
//     this.borderColor,
//     this.textColor,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: width,
//       height: height,
//       child: InteractiveAnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         color: AppColors.white,
//         hoverColor: AppColors.greyLight.withOpacity(0.5),
//         pressedColor: AppColors.greyLight,
//         borderRadius: AppBorders.md,
//         border: AppBorders.all(
//           color: borderColor ?? AppColors.divider,
//           width: AppBorders.widthLight,
//         ),
//         onTap: isLoading ? null : onPressed,
//         child: Center(
//           child: isLoading
//               ? SizedBox(
//                   height: 20,
//                   width: 20,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2,
//                     color: textColor ?? AppColors.grey,
//                   ),
//                 )
//               : Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     if (icon != null) ...[icon!, AppSpacing.horizontalSpaceSM],
//                     Text(
//                       text,
//                       style: AppTextStyles.button.copyWith(
//                         color: textColor ?? AppColors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }
//
// /// Text button with minimal styling
// class AppTextButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final Color? textColor;
//   final TextStyle? style;
//
//   const AppTextButton({
//     Key? key,
//     required this.text,
//     required this.onPressed,
//     this.textColor,
//     this.style,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return TextButton(
//       onPressed: onPressed,
//       style: TextButton.styleFrom(
//         padding: EdgeInsets.zero,
//         minimumSize: Size.zero,
//         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//       ),
//       child: Text(
//         text,
//         style:
//             style ??
//             AppTextStyles.bodyMedium.copyWith(
//               color: textColor ?? AppColors.primary,
//               fontWeight: AppTextStyles.semiBold,
//             ),
//       ),
//     );
//   }
// }
//

//
// /// Checkbox with custom styling
// class AppCheckbox extends StatelessWidget {
//   final String name;
//   final String label;
//   final bool initialValue;
//   final bool enabled;
//   final ValueChanged<bool?>? onChanged;
//
//   const AppCheckbox({
//     Key? key,
//     required this.name,
//     required this.label,
//     this.initialValue = false,
//     this.enabled = true,
//     this.onChanged,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return FormBuilderCheckbox(
//       name: name,
//       initialValue: initialValue,
//       enabled: enabled,
//       decoration: const InputDecoration(
//         border: InputBorder.none,
//         contentPadding: EdgeInsets.zero,
//       ),
//       title: Text(label, style: AppTextStyles.bodyMedium),
//       controlAffinity: ListTileControlAffinity.leading,
//       contentPadding: EdgeInsets.zero,
//       activeColor: AppColors.primary,
//       onChanged: onChanged,
//     );
//   }
// }
