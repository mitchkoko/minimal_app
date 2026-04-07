import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimal_app/minimal_app.dart';

Widget _buildApp({
  required bool isLoggedIn,
  bool isEmailVerified = true,
  Future<void> Function()? onVerifyEmail,
  Future<void> Function(String)? onForgotPassword,
}) {
  return MaterialApp(
    theme: MinimalTheme.light(),
    home: MinimalApp(
      isLoggedIn: isLoggedIn,
      isEmailVerified: isEmailVerified,
      email: 'test@example.com',
      onLogin: (email, pw) async {},
      onRegister: (name, email, pw) async {},
      onLogout: () {},
      onVerifyEmail: onVerifyEmail,
      onForgotPassword: onForgotPassword,
      home: const Center(child: Text('Home Page')),
    ),
  );
}

void main() {
  testWidgets('shows login page when not logged in', (tester) async {
    await tester.pumpWidget(_buildApp(isLoggedIn: false));

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('LOG IN'), findsOneWidget);
  });

  testWidgets('shows main shell when logged in', (tester) async {
    await tester.pumpWidget(_buildApp(isLoggedIn: true));

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Home Page'), findsOneWidget);
  });

  testWidgets('shows email verification when logged in but not verified',
      (tester) async {
    await tester.pumpWidget(_buildApp(
      isLoggedIn: true,
      isEmailVerified: false,
      onVerifyEmail: () async {},
    ));

    expect(find.text('Check your inbox'), findsOneWidget);
    expect(find.text('test@example.com'), findsOneWidget);
    expect(find.text("I've verified"), findsOneWidget);
  });

  testWidgets('skips email verification when onVerifyEmail is null',
      (tester) async {
    await tester.pumpWidget(_buildApp(
      isLoggedIn: true,
      isEmailVerified: false,
    ));

    expect(find.text('Home Page'), findsOneWidget);
  });

  testWidgets('shows forgot password link when callback provided',
      (tester) async {
    await tester.pumpWidget(_buildApp(
      isLoggedIn: false,
      onForgotPassword: (email) async {},
    ));

    expect(find.text('Forgot Password?'), findsOneWidget);
  });

  testWidgets('hides forgot password link when callback is null',
      (tester) async {
    await tester.pumpWidget(_buildApp(isLoggedIn: false));

    expect(find.text('Forgot Password?'), findsNothing);
  });

  testWidgets('can navigate to register page', (tester) async {
    await tester.pumpWidget(_buildApp(isLoggedIn: false));

    await tester.tap(find.text(' Register now'));
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('SIGN UP'), findsOneWidget);
  });

  testWidgets('MinimalSettingTile renders correctly', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: MinimalTheme.light(),
      home: Scaffold(
        body: MinimalSettingTile(
          icon: Icons.info_outline,
          title: 'About',
          subtitle: 'Learn more',
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('About'), findsOneWidget);
    expect(find.text('Learn more'), findsOneWidget);
  });

  testWidgets('MinimalSectionLabel renders correctly', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: MinimalTheme.light(),
      home: const Scaffold(
        body: MinimalSectionLabel(title: 'GENERAL'),
      ),
    ));

    expect(find.text('GENERAL'), findsOneWidget);
  });

  testWidgets('MinimalLoadingScreen renders correctly', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: MinimalTheme.light(),
      home: const MinimalLoadingScreen(message: 'Loading...'),
    ));

    expect(find.text('Loading...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
