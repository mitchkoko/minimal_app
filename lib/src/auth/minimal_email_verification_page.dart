import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../components/minimal_dialog.dart';

/// Email verification page shown after registration.
///
/// Displays a "Check your inbox" message with verify, resend, and sign-out actions.
class MinimalEmailVerificationPage extends StatefulWidget {
  final String email;
  final Future<void> Function() onVerifyPressed;
  final Future<void> Function()? onResendVerification;
  final VoidCallback onSignOut;
  final Widget? logo;

  const MinimalEmailVerificationPage({
    super.key,
    required this.email,
    required this.onVerifyPressed,
    this.onResendVerification,
    required this.onSignOut,
    this.logo,
  });

  @override
  State<MinimalEmailVerificationPage> createState() =>
      _MinimalEmailVerificationPageState();
}

class _MinimalEmailVerificationPageState
    extends State<MinimalEmailVerificationPage> {
  bool _isChecking = false;

  Future<void> _handleVerify() async {
    HapticFeedback.mediumImpact();
    setState(() => _isChecking = true);

    try {
      await widget.onVerifyPressed();
    } catch (e) {
      if (mounted) {
        MinimalDialog.showError(context, e.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isChecking = false);
      }
    }
  }

  Future<void> _handleResend() async {
    HapticFeedback.lightImpact();
    try {
      await widget.onResendVerification?.call();
      if (mounted) {
        MinimalDialog.showSuccess(context, 'Verification email sent!');
      }
    } catch (e) {
      if (mounted) {
        MinimalDialog.showError(context, e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Icon with glow
                widget.logo ??
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: cs.primary.withAlpha(8),
                            boxShadow: [
                              BoxShadow(
                                color: cs.primary.withAlpha(15),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.mark_email_unread_outlined,
                          size: 44,
                          color: cs.primary,
                        ),
                      ],
                    ),

                const SizedBox(height: 40),

                // Title
                Text(
                  'Check your inbox',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface,
                    letterSpacing: -0.5,
                  ),
                ),

                const SizedBox(height: 16),

                // Description
                Text(
                  'We sent a verification link to',
                  style: TextStyle(
                    fontSize: 15,
                    color: cs.onSurface.withAlpha(130),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: cs.primary.withAlpha(10),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    widget.email,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: cs.onSurface,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // Verify button
                GestureDetector(
                  onTap: _isChecking ? null : _handleVerify,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      color: _isChecking
                          ? cs.onSurface.withAlpha(180)
                          : cs.onSurface,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: cs.onSurface.withAlpha(25),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: _isChecking
                        ? SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: cs.surface,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "I've verified",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: cs.surface,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 20,
                                color: cs.surface,
                              ),
                            ],
                          ),
                  ),
                ),

                // Resend button
                if (widget.onResendVerification != null) ...[
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: _handleResend,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: cs.primary.withAlpha(10),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Resend verification email',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: cs.primary,
                        ),
                      ),
                    ),
                  ),
                ],

                const Spacer(flex: 3),

                // Sign out option
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    widget.onSignOut();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Use a different account',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: cs.onSurface.withAlpha(100),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
