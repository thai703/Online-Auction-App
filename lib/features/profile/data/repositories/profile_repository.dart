import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../models/profile_model.dart';

class ProfileRepository {
  final Dio _dio;
  ProfileRepository(this._dio);

  Future<ProfileModel> getProfile() async {
    try {
      final response = await _dio.get('/api/profile');
      final data = response.data['data'] as Map<String, dynamic>?;
      if (response.data['success'] != true || data == null) {
        throw Exception(response.data['message'] ?? 'Unable to load profile information');
      }

      return ProfileModel(
        id: _readInt(data['id']),
        email: data['email']?.toString() ?? '',
        fullName: data['fullName']?.toString() ?? '',
        phone: data['phoneNumber']?.toString(),
        roles: _readRoles(data),
      );
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  List<String> _readRoles(Map<String, dynamic> data) {
    if (data['roles'] is List) {
      return (data['roles'] as List)
          .map(_normalizeRole)
          .where((role) => role.isNotEmpty)
          .toList();
    }
    if (data['role'] != null) {
      final normalized = _normalizeRole(data['role']);
      return normalized.isEmpty ? const [] : [normalized];
    }
    return const [];
  }

  String _normalizeRole(Object? role) {
    return role
            ?.toString()
            .trim()
            .toLowerCase()
            .replaceFirst(RegExp(r'^role_'), '') ??
        '';
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.watch(dioProvider));
});

final profileFutureProvider = FutureProvider<ProfileModel>((ref) {
  return ref.watch(profileRepositoryProvider).getProfile();
});
