# minimal_app

A Flutter app shell with auth screens, drawer navigation, settings components, and theming. Backend agnostic. State management agnostic. Zero dependencies.

<!-- Add screenshot here: ![Screenshot](screenshots/demo.png) -->

## Features

- Login and register screens with email + optional OAuth (Google, Apple)
- Forgot password dialog
- Email verification page
- Drawer navigation with automatic page switching
- Settings tiles and section labels
- Light and dark themes
- Animated dialogs (error, success, confirmation, info)
- Loading screen
- Standalone components: text fields, buttons, OAuth buttons, drawer tiles
- Works with any backend (Firebase, Supabase, custom). Just pass callbacks.
- Works with any state management. Just pass `isLoggedIn` and handlers.

## Install

```yaml
dependencies:
  minimal_app: ^0.1.0
```

## Quick Start

```dart
import 'package:minimal_app/minimal_app.dart';

MaterialApp(
  theme: MinimalTheme.light(),
  darkTheme: MinimalTheme.dark(),
  home: MinimalApp(
    isLoggedIn: isLoggedIn,
    onLogin: (email, password) async {
      // your auth logic here
    },
    onRegister: (name, email, password) async {
      // your auth logic here
    },
    onLogout: () {
      // your logout logic here
    },
    home: HomePage(),
  ),
);
```

## Adding Pages

Each `MinimalPage` becomes a drawer tile and a page in the shell.

```dart
MinimalApp(
  // ...auth callbacks
  home: HomePage(),
  pages: [
    MinimalPage(
      title: 'Profile',
      icon: Icons.person_outlined,
      body: ProfilePage(),
    ),
    MinimalPage(
      title: 'Settings',
      icon: Icons.settings_outlined,
      body: SettingsPage(),
    ),
  ],
);
```

## Forgot Password

Pass `onForgotPassword` to show a "Forgot Password?" link on the login screen. Tapping it opens a dialog where the user enters their email.

```dart
MinimalApp(
  // ...
  onForgotPassword: (email) async {
    await authService.sendPasswordResetEmail(email);
  },
);
```

## Email Verification

Pass `onVerifyEmail` and set `isEmailVerified: false` to show the verification page after login. The page handles verify, resend, and sign-out actions.

```dart
MinimalApp(
  // ...
  isEmailVerified: user.emailVerified,
  email: user.email,
  onVerifyEmail: () async {
    await authService.refreshUser();
  },
  onResendVerification: () async {
    await authService.sendVerificationEmail();
  },
);
```

If `onVerifyEmail` is null, the verification step is skipped entirely.

## OAuth

Pass `onGoogleSignIn` and/or `onAppleSignIn` to show OAuth buttons on the login screen. Omit them to hide the buttons entirely.

```dart
MinimalApp(
  // ...
  onGoogleSignIn: () async {
    // your Google sign-in logic
  },
  onAppleSignIn: () async {
    // your Apple sign-in logic
  },
);
```

## Custom Logo

Pass a `logo` widget to replace the default icons on auth screens and the drawer header.

```dart
MinimalApp(
  // ...
  logo: Image.asset('assets/logo.png', width: 80),
);
```

## Settings

Build settings pages using `MinimalSettingTile` and `MinimalSectionLabel`.

```dart
ListView(
  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
  children: [
    const MinimalSectionLabel(title: 'GENERAL'),
    const SizedBox(height: 12),
    MinimalSettingTile(
      icon: Icons.info_outline,
      title: 'About',
      subtitle: 'Learn more about this app',
      onTap: () {},
    ),
    const SizedBox(height: 12),
    MinimalSettingTile(
      icon: Icons.dark_mode_outlined,
      title: 'Dark Mode',
      subtitle: isDark ? 'On' : 'Off',
      trailing: Switch.adaptive(
        value: isDark,
        onChanged: (value) { /* toggle theme */ },
      ),
    ),
    const SizedBox(height: 32),
    const MinimalSectionLabel(title: 'ACCOUNT & DATA'),
    const SizedBox(height: 12),
    MinimalSettingTile(
      icon: Icons.delete_outline,
      title: 'Delete Account',
      subtitle: 'Permanently delete your account',
      isDestructive: true,
      onTap: () {},
    ),
  ],
);
```

## Dialogs

Use `MinimalDialog` anywhere in your app for consistent styled dialogs.

```dart
// Error
MinimalDialog.showError(context, 'Something went wrong.');

// Success
MinimalDialog.showSuccess(context, 'Account created.');

// Confirmation
MinimalDialog.showConfirmation(
  context,
  title: 'Delete Account',
  description: 'This action cannot be undone.',
  icon: Icons.delete_outline,
  confirmLabel: 'Delete',
  isDestructive: true,
  onConfirm: () {
    // handle delete
  },
);

// Info
MinimalDialog.showInfo(
  context,
  title: 'Version',
  description: 'v1.0.0',
  icon: Icons.info_outline,
);
```

## Loading Screen

A simple centered loading screen for auth state checks or data fetching.

```dart
MinimalLoadingScreen()
MinimalLoadingScreen(message: 'Loading...')
```

## Standalone Components

All components are exported and can be used independently.

```dart
// Text field with auto visibility toggle for passwords
MinimalTextField(
  controller: myController,
  hintText: 'Email',
  obscureText: false,
);

// Themed button with loading state
MinimalButton(
  text: 'SUBMIT',
  onTap: () {},
  isLoading: false,
);

// OAuth button (accepts any widget as icon)
MinimalOAuthButton(
  icon: Image.asset('assets/google.png', width: 24),
  onTap: () {},
);

// Drawer tile for custom drawer entries
MinimalDrawerTile(
  title: 'Settings',
  icon: Icons.settings_outlined,
  onTap: () {},
);
```

## Theming

`MinimalTheme` provides clean grey-based light and dark themes. All widgets use `Theme.of(context)` internally, so they work with any theme.

```dart
// Use the built-in themes
theme: MinimalTheme.light(),
darkTheme: MinimalTheme.dark(),

// Or use your own theme. All widgets will adapt.
theme: ThemeData(
  colorScheme: ColorScheme.light(
    primary: Colors.blue,
    // ...
  ),
),
```

## License

MIT
