import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({
    required this.navigationShell,
    required this.isSeller,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final bool isSeller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Required for Glassmorphism to show content behind
      body: navigationShell,
      bottomNavigationBar: _buildGlassNavBar(context),
    );
  }

  Widget _buildGlassNavBar(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 24), // Floating look
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            color: AppColors.surface.withOpacity(0.85),
            child: BottomNavigationBar(
              currentIndex: navigationShell.currentIndex,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.gavel_outlined),
                  activeIcon: Icon(Icons.gavel),
                  label: 'Auctions',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    isSeller ? Icons.space_dashboard_outlined : Icons.history_outlined,
                  ),
                  activeIcon: Icon(
                    isSeller ? Icons.space_dashboard_rounded : Icons.history,
                  ),
                  label: isSeller ? 'Manage' : 'My Bids',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  activeIcon: Icon(Icons.account_balance_wallet),
                  label: 'Wallet',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
              onTap: (index) => _onTap(context, index),
              showUnselectedLabels: true,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
            ),
          ),
        ),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
