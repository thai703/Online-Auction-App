import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/secure_storage_provider.dart';
import '../../../../core/services/biometric_service.dart';

enum AuthStatus { initial, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final String? email;
  final String? fullName;
  final List<String>? role;
  final bool biometricBypass;

  AuthState({
    required this.status,
    this.email,
    this.fullName,
    this.role,
    this.biometricBypass = false,
  });

  bool get isSeller => role?.contains('seller') ?? false;
  bool get isAdmin => role?.contains('admin') ?? false;
}

String _normalizeRoleValue(Object? rawRole) {
  final normalized = rawRole
          ?.toString()
          .trim()
          .toLowerCase()
          .replaceFirst(RegExp(r'^role_'), '') ??
      '';
  return normalized;
}

List<String> _normalizeRoles(Iterable<dynamic>? rawRoles) {
  if (rawRoles == null) return const [];
  final normalized = rawRoles
      .map(_normalizeRoleValue)
      .where((role) => role.isNotEmpty)
      .toSet()
      .toList();
  normalized.sort();
  return normalized;
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    // We no longer trigger side-effects from build.
    // The checkStatus() should be called explicitly from SplashScreen or Login.
    return AuthState(status: AuthStatus.initial);
  }

  Future<void> checkStatus() async {
    final token = await ref.read(tokenStorageProvider).getToken();
    if (token == null) {
      state = AuthState(status: AuthStatus.unauthenticated);
      return;
    }

    try {
      final dio = ref.read(dioProvider);
      final response = await dio.get('/api/profile');
      
      if (response.statusCode == 200) {
        final data = response.data['data'];
        if (data != null) {
          // Flatten roles mapping (handle both role string and roles list)
          List<String> roles = [];
          if (data['roles'] is List) {
            roles = _normalizeRoles(data['roles'] as List);
          } else if (data['role'] != null) {
            roles = _normalizeRoles([data['role']]);
          }

          final email = data['email'] ?? data['username'];
          if (email != null) {
            await ref.read(biometricServiceProvider).setCurrentUser(email);
          }

          state = AuthState(
            status: AuthStatus.authenticated,
            email: email,
            fullName: data['fullName'] ?? data['fullname'] ?? data['name'],
            role: roles,
          );
        }
      } else {
        state = AuthState(status: AuthStatus.unauthenticated);
      }
    } catch (e) {
      state = AuthState(status: AuthStatus.unauthenticated);
    }
  }

  Future<void> loginSuccess(String token, String? email, String? fullName, List<String>? roles) async {
    await ref.read(tokenStorageProvider).saveToken(token);
    if (email != null) {
      await ref.read(biometricServiceProvider).setCurrentUser(email);
    }
    state = AuthState(
      status: AuthStatus.authenticated,
      email: email,
      fullName: fullName,
      role: _normalizeRoles(roles),
    );
  }

  /// Try biometric login: prompt biometric → if success, verify stored JWT
  /// Returns true if login succeeded, false otherwise
  Future<bool> tryBiometricLogin() async {
    final biometric = ref.read(biometricServiceProvider);

    // Check preconditions
    final enabled = await biometric.isEnabled();
    if (!enabled) return false;

    final available = await biometric.isAvailable();
    if (!available) return false;

    final token = await ref.read(tokenStorageProvider).getToken();
    if (token == null) return false;

    // Prompt biometric
    final authenticated = await biometric.authenticate(
      reason: 'Log in to Auction System',
    );
    if (!authenticated) return false;

    // Verify token is still valid by calling profile API
    try {
      final dio = ref.read(dioProvider);
      final response = await dio.get('/api/profile');

      if (response.statusCode == 200) {
        final data = response.data['data'];
        if (data != null) {
          List<String> roles = [];
          if (data['roles'] is List) {
            roles = _normalizeRoles(data['roles'] as List);
          } else if (data['role'] != null) {
            roles = _normalizeRoles([data['role']]);
          }

          final email = data['email'] ?? data['username'];
          if (email != null) {
            await ref.read(biometricServiceProvider).setCurrentUser(email);
          }

          state = AuthState(
            status: AuthStatus.authenticated,
            email: email,
            fullName: data['fullName'] ?? data['fullname'] ?? data['name'],
            role: roles,
          );
          return true;
        }
      }
    } catch (_) {
      // Token expired or invalid - fall through to normal login
    }
    return false;
  }

  Future<void> logout() async {
    await ref.read(tokenStorageProvider).deleteToken();
    await ref.read(biometricServiceProvider).clearCurrentUser();
    state = AuthState(status: AuthStatus.unauthenticated);
  }

  /// Logout triggered by biometric bypass - hides Google login on login screen
  Future<void> logoutForBiometricBypass() async {
    await ref.read(tokenStorageProvider).deleteToken();
    await ref.read(biometricServiceProvider).clearCurrentUser();
    state = AuthState(status: AuthStatus.unauthenticated, biometricBypass: true);
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
