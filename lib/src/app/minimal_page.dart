import 'package:flutter/material.dart';

/// A page within [MinimalApp].
///
/// Each page becomes a drawer tile and a page in the app shell.
/// ```dart
/// MinimalPage(title: 'Profile', icon: Icons.person_outlined, body: ProfilePage())
/// ```
class MinimalPage {
  final String title;
  final IconData icon;
  final Widget body;

  const MinimalPage({
    required this.title,
    required this.icon,
    required this.body,
  });
}
