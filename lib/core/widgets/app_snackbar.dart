import 'package:flutter/material.dart';

class AppSnackbar {
  AppSnackbar._();

  static void success(
    BuildContext context,
    String message,
  ) {
    _show(
      context,
      message,
      Colors.green,
      Icons.check_circle_outline,
    );
  }

  static void error(
    BuildContext context,
    String message,
  ) {
    _show(
      context,
      message,
      Colors.red,
      Icons.error_outline,
    );
  }

  static void info(
    BuildContext context,
    String message,
  ) {
    _show(
      context,
      message,
      Colors.blue,
      Icons.info_outline,
    );
  }

  static void _show(
    BuildContext context,
    String message,
    Color color,
    IconData icon,
  ) {
    final messenger = ScaffoldMessenger.of(context);

    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        content: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}