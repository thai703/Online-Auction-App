import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../models/dashboard_model.dart';

class DashboardRepository {
  final Dio _dio;
  DashboardRepository(this._dio);

  Future<BuyerDashboardModel> getBuyerDashboard() async {
    final response = await _dio.get('/api/dashboard');
    final data = response.data['data'] as Map<String, dynamic>?;
    if (response.data['success'] != true || data == null) {
      throw Exception(response.data['message'] ?? 'Failed to load buyer dashboard');
    }

    return BuyerDashboardModel(
      participatingAuctions: _readInt(data['activeAuctionsParticipating']),
      highestBidderCount: _readInt(data['auctionsAsHighestBidder']),
      wonCount: _readInt(data['totalAuctionsWon']),
      totalSpent: _readDouble(data['totalMoneySpent']),
      watched: _readInt(data['watchedAuctionsCount']),
    );
  }

  Future<SellerDashboardModel> getSellerDashboard() async {
    final response = await _dio.get('/api/dashboard');
    final data = response.data['data'] as Map<String, dynamic>?;
    if (response.data['success'] != true || data == null) {
      throw Exception(response.data['message'] ?? 'Failed to load seller dashboard');
    }

    return SellerDashboardModel(
      activeAuctions: _readInt(data['activeAuctionsCount']),
      successfulAuctions: _readInt(data['successfulAuctionsCount']),
      totalSales: _readDouble(data['totalSales']),
    );
  }

  int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  double _readDouble(Object? value) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(dioProvider));
});

final buyerDashboardProvider = FutureProvider.autoDispose<BuyerDashboardModel>((ref) {
  return ref.watch(dashboardRepositoryProvider).getBuyerDashboard();
});

final sellerDashboardProvider = FutureProvider.autoDispose<SellerDashboardModel>((ref) {
  return ref.watch(dashboardRepositoryProvider).getSellerDashboard();
});
