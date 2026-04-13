import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../storage/secure_storage_provider.dart';

const _biometricEnabledPrefix = 'biometric_enabled_';
const _currentUserKey = 'biometric_current_user';

class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();
  final FlutterSecureStorage _storage;

  BiometricService(this._storage);

  /// Check if biometric hardware is available and at least one biometric is enrolled
  Future<bool> isAvailable() async {
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final isDeviceSupported = await _auth.isDeviceSupported();
      return canCheck && isDeviceSupported;
    } catch (_) {
      return false;
    }
  }

  /// Get available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } catch (_) {
      return [];
    }
  }

  /// Prompt biometric authentication
  Future<bool> authenticate({String reason = 'Verify your identity to continue'}) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false, // allows PIN/pattern fallback
        ),
      );
    } catch (_) {
      return false;
    }
  }

  /// Set current user email for per-user biometric preference
  Future<void> setCurrentUser(String email) async {
    await _storage.write(key: _currentUserKey, value: email);
  }

  /// Clear current user on logout
  Future<void> clearCurrentUser() async {
    await _storage.delete(key: _currentUserKey);
  }

  /// Check if current user has enabled biometric login
  Future<bool> isEnabled() async {
    final user = await _storage.read(key: _currentUserKey);
    if (user == null) return false;
    final value = await _storage.read(key: '$_biometricEnabledPrefix$user');
    return value == 'true';
  }

  /// Enable or disable biometric login for current user
  Future<void> setEnabled(bool enabled) async {
    final user = await _storage.read(key: _currentUserKey);
    if (user == null) return;
    await _storage.write(key: '$_biometricEnabledPrefix$user', value: enabled.toString());
  }
}

final biometricServiceProvider = Provider<BiometricService>((ref) {
  return BiometricService(ref.watch(secureStorageProvider));
});
