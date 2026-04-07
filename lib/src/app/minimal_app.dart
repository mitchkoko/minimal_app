import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../auth/minimal_email_verification_page.dart';
import '../auth/minimal_login_page.dart';
import '../auth/minimal_register_page.dart';
import '../navigation/minimal_drawer.dart';
import 'minimal_page.dart';

/// A complete app shell with auth screens, drawer navigation, and page switching.
///
/// ```dart
/// MinimalApp(
///   isLoggedIn: isLoggedIn,
///   onLogin: (email, pw) async { ... },
///   onRegister: (name, email, pw) async { ... },
///   onLogout: () { ... },
///   home: HomePage(),
/// )
/// ```
class MinimalApp extends StatefulWidget {
  /// Whether the user is currently logged in.
  final bool isLoggedIn;

  /// Whether the user's email is verified. Defaults to true (skip verification).
  /// Set to false to show the email verification page after login.
  /// Only used when [onVerifyEmail] is provided.
  final bool isEmailVerified;

  /// The user's email address. Shown on the email verification page.
  final String? email;

  /// Called when the user taps login. Throw to show error dialog.
  final Future<void> Function(String email, String password) onLogin;

  /// Called when the user taps register. Throw to show error dialog.
  final Future<void> Function(String name, String email, String password)
      onRegister;

  /// Called when the user confirms logout.
  final VoidCallback onLogout;

  /// Called when the user taps "Forgot Password?". Null = link hidden.
  final Future<void> Function(String email)? onForgotPassword;

  /// Called when the user taps "I've verified" on the email verification page.
  /// Null = email verification flow is skipped entirely.
  final Future<void> Function()? onVerifyEmail;

  /// Called when the user taps "Resend verification email". Null = button hidden.
  final Future<void> Function()? onResendVerification;

  /// Called when the user taps Google sign in. Null = button hidden.
  final Future<void> Function()? onGoogleSignIn;

  /// Called when the user taps Apple sign in. Null = button hidden.
  final Future<void> Function()? onAppleSignIn;

  /// App logo shown on login/register screens and drawer header.
  /// Null = default icons.
  final Widget? logo;

  /// The home page widget. Always the first page, always in the drawer.
  final Widget home;

  /// Additional pages beyond home. Each gets a drawer tile.
  final List<MinimalPage> pages;

  const MinimalApp({
    super.key,
    required this.isLoggedIn,
    this.isEmailVerified = true,
    this.email,
    required this.onLogin,
    required this.onRegister,
    required this.onLogout,
    this.onForgotPassword,
    this.onVerifyEmail,
    this.onResendVerification,
    this.onGoogleSignIn,
    this.onAppleSignIn,
    this.logo,
    required this.home,
    this.pages = const [],
  });

  @override
  State<MinimalApp> createState() => _MinimalAppState();
}

class _MinimalAppState extends State<MinimalApp> {
  int _currentPageIndex = 0;
  bool _showLogin = true;

  List<MinimalPage> get _allPages => [
        MinimalPage(title: 'Home', icon: Icons.home_outlined, body: widget.home),
        ...widget.pages,
      ];

  void _toggleAuthPages() {
    HapticFeedback.lightImpact();
    setState(() => _showLogin = !_showLogin);
  }

  void _selectPage(int index) {
    setState(() => _currentPageIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    // Not logged in -> auth screens
    if (!widget.isLoggedIn) {
      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: _buildAuthShell(key: const ValueKey('auth')),
      );
    }

    // Logged in but email not verified -> verification page
    if (widget.onVerifyEmail != null && !widget.isEmailVerified) {
      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: MinimalEmailVerificationPage(
          key: const ValueKey('verify'),
          email: widget.email ?? '',
          onVerifyPressed: widget.onVerifyEmail!,
          onResendVerification: widget.onResendVerification,
          onSignOut: widget.onLogout,
          logo: widget.logo,
        ),
      );
    }

    // Logged in and verified -> main shell
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: _buildMainShell(key: const ValueKey('main')),
    );
  }

  Widget _buildAuthShell({Key? key}) {
    return AnimatedSwitcher(
      key: key,
      duration: const Duration(milliseconds: 300),
      child: _showLogin
          ? MinimalLoginPage(
              key: const ValueKey('login'),
              onLogin: widget.onLogin,
              onGoogleSignIn: widget.onGoogleSignIn,
              onAppleSignIn: widget.onAppleSignIn,
              onForgotPassword: widget.onForgotPassword,
              onNavigateToRegister: _toggleAuthPages,
              logo: widget.logo,
            )
          : MinimalRegisterPage(
              key: const ValueKey('register'),
              onRegister: widget.onRegister,
              onNavigateToLogin: _toggleAuthPages,
              logo: widget.logo,
            ),
    );
  }

  Widget _buildMainShell({Key? key}) {
    final allPages = _allPages;
    final currentPage = allPages[_currentPageIndex];
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      key: key,
      backgroundColor: cs.surface,
      appBar: AppBar(
        title: Text(
          currentPage.title,
          style: TextStyle(
            color: cs.inversePrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: cs.inversePrimary),
            onPressed: () {
              HapticFeedback.lightImpact();
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
      drawer: MinimalDrawer(
        pages: allPages,
        currentIndex: _currentPageIndex,
        onPageSelected: _selectPage,
        onLogout: widget.onLogout,
        logo: widget.logo,
      ),
      body: IndexedStack(
        index: _currentPageIndex,
        children: allPages.map((p) => p.body).toList(),
      ),
    );
  }
}
