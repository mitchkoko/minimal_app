import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../app/minimal_page.dart';
import '../components/minimal_dialog.dart';
import 'minimal_drawer_tile.dart';

/// Internal drawer used by [MinimalApp].
/// Auto-generated from the pages list.
class MinimalDrawer extends StatelessWidget {
  final List<MinimalPage> pages;
  final int currentIndex;
  final ValueChanged<int> onPageSelected;
  final VoidCallback onLogout;
  final Widget? logo;

  const MinimalDrawer({
    super.key,
    required this.pages,
    required this.currentIndex,
    required this.onPageSelected,
    required this.onLogout,
    this.logo,
  });

  void _confirmLogout(BuildContext context) {
    Navigator.pop(context);
    MinimalDialog.showConfirmation(
      context,
      title: 'Logout',
      description: 'Are you sure you want to logout?',
      icon: Icons.logout,
      confirmLabel: 'Logout',
      isDestructive: true,
      onConfirm: onLogout,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Drawer(
      backgroundColor: cs.surface,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            // Logo or default icon with glow
            logo ?? _buildDefaultHeader(cs),

            const SizedBox(height: 64),

            // Divider
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              color: cs.onSurface.withAlpha(12),
            ),

            const SizedBox(height: 12),

            // Page tiles
            for (int i = 0; i < pages.length; i++)
              MinimalDrawerTile(
                title: pages[i].title,
                icon: pages[i].icon,
                onTap: () {
                  HapticFeedback.lightImpact();
                  Navigator.pop(context);
                  onPageSelected(i);
                },
              ),

            const Spacer(),

            // Logout
            MinimalDrawerTile(
              title: 'Log out',
              icon: Icons.logout_rounded,
              isDestructive: true,
              onTap: () => _confirmLogout(context),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultHeader(ColorScheme cs) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.inversePrimary.withAlpha(25),
            boxShadow: [
              BoxShadow(
                color: cs.inversePrimary.withAlpha(40),
                blurRadius: 40,
                spreadRadius: 8,
              ),
            ],
          ),
        ),
        Icon(
          Icons.diamond_outlined,
          size: 38,
          color: cs.inversePrimary,
        ),
      ],
    );
  }
}
