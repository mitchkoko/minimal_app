import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A styled drawer navigation tile with icon container and chevron arrow.
///
/// Set [isDestructive] to true for logout/delete actions (renders in red).
class MinimalDrawerTile extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Widget? iconWidget;
  final VoidCallback? onTap;
  final bool isDestructive;
  final Widget? trailing;

  const MinimalDrawerTile({
    super.key,
    required this.title,
    this.icon,
    this.iconWidget,
    this.onTap,
    this.isDestructive = false,
    this.trailing,
  });

  static const _destructiveColor = Color(0xFFFF3B30);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            onTap?.call();
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isDestructive
                  ? Colors.transparent
                  : colorScheme.onSurface.withAlpha(8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                // Icon container
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isDestructive
                        ? _destructiveColor.withAlpha(15)
                        : colorScheme.onSurface.withAlpha(12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: iconWidget ??
                      Icon(
                        icon,
                        size: 18,
                        color: isDestructive
                            ? _destructiveColor
                            : colorScheme.onSurface.withAlpha(180),
                      ),
                ),
                const SizedBox(width: 14),

                // Text
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isDestructive
                          ? _destructiveColor
                          : colorScheme.onSurface.withAlpha(220),
                      letterSpacing: 0.1,
                    ),
                  ),
                ),

                // Trailing widget
                ?trailing,

                // Chevron arrow
                if (trailing == null && !isDestructive)
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: colorScheme.onSurface.withAlpha(60),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
