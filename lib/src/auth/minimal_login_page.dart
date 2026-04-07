import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../components/minimal_button.dart';
import '../components/minimal_dialog.dart';
import '../components/minimal_text_field.dart';

/// Internal login page used by [MinimalApp].
class MinimalLoginPage extends StatefulWidget {
  final Future<void> Function(String email, String password) onLogin;
  final Future<void> Function()? onGoogleSignIn;
  final Future<void> Function()? onAppleSignIn;
  final VoidCallback onNavigateToRegister;
  final Widget? logo;

  const MinimalLoginPage({
    super.key,
    required this.onLogin,
    this.onGoogleSignIn,
    this.onAppleSignIn,
    required this.onNavigateToRegister,
    this.logo,
  });

  @override
  State<MinimalLoginPage> createState() => _MinimalLoginPageState();
}

class _MinimalLoginPageState extends State<MinimalLoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool get _hasOAuth =>
      widget.onGoogleSignIn != null || widget.onAppleSignIn != null;

  Future<void> _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      MinimalDialog.showError(context, 'Please enter both email & password.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await widget.onLogin(email, password);
    } catch (e) {
      if (mounted) {
        MinimalDialog.showError(context, e.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: SizedBox(
                width: 500,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),

                      // Logo or default icon
                      widget.logo ??
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: cs.primary.withAlpha(25),
                              boxShadow: [
                                BoxShadow(
                                  color: cs.primary.withAlpha(20),
                                  blurRadius: 40,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.lock_outlined,
                              size: 48,
                              color: cs.inversePrimary,
                            ),
                          ),

                      const SizedBox(height: 24),

                      // Title
                      Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: cs.inversePrimary,
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Form card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: cs.secondary.withAlpha(77),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: cs.tertiary.withAlpha(51),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            MinimalTextField(
                              controller: _emailController,
                              hintText: 'Email',
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 12),
                            MinimalTextField(
                              controller: _passwordController,
                              hintText: 'Password',
                              obscureText: true,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _handleLogin(),
                            ),
                            const SizedBox(height: 20),
                            MinimalButton(
                              text: 'LOG IN',
                              onTap: _handleLogin,
                              isLoading: _isLoading,
                            ),
                          ],
                        ),
                      ),

                      // OAuth section
                      if (_hasOAuth) ...[
                        const SizedBox(height: 28),
                        _buildOAuthDivider(cs),
                        const SizedBox(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (widget.onAppleSignIn != null)
                              _buildOAuthButton(
                                icon: Icons.apple,
                                onTap: widget.onAppleSignIn!,
                                cs: cs,
                              ),
                            if (widget.onAppleSignIn != null &&
                                widget.onGoogleSignIn != null)
                              const SizedBox(width: 16),
                            if (widget.onGoogleSignIn != null)
                              _buildOAuthButton(
                                icon: Icons.g_mobiledata,
                                onTap: widget.onGoogleSignIn!,
                                cs: cs,
                              ),
                          ],
                        ),
                      ],

                      const SizedBox(height: 32),

                      // Register link
                      Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(
                              color: cs.primary,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              widget.onNavigateToRegister();
                            },
                            child: Text(
                              ' Register now',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: cs.inversePrimary,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOAuthDivider(ColorScheme cs) {
    return Row(
      children: [
        Expanded(
          child: Container(height: 1, color: cs.primary.withAlpha(50)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'Or sign in with',
            style: TextStyle(color: cs.primary, fontSize: 13),
          ),
        ),
        Expanded(
          child: Container(height: 1, color: cs.primary.withAlpha(50)),
        ),
      ],
    );
  }

  Widget _buildOAuthButton({
    required IconData icon,
    required Future<void> Function() onTap,
    required ColorScheme cs,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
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
        child: Icon(icon, size: 32, color: cs.inversePrimary),
      ),
    );
  }
}
