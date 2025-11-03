import 'package:form_builder_validators/form_builder_validators.dart';

/// Custom validators for form fields
class AppValidators {
  // Private constructor to prevent instantiation
  AppValidators._();

  // ============================================================================
  // COMMON VALIDATORS
  // ============================================================================

  /// Required field validator with custom message
  static String? Function(T?) required<T>({String? errorText}) {
    return FormBuilderValidators.required(
      errorText: errorText ?? 'This field is required',
    );
  }

  /// Email validator
  static String? Function(String?) email({String? errorText}) {
    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: 'Email is required'),
      FormBuilderValidators.email(
        errorText: errorText ?? 'Please enter a valid email',
      ),
    ]);
  }

  /// Password validator
  static String? Function(String?) password({
    int minLength = 8,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireDigit = true,
    bool requireSpecialChar = false,
  }) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return 'Password is required';
      }

      final List<String> errors = [];

      if (value.length < minLength) {
        errors.add('at least $minLength characters');
      }

      if (requireUppercase && !value.contains(RegExp(r'[A-Z]'))) {
        errors.add('one uppercase letter');
      }

      if (requireLowercase && !value.contains(RegExp(r'[a-z]'))) {
        errors.add('one lowercase letter');
      }

      if (requireDigit && !value.contains(RegExp(r'[0-9]'))) {
        errors.add('one number');
      }

      if (requireSpecialChar &&
          !value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
        errors.add('one special character');
      }

      if (errors.isNotEmpty) {
        return 'Password must contain ${errors.join(', ')}';
      }

      return null;
    };
  }

  /// Confirm password validator
  static String? Function(String?) confirmPassword({
    required String password,
    String? errorText,
  }) {
    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: 'Please confirm your password'),
      (String? value) {
        if (value != password) {
          return errorText ?? 'Passwords do not match';
        }
        return null;
      },
    ]);
  }

  // ============================================================================
  // STRING VALIDATORS
  // ============================================================================

  /// Username validator
  static String? Function(String?) username({
    int minLength = 3,
    int maxLength = 20,
    bool allowSpecialChars = false,
  }) {
    final pattern = allowSpecialChars
        ? r'^[a-zA-Z0-9_.-]+$'
        : r'^[a-zA-Z0-9]+$';

    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: 'Username is required'),
      FormBuilderValidators.minLength(
        minLength,
        errorText: 'Username must be at least $minLength characters',
      ),
      FormBuilderValidators.maxLength(
        maxLength,
        errorText: 'Username must be at most $maxLength characters',
      ),
      FormBuilderValidators.match(
        RegExp(pattern),
        errorText: allowSpecialChars
            ? 'Username can only contain letters, numbers, dots, hyphens, and underscores'
            : 'Username can only contain letters and numbers',
      ),
    ]);
  }

  // ============================================================================
  // NUMBER VALIDATORS
  // ============================================================================

  /// Age validator
  static String? Function(String?) age({
    int min = 1,
    int max = 150,
    bool isRequired = true,
  }) {
    return FormBuilderValidators.compose([
      if (isRequired)
        FormBuilderValidators.required(errorText: 'Age is required'),
      FormBuilderValidators.integer(errorText: 'Please enter a valid age'),
      FormBuilderValidators.min(min, errorText: 'Age must be at least $min'),
      FormBuilderValidators.max(max, errorText: 'Age must be at most $max'),
    ]);
  }

  /// Price/Amount validator
  static String? Function(String?) amount({
    double min = 0,
    double? max,
    bool isRequired = true,
    String? errorText,
  }) {
    return FormBuilderValidators.compose([
      if (isRequired)
        FormBuilderValidators.required(errorText: 'Amount is required'),
      FormBuilderValidators.numeric(errorText: 'Please enter a valid amount'),
      FormBuilderValidators.min(min, errorText: 'Amount must be at least $min'),
      if (max != null)
        FormBuilderValidators.max(
          max,
          errorText: 'Amount must be at most $max',
        ),
    ]);
  }

  /// Credit card number validator
  static String? Function(String?) creditCard({
    bool isRequired = true,
    String? errorText,
  }) {
    return FormBuilderValidators.compose([
      if (isRequired)
        FormBuilderValidators.required(
          errorText: 'Credit card number is required',
        ),
      FormBuilderValidators.creditCard(
        errorText: errorText ?? 'Please enter a valid credit card number',
      ),
    ]);
  }

  // ============================================================================
  // DATE VALIDATORS
  // ============================================================================

  /// Date of birth validator
  static String? Function(DateTime?) dateOfBirth({
    int minAge = 0,
    int maxAge = 150,
    bool isRequired = true,
  }) {
    return (DateTime? value) {
      if (isRequired && value == null) {
        return 'Date of birth is required';
      }

      if (value != null) {
        final now = DateTime.now();
        final age = now.year - value.year;

        if (age < minAge) {
          return 'You must be at least $minAge years old';
        }

        if (age > maxAge) {
          return 'Please enter a valid date of birth';
        }

        if (value.isAfter(now)) {
          return 'Date of birth cannot be in the future';
        }
      }

      return null;
    };
  }

  /// Future date validator
  static String? Function(DateTime?) futureDate({
    bool isRequired = true,
    String? errorText,
  }) {
    return (DateTime? value) {
      if (isRequired && value == null) {
        return 'Date is required';
      }

      if (value != null && value.isBefore(DateTime.now())) {
        return errorText ?? 'Please select a future date';
      }

      return null;
    };
  }

  /// Date range validator
  static String? Function(DateTime?) dateRange({
    DateTime? minDate,
    DateTime? maxDate,
    bool isRequired = true,
  }) {
    return (DateTime? value) {
      if (isRequired && value == null) {
        return 'Date is required';
      }

      if (value != null) {
        if (minDate != null && value.isBefore(minDate)) {
          return 'Date must be after ${minDate.toString().split(' ')[0]}';
        }

        if (maxDate != null && value.isAfter(maxDate)) {
          return 'Date must be before ${maxDate.toString().split(' ')[0]}';
        }
      }

      return null;
    };
  }

  // ============================================================================
  // SPECIAL VALIDATORS
  // ============================================================================

  /// File extension validator (for file names)
  static String? Function(String?) fileExtension({
    required List<String> allowedExtensions,
    bool isRequired = true,
  }) {
    return (String? value) {
      if (isRequired && (value == null || value.isEmpty)) {
        return 'File is required';
      }

      if (value != null && value.isNotEmpty) {
        final extension = value.split('.').last.toLowerCase();
        if (!allowedExtensions.contains(extension)) {
          return 'File type must be: ${allowedExtensions.join(', ')}';
        }
      }

      return null;
    };
  }

  // ============================================================================
  // COMPOSITE VALIDATORS
  // ============================================================================

  /// Compose multiple validators
  static String? Function(T?) compose<T>(
    List<String? Function(T?)> validators,
  ) {
    return FormBuilderValidators.compose(validators);
  }

  /// Conditional validator
  static String? Function(T?) conditional<T>({
    required bool Function() condition,
    required String? Function(T?) validator,
  }) {
    return (T? value) {
      if (condition()) {
        return validator(value);
      }
      return null;
    };
  }
}
