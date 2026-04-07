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
  bool _isEmailVerified = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minimal App Demo',
      debugShowCheckedModeBanner: false,
      theme: MinimalTheme.light(),
      darkTheme: MinimalTheme.dark(),
      home: MinimalApp(
        isLoggedIn: _isLoggedIn,
        isEmailVerified: _isEmailVerified,
        email: 'user@example.com',
        onLogin: (email, password) async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() {
            _isLoggedIn = true;
            _isEmailVerified = false;
          });
        },
        onRegister: (name, email, password) async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() {
            _isLoggedIn = true;
            _isEmailVerified = false;
          });
        },
        onLogout: () => setState(() {
          _isLoggedIn = false;
          _isEmailVerified = false;
        }),
        onForgotPassword: (email) async {
          await Future.delayed(const Duration(seconds: 1));
        },
        onVerifyEmail: () async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() => _isEmailVerified = true);
        },
        onResendVerification: () async {
          await Future.delayed(const Duration(seconds: 1));
        },
        onGoogleSignIn: () async {
          setState(() {
            _isLoggedIn = true;
            _isEmailVerified = true;
          });
        },
        onAppleSignIn: () async {
          setState(() {
            _isLoggedIn = true;
            _isEmailVerified = true;
          });
        },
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
            body: const _ExampleSettingsPage(),
          ),
        ],
      ),
    );
  }
}

/// Example settings page using MinimalSettingTile and MinimalSectionLabel.
class _ExampleSettingsPage extends StatelessWidget {
  const _ExampleSettingsPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      children: [
        const MinimalSectionLabel(title: 'GENERAL'),
        const SizedBox(height: 12),
        MinimalSettingTile(
          icon: Icons.info_outline,
          title: 'About',
          subtitle: 'Learn more about this app',
          onTap: () => MinimalDialog.showInfo(
            context,
            title: 'Minimal App',
            description: 'A demo of the minimal_app package.',
            icon: Icons.diamond_outlined,
          ),
        ),
        const SizedBox(height: 12),
        MinimalSettingTile(
          icon: Icons.favorite_outline,
          title: 'Send Feedback',
          subtitle: 'Report bugs or request features',
          onTap: () {},
        ),
        const SizedBox(height: 32),
        const MinimalSectionLabel(title: 'PREFERENCES'),
        const SizedBox(height: 12),
        MinimalSettingTile(
          icon: Icons.dark_mode_outlined,
          title: 'Dark Mode',
          subtitle: 'Off',
          trailing: Switch.adaptive(value: false, onChanged: (_) {}),
        ),
        const SizedBox(height: 32),
        const MinimalSectionLabel(title: 'ACCOUNT & DATA'),
        const SizedBox(height: 12),
        MinimalSettingTile(
          icon: Icons.delete_outline,
          title: 'Clear Data',
          subtitle: 'Delete all local data',
          isDestructive: true,
          onTap: () {},
        ),
      ],
    );
  }
}
