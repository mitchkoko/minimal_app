import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Animated dialog system with scale + fade transitions and haptic feedback.
///
/// Provides static methods for common dialog types:
/// - [showError] — error message with red icon
/// - [showSuccess] — success message with check icon
/// - [showConfirmation] — two-button confirm/cancel dialog
/// - [showInfo] — informational dialog
class MinimalDialog extends StatefulWidget {
  final String? title;
  final String description;
  final IconData icon;
  final Color? iconColor;
  final Widget? iconWidget;
  final String? confirmLabel;
  final String? cancelLabel;
  final Color? confirmColor;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool isDestructive;

  const MinimalDialog({
    super.key,
    this.title,
    required this.description,
    required this.icon,
    this.iconColor,
    this.iconWidget,
    this.confirmLabel,
    this.cancelLabel,
    this.confirmColor,
    this.onConfirm,
    this.onCancel,
    this.isDestructive = false,
  });

  /// Show a confirmation dialog (two buttons: cancel + confirm).
  static Future<void> showConfirmation(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    Color? iconColor,
    required String confirmLabel,
    required VoidCallback onConfirm,
    bool isDestructive = false,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => MinimalDialog(
        title: title,
        description: description,
        icon: icon,
        iconColor: iconColor,
        confirmLabel: confirmLabel,
        cancelLabel: 'Cancel',
        onConfirm: () {
          Navigator.of(context).pop();
          onConfirm();
        },
        onCancel: () => Navigator.of(context).pop(),
        isDestructive: isDestructive,
      ),
    );
  }

  /// Show an error message dialog (single OK button).
  static void showError(BuildContext context, String message,
      {VoidCallback? onDismiss}) {
    HapticFeedback.heavyImpact();
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => MinimalDialog(
        description: message,
        icon: Icons.error_outline_rounded,
        iconColor: Colors.red,
        confirmLabel: 'OK',
        onConfirm: () {
          Navigator.of(context).pop();
          onDismiss?.call();
        },
      ),
    );
  }

  /// Show a success message dialog (single OK button).
  static void showSuccess(BuildContext context, String message,
      {VoidCallback? onDismiss}) {
    HapticFeedback.lightImpact();
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => MinimalDialog(
        description: message,
        icon: Icons.check_circle_outline_rounded,
        confirmLabel: 'OK',
        onConfirm: () {
          Navigator.of(context).pop();
          onDismiss?.call();
        },
      ),
    );
  }

  /// Show an info dialog (tap to dismiss, no buttons).
  static Future<void> showInfo(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    Color? iconColor,
    Widget? iconWidget,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => MinimalDialog(
        title: title,
        description: description,
        icon: icon,
        iconColor: iconColor,
        iconWidget: iconWidget,
      ),
    );
  }

  @override
  State<MinimalDialog> createState() => _MinimalDialogState();
}

class _MinimalDialogState extends State<MinimalDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hasButtons = widget.onConfirm != null || widget.onCancel != null;
    final hasTwoButtons = widget.onCancel != null && widget.onConfirm != null;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Dialog(
              backgroundColor: Colors.transparent,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 420),
                decoration: BoxDecoration(
                  color: cs.surface,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 32,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildIcon(cs),
                      const SizedBox(height: 16),
                      if (widget.title != null) ...[
                        Text(
                          widget.title!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: cs.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      Text(
                        widget.description,
                        style: TextStyle(
                          fontSize: widget.title != null ? 14 : 16,
                          fontWeight: widget.title != null
                              ? FontWeight.w400
                              : FontWeight.w500,
                          color: cs.inversePrimary,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (hasButtons) ...[
                        SizedBox(height: widget.title != null ? 40 : 25),
                        _buildButtons(cs, hasTwoButtons),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildIcon(ColorScheme cs) {
    if (widget.iconWidget != null) {
      return widget.iconWidget!;
    }

    final iconColor = widget.iconColor ?? cs.primary;

    return Container(
      height: 80,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconColor.withAlpha(10),
              boxShadow: [
                BoxShadow(
                  color: iconColor.withAlpha(20),
                  blurRadius: 40,
                  spreadRadius: 5,
                )
              ],
            ),
          ),
          Icon(widget.icon, size: 40, color: iconColor),
        ],
      ),
    );
  }

  Widget _buildButtons(ColorScheme cs, bool hasTwoButtons) {
    if (hasTwoButtons) {
      return Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                widget.onCancel?.call();
              },
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: cs.secondary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    widget.cancelLabel ?? 'Cancel',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: cs.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: GestureDetector(
              onTap: () {
                HapticFeedback.mediumImpact();
                widget.onConfirm?.call();
              },
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: widget.isDestructive
                      ? Colors.red.withValues(alpha: 0.1)
                      : (widget.confirmColor ?? cs.primary)
                          .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    widget.confirmLabel ?? 'Confirm',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: widget.isDestructive
                          ? Colors.red
                          : (widget.confirmColor ?? cs.primary),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onConfirm?.call();
      },
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: cs.secondary,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            widget.confirmLabel ?? 'OK',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: cs.primary,
            ),
          ),
        ),
      ),
    );
  }
}
