import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/secure_storage_provider.dart';

enum AuthStatus { initial, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final String? email;
  final String? fullName;
  final List<String>? role;

  AuthState({
    required this.status,
    this.email,
    this.fullName,
    this.role,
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

          state = AuthState(
            status: AuthStatus.authenticated,
            email: data['email'] ?? data['username'],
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
    state = AuthState(
      status: AuthStatus.authenticated,
      email: email,
      fullName: fullName,
      role: _normalizeRoles(roles),
    );
  }

  Future<void> logout() async {
    await ref.read(tokenStorageProvider).deleteToken();
    state = AuthState(status: AuthStatus.unauthenticated);
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
