import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A settings tile with icon, title, subtitle, and chevron.
///
/// Set [isDestructive] for delete/danger actions (renders in red).
/// Pass a [trailing] widget to replace the default chevron (e.g. a Switch).
///
/// ```dart
/// MinimalSettingTile(
///   icon: Icons.info_outline,
///   title: 'About',
///   subtitle: 'Learn more about this app',
///   onTap: () {},
/// )
/// ```
class MinimalSettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isDestructive;
  final VoidCallback? onTap;
  final Widget? trailing;

  const MinimalSettingTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.isDestructive = false,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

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
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDestructive
                    ? Colors.red.withAlpha(26)
                    : cs.primary.withAlpha(25),
              ),
              child: Icon(
                icon,
                size: 20,
                color: isDestructive ? Colors.red : cs.primary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: cs.primary.withAlpha(153),
                    ),
                  ),
                ],
              ),
            ),
            trailing ??
                Icon(Icons.chevron_right_rounded, color: cs.primary, size: 20),
          ],
        ),
      ),
    );
  }
}
