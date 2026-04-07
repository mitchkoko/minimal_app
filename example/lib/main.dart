import 'package:flutter/material.dart';
import 'package:minimal_app/minimal_app.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minimal App Demo',
      debugShowCheckedModeBanner: false,
      theme: MinimalTheme.light(),
      darkTheme: MinimalTheme.dark(),
      home: MinimalApp(
        isLoggedIn: _isLoggedIn,
        onLogin: (email, password) async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() => _isLoggedIn = true);
        },
        onRegister: (name, email, password) async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() => _isLoggedIn = true);
        },
        onLogout: () => setState(() => _isLoggedIn = false),
        onGoogleSignIn: () async => setState(() => _isLoggedIn = true),
        onAppleSignIn: () async => setState(() => _isLoggedIn = true),
        logo: const Icon(Icons.bolt_rounded, size: 50),
        home: const Center(child: Text('Home Page')),
        pages: [
          MinimalPage(
            title: 'Profile',
            icon: Icons.person_outlined,
            body: const Center(child: Text('Profile Page')),
          ),
          MinimalPage(
            title: 'Settings',
            icon: Icons.settings_outlined,
            body: const Center(child: Text('Settings Page')),
          ),
        ],
      ),
    );
  }
}
