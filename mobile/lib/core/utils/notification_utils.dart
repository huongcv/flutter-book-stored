import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

/// Notification utility class for displaying various types of notifications
/// throughout the app including SnackBar, AlertDialog, Banner, and Toast
class NotificationUtils {
  // Private constructor to prevent instantiation
  NotificationUtils._();

  // Theme colors for different notification types
  static const Color _successColor = Color(0xFF4CAF50);
  static const Color _errorColor = Color(0xFFE91E63);
  static const Color _warningColor = Color(0xFFFFA726);
  static const Color _infoColor = Color(0xFF2196F3);

  // Icon mapping for notification types
  static const Map<NotificationType, IconData> _notificationIcons = {
    NotificationType.success: Icons.check_circle_outline,
    NotificationType.error: Icons.error_outline,
    NotificationType.warning: Icons.warning_amber_rounded,
    NotificationType.info: Icons.info_outline,
  };

  // ===========================================
  // SnackBar Methods
  // ===========================================

  /// Show a generic SnackBar with custom configuration
  static void showSnackBar(
    BuildContext context, {
    required String message,
    NotificationType type = NotificationType.info,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    bool floating = true,
    bool showIcon = true,
    double? width,
  }) {
    final color = _getColorForType(type);
    final icon = _notificationIcons[type];

    // Clear any existing snackbars
    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            if (showIcon) ...[
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ],
        ),
        backgroundColor: color,
        behavior: floating ? SnackBarBehavior.floating : SnackBarBehavior.fixed,
        margin: floating ? const EdgeInsets.all(16) : null,
        width: width,
        shape: floating
            ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))
            : null,
        duration: duration
      ),
    );
  }

  /// Show success SnackBar
  static void showSuccess(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    showSnackBar(
      context,
      message: message,
      type: NotificationType.success,
      duration: duration,
    );
  }

  /// Show error SnackBar
  static void showError(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    showSnackBar(
      context,
      message: message,
      type: NotificationType.error,
      duration: duration,
    );
  }

  /// Show warning SnackBar
  static void showWarning(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    showSnackBar(
      context,
      message: message,
      type: NotificationType.warning,
      duration: duration,
    );
  }

  /// Show info SnackBar
  static void showInfo(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    showSnackBar(
      context,
      message: message,
      type: NotificationType.info,
      duration: duration,
    );
  }

  // ===========================================
  // AlertDialog Methods
  // ===========================================

  /// Show a generic AlertDialog
  static Future<bool?> showAlertDialog(
    BuildContext context, {
    required String title,
    required String message,
    NotificationType type = NotificationType.info,
    String? confirmText,
    String? cancelText,
    bool barrierDismissible = true,
    bool showIcon = true,
  }) async {
    final color = _getColorForType(type);
    final icon = _notificationIcons[type];

    return await showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              if (showIcon) ...[
                Icon(icon, color: color, size: 28),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: Text(message, style: const TextStyle(fontSize: 16)),
          actions: <Widget>[
            if (cancelText != null)
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  cancelText,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                confirmText ?? 'OK',
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Show confirmation dialog
  static Future<bool> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    NotificationType type = NotificationType.warning,
  }) async {
    final result = await showAlertDialog(
      context,
      title: title,
      message: message,
      type: type,
      confirmText: confirmText,
      cancelText: cancelText,
      barrierDismissible: false,
    );
    return result ?? false;
  }

  /// Show loading dialog
  static void showLoadingDialog(
    BuildContext context, {
    String message = 'Loading...',
    bool barrierDismissible = false,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => barrierDismissible,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Text(message, style: const TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// Hide loading dialog
  static void hideLoadingDialog(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }

  // ===========================================
  // Banner Methods
  // ===========================================

  /// Show Material Banner
  static void showBanner(
    BuildContext context, {
    required String message,
    NotificationType type = NotificationType.info,
    List<Widget>? actions,
    bool showIcon = true,
    EdgeInsetsGeometry? padding,
  }) {
    final color = _getColorForType(type);
    final icon = _notificationIcons[type];

    // Clear existing banners
    ScaffoldMessenger.of(context).clearMaterialBanners();

    ScaffoldMessenger.of(context).showMaterialBanner(
      MaterialBanner(
        backgroundColor: color.withOpacity(0.1),
        content: Row(
          children: [
            if (showIcon) ...[
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  fontSize: 14,
                  color: color.withOpacity(0.9),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        padding: padding ?? const EdgeInsets.all(16),
        leading: null,
        actions:
            actions ??
            [
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
                },
                child: Text(
                  'DISMISS',
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
              ),
            ],
      ),
    );
  }

  /// Hide Material Banner
  static void hideBanner(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
  }

  // ===========================================
  // Flutter Toast Methods
  // ===========================================

  /// Show toast message using fluttertoast package
  static Future<bool?> showToast({
    required String message,
    NotificationType type = NotificationType.info,
    Toast toastLength = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.TOP,
    int timeInSecForIosWeb = 1,
    double fontSize = 18.0,
  }) {
    final color = _getColorForType(type);

    return Fluttertoast.showToast(
      msg: message,
      toastLength: toastLength,
      gravity: gravity,
      timeInSecForIosWeb: timeInSecForIosWeb,
      backgroundColor: color,
      textColor: Colors.white,
      fontSize: fontSize,
    );
  }

  /// Cancel all toasts
  static Future<bool?> cancelToast() {
    return Fluttertoast.cancel();
  }

  // ===========================================
  // Custom Bottom Sheet Notification
  // ===========================================

  /// Show custom bottom sheet notification
  static void showBottomSheetNotification(
    BuildContext context, {
    required String title,
    required String message,
    NotificationType type = NotificationType.info,
    Widget? action,
    bool isDismissible = true,
  }) {
    final color = _getColorForType(type);
    final icon = _notificationIcons[type];

    showModalBottomSheet(
      context: context,
      isDismissible: isDismissible,
      enableDrag: isDismissible,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Icon
              Icon(icon, color: color, size: 48),
              const SizedBox(height: 16),
              // Title
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Message
              Text(
                message,
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Action
              if (action != null) action,
              if (action == null)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Got it',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  // ===========================================
  // Helper Methods
  // ===========================================

  /// Get color based on notification type
  static Color _getColorForType(NotificationType type) {
    switch (type) {
      case NotificationType.success:
        return _successColor;
      case NotificationType.error:
        return _errorColor;
      case NotificationType.warning:
        return _warningColor;
      case NotificationType.info:
        return _infoColor;
    }
  }
}

/// Enum for notification types
enum NotificationType { success, error, warning, info }
