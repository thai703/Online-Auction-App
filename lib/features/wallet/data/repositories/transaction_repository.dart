import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_response.dart';
import '../models/auction_transaction.dart';

class TransactionRepository {
  final Dio _dio;

  TransactionRepository(this._dio);

  /// Fetch won auctions that are still pending payment.
  /// Also serves as the general purchase history source.
  Future<List<AuctionTransaction>> getMyPurchases() async {
    final response = await _dio.get('/api/transactions');
    final apiResponse = ApiResponse<List<AuctionTransaction>>.fromJson(
      response.data,
      (json) => (json as List).map((i) => AuctionTransaction.fromJson(i as Map<String, dynamic>)).toList(),
    );

    if (apiResponse.success && apiResponse.data != null) {
      return apiResponse.data!;
    }
    throw Exception(apiResponse.message ?? 'Unable to load purchase history');
  }

  /// Initialize a transaction for a recently ended auction when needed.
  Future<AuctionTransaction> initializeTransaction(int auctionId) async {
    final response = await _dio.post('/api/transactions/$auctionId');
    final apiResponse = ApiResponse<AuctionTransaction>.fromJson(
      response.data,
      (json) => AuctionTransaction.fromJson(json as Map<String, dynamic>),
    );
    if (apiResponse.success && apiResponse.data != null) {
      return apiResponse.data!;
    }
    throw Exception(apiResponse.message ?? 'Unable to initialize the order');
  }

  /// Pay for a transaction using the wallet balance.
  Future<void> payWithWallet(int transactionId) async {
    final response = await _dio.post('/api/transactions/$transactionId/pay');
    final apiResponse = ApiResponse<void>.fromJson(
      response.data,
      (json) => null,
    );
    if (!apiResponse.success) {
      throw Exception(apiResponse.message ?? 'Payment failed');
    }
  }
}

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) => TransactionRepository(ref.watch(dioProvider)));

final purchaseHistoryProvider = FutureProvider.autoDispose<List<AuctionTransaction>>((ref) {
  return ref.watch(transactionRepositoryProvider).getMyPurchases();
});

final pendingPaymentsProvider = FutureProvider.autoDispose<List<AuctionTransaction>>((ref) async {
  final list = await ref.watch(purchaseHistoryProvider.future);
  // Keep only orders that still need payment.
  return list.where((t) => t.status == 'PENDING').toList();
});
