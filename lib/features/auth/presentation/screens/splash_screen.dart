import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/biometric_service.dart';
import '../../../../core/storage/secure_storage_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  String _statusText = 'Checking authentication...';
  bool _biometricFailed = false;

  @override
  void initState() {
    super.initState();
    _initAuth();
  }

  Future<void> _initAuth() async {
    // Check if there's a token first — no token means go straight to login
    final token = await ref.read(tokenStorageProvider).getToken();
    if (token == null) {
      if (mounted) setState(() => _statusText = 'Redirecting to login...');
      await ref.read(authProvider.notifier).checkStatus();
      return;
    }

    final biometric = ref.read(biometricServiceProvider);
    final biometricEnabled = await biometric.isEnabled();
    final biometricAvailable = await biometric.isAvailable();

    if (biometricEnabled && biometricAvailable) {
      if (mounted) setState(() => _statusText = 'Verifying identity...');
      final success = await ref.read(authProvider.notifier).tryBiometricLogin();
      if (success) return;

      // Biometric enabled but failed/cancelled → block access, show retry
      if (mounted) {
        setState(() {
          _biometricFailed = true;
          _statusText = 'Authentication required';
        });
      }
      return;
    }

    // No biometric → normal token check
    if (mounted) setState(() => _statusText = 'Checking authentication...');
    await ref.read(authProvider.notifier).checkStatus();
  }

  Future<void> _retryBiometric() async {
    setState(() {
      _biometricFailed = false;
      _statusText = 'Verifying identity...';
    });
    final success = await ref.read(authProvider.notifier).tryBiometricLogin();
    if (success) return;

    if (mounted) {
      setState(() {
        _biometricFailed = true;
        _statusText = 'Authentication required';
      });
    }
  }

  Future<void> _usePassword() async {
    // Set flag so login screen knows to hide Google button
    ref.read(authProvider.notifier).logoutForBiometricBypass();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00152A), AppColors.primary],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _biometricFailed ? Icons.fingerprint_rounded : Icons.gavel_rounded,
                  size: 50,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                _biometricFailed ? 'Locked' : 'Auction System',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _biometricFailed
                    ? 'Verify your identity to continue'
                    : 'The Digital Concierge',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.7),
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(flex: 3),
              if (_biometricFailed) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: _retryBiometric,
                          icon: const Icon(Icons.fingerprint_rounded),
                          label: const Text('Try Again', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: _usePassword,
                        child: Text(
                          'Use Password Instead',
                          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      const CircularProgressIndicator(color: Colors.white),
                      const SizedBox(height: 16),
                      Text(
                        _statusText,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
