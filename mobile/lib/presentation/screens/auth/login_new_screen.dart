import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

// Import Core UI
import '../../../core/ui/ui.dart';
import '../../../core/ui/widgets/button_widgets.dart';
import '../../../core/ui/widgets/divider.dart';
import '../../../core/ui/widgets/form_control/check_box.dart';
import '../../../core/ui/widgets/form_control/form_widgets_complete.dart';
import '../../../core/utils/notification_utils.dart';
import '../../notifiers/auth_notifier.dart';

class LoginScreenOptimized extends ConsumerStatefulWidget {
  const LoginScreenOptimized({super.key});

  @override
  ConsumerState<LoginScreenOptimized> createState() =>
      _LoginScreenOptimizedState();
}

class _LoginScreenOptimizedState extends ConsumerState<LoginScreenOptimized> {
  final _formKey = GlobalKey<FormBuilderState>();

  Future<void> _handleLogin() async {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      final formData = _formKey.currentState!.value;
      NotificationUtils.showLoadingDialog(
        context,
        message: 'Authenticating...',
      );
      try {
        final notifier = ref.read(authNotifierProvider.notifier);
        await notifier.login(
          formData['email']?.toString().trim() ?? '',
          formData['password'] ?? '',
        );
      } catch (e) {
        // Error handling
      } finally {
        NotificationUtils.hideLoadingDialog(context);
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    final notifier = ref.read(authNotifierProvider.notifier);
    // await notifier.signInWithGoogle();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final isLoading = authState.isLoading;

    // Handle auth state changes
    ref.listen(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          NotificationUtils.hideLoadingDialog(context);
          if (context.mounted) {
            context.go('/'); // điều hướng sang HomeScreen
          }
        },
        error: (error, stackTrace) {
          NotificationUtils.showToast(
            message: error?.toString() ?? 'Authentication failed',
            type: NotificationType.error,
          );
        },
      );
    });

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(child: _buildResponsiveLayout(isLoading)),
    );
  }

  Widget _buildResponsiveLayout(bool isLoading) {
    return ResponsiveBuilder(
      builder: (context, deviceType) {
        final isMobile = deviceType == DeviceType.mobile;
        final maxWidth = ResponsiveUtils.responsiveValue(
          context: context,
          mobile: 400.0,
          tablet: 500.0,
          desktop: 600.0,
        );

        return Center(
          child: SingleChildScrollView(
            child: ResponsivePadding(
              mobilePadding: AppSpacing.paddingHorizontalLG,
              tabletPadding: const EdgeInsets.symmetric(horizontal: 48),
              desktopPadding: const EdgeInsets.symmetric(horizontal: 64),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSpacing.vSpace(
                      isMobile ? AppSpacing.xl : AppSpacing.xxl,
                    ),
                    _buildHeader(),
                    AppSpacing.vSpace(
                      isMobile ? AppSpacing.xl : AppSpacing.xxl,
                    ),
                    _buildLoginCard(isLoading, isMobile),
                    AppSpacing.verticalSpaceXXL,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Add logo here if available
        // Container(
        //   width: 80,
        //   height: 80,
        //   decoration: BoxDecoration(
        //     color: AppColors.primary.withOpacity(0.1),
        //     shape: BoxShape.circle,
        //   ),
        //   child: Icon(
        //     Icons.lock_outline,
        //     size: 40,
        //     color: AppColors.primary,
        //   ),
        // ),
        // AppSpacing.verticalSpaceLG,
        ResponsiveText.headline(
          text: 'Welcome Back',
          color: AppColors.textPrimary,
          fontWeight: AppTextStyles.bold,
        ),
        AppSpacing.verticalSpaceSM,
        ResponsiveText.body(
          text: 'Sign in to continue to your account',
          color: AppColors.textSecondary,
        ),
      ],
    );
  }

  Widget _buildLoginCard(bool isLoading, bool isMobile) {
    return AnimatedCard(
      elevation: isMobile ? 0 : 2,
      borderRadius: AppBorders.xl,
      padding: ResponsiveUtils.responsiveValue(
        context: context,
        mobile: EdgeInsets.zero,
        tablet: AppSpacing.paddingAllLG,
        desktop: AppSpacing.paddingAllXL,
      ),
      child: FormBuilder(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Email Field
            AppFormField(
              name: 'email',
              label: 'Email Address',
              hintText: 'yourname@example.com',
              enabled: !isLoading,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(errorText: 'Email is required'),
                // FormBuilderValidators.email(
                //   errorText: 'Please enter a valid email',
                // ),
              ]),
              autovalidateMode: AutovalidateMode.onUserInteraction,
            ),

            AppSpacing.verticalSpaceLG,

            // Password Field
            AppPasswordField(
              name: 'password',
              enabled: !isLoading,
              onSubmitted: (_) => _handleLogin(),
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(
                  errorText: 'Password is required',
                ),
                FormBuilderValidators.minLength(
                  6,
                  errorText: 'Password must be at least 6 characters',
                ),
              ]),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              forgotPasswordButton: AppTextButton(
                text: 'Forgot Password?',
                onPressed: () {
                  // Navigate to forgot password
                },
                style: AppTextStyles.labelSmall.primary,
              ),
            ),

            AppSpacing.verticalSpaceMD,

            // Keep me signed in
            AppCheckbox(
              name: 'keep_signed_in',
              label: 'Keep me signed in',
              enabled: !isLoading,
            ),

            AppSpacing.verticalSpaceLG,

            // Login Button
            AppPrimaryButton(
              text: 'Sign In',
              onPressed: _handleLogin,
              isLoading: isLoading,
            ),

            AppSpacing.verticalSpaceLG,

            // Sign up link
            _buildSignUpLink(isLoading),

            AppSpacing.verticalSpaceXL,

            // Divider
            AppDivider(text: 'OR'),

            AppSpacing.verticalSpaceLG,

            // Social Login Buttons
            _buildSocialLoginButtons(isLoading),
          ],
        ),
      ),
    );
  }

  Widget _buildSignUpLink(bool isLoading) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Don't have an account? ", style: AppTextStyles.bodyMedium.grey),
        AppTextButton(
          text: 'Sign Up',
          onPressed: isLoading
              ? null
              : () {
                  // Navigate to sign up
                },
        ),
      ],
    );
  }

  Widget _buildSocialLoginButtons(bool isLoading) {
    return Column(
      children: [
        // Google Sign In
        AppOutlinedButton(
          text: 'Continue with Google',
          onPressed: _handleGoogleSignIn,
          isLoading: false,
          icon: Image.network(
            'https://www.google.com/favicon.ico',
            height: 20,
            width: 20,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.g_mobiledata,
                size: 20,
                color: AppColors.primary,
              );
            },
          ),
        ),

        // Uncomment to add more social login options
        // AppSpacing.verticalSpaceMD,
        // AppOutlinedButton(
        //   text: 'Continue with Apple',
        //   onPressed: () {},
        //   icon: Icon(
        //     Icons.apple,
        //     size: 20,
        //     color: AppColors.black,
        //   ),
        // ),

        // AppSpacing.verticalSpaceMD,
        // AppOutlinedButton(
        //   text: 'Continue with Facebook',
        //   onPressed: () {},
        //   icon: Icon(
        //     Icons.facebook,
        //     size: 20,
        //     color: Color(0xFF1877F2),
        //   ),
        // ),
      ],
    );
  }
}
