import 'package:flutter/material.dart';

/// A centered loading screen with spinner and optional message.
///
/// ```dart
/// MinimalLoadingScreen()
/// MinimalLoadingScreen(message: 'Loading...')
/// ```
class MinimalLoadingScreen extends StatelessWidget {
  final String? message;

  const MinimalLoadingScreen({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: cs.inversePrimary,
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 20),
              Text(
                message!,
                style: TextStyle(
                  fontSize: 14,
                  color: cs.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
