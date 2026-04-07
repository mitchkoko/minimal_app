import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../components/minimal_button.dart';
import '../components/minimal_dialog.dart';
import '../components/minimal_text_field.dart';

/// Internal register page used by [MinimalApp].
class MinimalRegisterPage extends StatefulWidget {
  final Future<void> Function(String name, String email, String password)
      onRegister;
  final VoidCallback onNavigateToLogin;
  final Widget? logo;

  const MinimalRegisterPage({
    super.key,
    required this.onRegister,
    required this.onNavigateToLogin,
    this.logo,
  });

  @override
  State<MinimalRegisterPage> createState() => _MinimalRegisterPageState();
}

class _MinimalRegisterPageState extends State<MinimalRegisterPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      MinimalDialog.showError(context, 'Please complete all fields!');
      return;
    }

    if (password != confirmPassword) {
      MinimalDialog.showError(context, 'Passwords do not match!');
      return;
    }

    if (password.length < 6) {
      MinimalDialog.showError(
          context, 'Password must be at least 6 characters.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await widget.onRegister(name, email, password);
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
                              Icons.lock_open_outlined,
                              size: 48,
                              color: cs.inversePrimary,
                            ),
                          ),

                      const SizedBox(height: 24),

                      // Title
                      Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: cs.inversePrimary,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Subtitle
                      Text(
                        "Let's get you started",
                        style: TextStyle(
                          fontSize: 14,
                          color: cs.primary,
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
                              controller: _nameController,
                              hintText: 'Name',
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 12),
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
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 12),
                            MinimalTextField(
                              controller: _confirmPasswordController,
                              hintText: 'Confirm Password',
                              obscureText: true,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _handleRegister(),
                            ),
                            const SizedBox(height: 24),
                            MinimalButton(
                              text: 'SIGN UP',
                              onTap: _handleRegister,
                              isLoading: _isLoading,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Login link
                      Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          Text(
                            'Already have an account?',
                            style: TextStyle(
                              color: cs.primary,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              widget.onNavigateToLogin();
                            },
                            child: Text(
                              ' Login now',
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
}
