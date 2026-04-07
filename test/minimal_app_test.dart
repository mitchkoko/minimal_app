import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimal_app/minimal_app.dart';

void main() {
  testWidgets('shows login page when not logged in', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MinimalTheme.light(),
        home: MinimalApp(
          isLoggedIn: false,
          onLogin: (email, pw) async {},
          onRegister: (name, email, pw) async {},
          onLogout: () {},
          home: const Center(child: Text('Home')),
        ),
      ),
    );

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('LOG IN'), findsOneWidget);
  });

  testWidgets('shows main shell when logged in', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MinimalTheme.light(),
        home: MinimalApp(
          isLoggedIn: true,
          onLogin: (email, pw) async {},
          onRegister: (name, email, pw) async {},
          onLogout: () {},
          home: const Center(child: Text('Home Page')),
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Home Page'), findsOneWidget);
  });
}
