import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/biometric_service.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _biometricAvailable = false;
  bool _biometricEnabled = false;
  bool _biometricLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBiometricState();
  }

  Future<void> _loadBiometricState() async {
    final biometric = ref.read(biometricServiceProvider);
    final available = await biometric.isAvailable();
    final enabled = await biometric.isEnabled();
    if (mounted) {
      setState(() {
        _biometricAvailable = available;
        _biometricEnabled = enabled;
        _biometricLoading = false;
      });
    }
  }

  Future<void> _toggleBiometric(bool value) async {
    final biometric = ref.read(biometricServiceProvider);

    if (value) {
      // Verify identity before enabling
      final authenticated = await biometric.authenticate(
        reason: 'Verify your identity to enable biometric login',
      );
      if (!authenticated) return;
    }

    await biometric.setEnabled(value);
    if (mounted) setState(() => _biometricEnabled = value);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Profile', style: GoogleFonts.manrope(fontWeight: FontWeight.w800)),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(authProvider.notifier).checkStatus(),
        color: AppColors.primary,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 100),
          children: [
            // Hero Profile Section
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 54,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    child: Text(
                      authState.fullName?.isNotEmpty == true
                          ? authState.fullName![0].toUpperCase()
                          : '?',
                      style: GoogleFonts.manrope(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    authState.fullName ?? 'User',
                    style: GoogleFonts.manrope(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.5),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    authState.email ?? '',
                    style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  _buildRoleBadge(authState.isSeller),
                ],
              ),
            ),
            const SizedBox(height: 48),

            _buildGroupTitle('MY ACCOUNT'),
            _buildSettingsGroup([
              _buildListTile(context, Icons.person_outline_rounded, 'Account Details', () => context.push('/account_details')),
              _buildListTile(context, Icons.lock_outline_rounded, 'Change Password', () => context.push('/account_details')),
              _buildListTile(context, Icons.account_balance_wallet_outlined, 'Wallet & Transactions', () => context.go('/wallet')),
              if (authState.isSeller)
                _buildListTile(context, Icons.space_dashboard_outlined, 'Seller Dashboard', () => context.push('/dashboard/seller')),
              if (authState.isSeller)
                _buildListTile(context, Icons.storefront_rounded, 'My Auctions (Seller)', () => context.push('/my_auctions')),
              if (authState.isSeller)
                _buildListTile(context, Icons.query_stats_rounded, 'Bids Management', () => context.push('/auctions/management/bids')),
              if (!authState.isSeller)
                _buildListTile(context, Icons.history_rounded, 'My Bids', () => context.go('/my_bids')),
              if (!authState.isSeller)
                _buildListTile(context, Icons.emoji_events_outlined, 'Won Auctions', () => context.push('/my_bids/won')),
            ]),
            
            const SizedBox(height: 32),
            
            _buildGroupTitle('SECURITY'),
            if (!_biometricLoading && _biometricAvailable)
              _buildSettingsGroup([
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.fingerprint_rounded, color: AppColors.primary, size: 20),
                  ),
                  title: Text('Biometric Login', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
                  subtitle: Text(
                    _biometricEnabled ? 'Enabled' : 'Use fingerprint or face to log in',
                    style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 12),
                  ),
                  trailing: Switch.adaptive(
                    value: _biometricEnabled,
                    onChanged: _toggleBiometric,
                    activeColor: AppColors.primary,
                  ),
                ),
              ]),
            if (!_biometricLoading && _biometricAvailable) const SizedBox(height: 32),

            _buildGroupTitle('SYSTEM'),
            _buildSettingsGroup([
              _buildListTile(context, Icons.notifications_none_rounded, 'Notifications', () {}),
              _buildListTile(context, Icons.help_outline_rounded, 'Help & Support', () {}),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: AppColors.errorContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.logout_rounded, color: AppColors.error, size: 20),
                ),
                title: Text('Log Out', style: GoogleFonts.inter(color: AppColors.error, fontWeight: FontWeight.w700)),
                onTap: () => ref.read(authProvider.notifier).logout(),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleBadge(bool isSeller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: isSeller ? AppColors.primaryContainer : AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        isSeller ? 'SELLER' : 'BUYER',
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w900,
          color: isSeller ? AppColors.onPrimaryContainer : AppColors.textPrimary,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildGroupTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListTile(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.outlineVariant, size: 20),
      onTap: onTap,
    );
  }
}
