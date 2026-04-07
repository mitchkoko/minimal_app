import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A generic OAuth sign-in button.
///
/// Pass any widget as [icon] — Image.asset, Icon, SvgPicture, etc.
/// Works for Google, Apple, GitHub, Facebook, or any provider.
class MinimalOAuthButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback? onTap;

  const MinimalOAuthButton({
    super.key,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap?.call();
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cs.secondary.withAlpha(77),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: cs.tertiary.withAlpha(51),
            width: 1,
          ),
        ),
        child: icon,
      ),
    );
  }
}
