import 'package:flutter/material.dart';

class SyncButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool loading;

  const SyncButton({
    super.key,
    required this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: loading ? null : onPressed,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: loading
            ? const SizedBox(
                key: ValueKey('loading'),
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(
                Icons.sync_rounded,
                key: ValueKey('sync'),
              ),
      ),
    );
  }
}