import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import '../models/verify_request.dart';

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post('/api/auth/login', data: request.toJson());
      return LoginResponse.fromJson(response.data['data']); // Assuming same wrapper as others
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Login failed');
    }
  }

  Future<void> register(RegisterRequest request) async {
    try {
      final response = await _dio.post('/api/auth/register', data: request.toJson());
      if (response.data['success'] != true) {
        throw Exception(response.data['message'] ?? 'Registration failed');
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Registration error');
    }
  }

  Future<void> verifyCode(VerifyRequest request) async {
    try {
      final response = await _dio.post('/api/auth/verify', data: request.toJson());
      if (response.data['success'] != true) {
        throw Exception(response.data['message'] ?? 'Verification failed');
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Verification error');
    }
  }

  Future<LoginResponse> loginWithGoogle(String idToken) async {
    try {
      final response = await _dio.post('/api/auth/google', data: {'idToken': idToken});
      return LoginResponse.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Google login failed');
    }
  }

  Future<String> forgotPassword(String email) async {
    try {
      final response = await _dio.post(
        '/api/auth/forgot-password',
        data: {'email': email},
      );
      return response.data['message']?.toString() ??
          'If an account exists with that email, a reset link has been sent.';
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Unable to send reset email');
    }
  }

  Future<String> resendVerification(String email) async {
    try {
      final response = await _dio.post(
        '/api/auth/resend-verification',
        data: {'email': email},
      );
      if (response.data['success'] != true) {
        throw Exception(response.data['message'] ?? 'Unable to resend verification code');
      }
      return response.data['message']?.toString() ??
          'A new verification code has been sent to your email.';
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Unable to resend verification code',
      );
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(dioProvider));
});
