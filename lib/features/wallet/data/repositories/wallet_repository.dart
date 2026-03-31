import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_response.dart';
import '../models/wallet_model.dart';

class WalletRepository {
  final Dio _dio;

  WalletRepository(this._dio);

  Future<WalletModel> getWallet() async {
    final response = await _dio.get('/api/wallet');
    final apiResponse = ApiResponse<WalletModel>.fromJson(
      response.data,
      (json) => WalletModel.fromJson(json as Map<String, dynamic>),
    );
    if (apiResponse.success && apiResponse.data != null) {
      return apiResponse.data!;
    }
    throw Exception(apiResponse.message ?? 'Unable to load wallet information');
  }

  Future<String> deposit(double amount) async {
    try {
      final response = await _dio.post(
        '/api/wallet/top-up',
        data: {'amount': amount},
      );
      if (response.data['success'] == true) {
         return response.data['message']?.toString() ?? 'Top-up successful.';
      }
      throw Exception(response.data['message'] ?? 'Top-up failed');
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Unable to connect to the top-up service');
    }
  }

  Future<void> payForAuction(int auctionId) async {
    try {
      final initializeResponse = await _dio.post('/api/transactions/$auctionId');
      if (initializeResponse.data['success'] != true) {
        throw Exception(initializeResponse.data['message']);
      }

      final transactionId = (initializeResponse.data['data']?['id'] as num?)?.toInt();
      if (transactionId == null) {
        throw Exception('Payment transaction not found');
      }

      final payResponse = await _dio.post('/api/transactions/$transactionId/pay');
      if (payResponse.data['success'] != true) {
        throw Exception(payResponse.data['message']);
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Server connection error while processing payment');
    }
  }
}

final walletRepositoryProvider = Provider<WalletRepository>((ref) => WalletRepository(ref.watch(dioProvider)));

final walletProvider = FutureProvider.autoDispose<WalletModel>((ref) {
  return ref.watch(walletRepositoryProvider).getWallet();
});
