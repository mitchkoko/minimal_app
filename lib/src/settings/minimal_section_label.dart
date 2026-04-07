import 'package:flutter/material.dart';

/// A section label for grouping settings tiles.
///
/// ```dart
/// MinimalSectionLabel(title: 'GENERAL')
/// ```
class MinimalSectionLabel extends StatelessWidget {
  final String title;

  const MinimalSectionLabel({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(color: Theme.of(context).colorScheme.primary),
    );
  }
}
