import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_response.dart';
import '../models/auction_model.dart';
import '../../../bids/data/models/bid_model.dart';
import '../../../bids/data/models/seller_bid_overview_model.dart';

typedef SellerAuctionQuery = ({int page, int size, String status});

class SellerAuctionRepository {
  final Dio _dio;

  SellerAuctionRepository(this._dio);

  Future<PageResponse<AuctionModel>> getMyAuctions({int page = 0, int size = 10, String status = ''}) async {
    final response = await _dio.get(
      '/api/seller/auctions',
      queryParameters: {'page': page, 'size': size, if (status.isNotEmpty) 'status': status},
    );
     final apiResponse = ApiResponse<PageResponse<AuctionModel>>.fromJson(
        response.data,
        (json) => PageResponse<AuctionModel>.fromJson(
          json as Map<String, dynamic>,
          (item) => AuctionModel.fromJson(item as Map<String, dynamic>),
        ),
      );
      if (apiResponse.success && apiResponse.data != null) {
        return apiResponse.data!;
      }
      throw Exception(apiResponse.message ?? 'Failed to load seller auctions');
  }

  Future<AuctionModel> createOrUpdateAuction({
    int? id,
    required String productName,
    required String description,
    required double startingPrice,
    required DateTime endTime,
    required String visibility,
    String? accessCode,
    required String action,
    XFile? imageFile,
  }) async {
    final formData = FormData.fromMap({
      'productName': productName,
      'description': description,
      'startingPrice': startingPrice.toString(),
      'endTime': DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(endTime),
      'visibility': visibility,
      if (accessCode != null && accessCode.isNotEmpty) 'accessCode': accessCode,
      'action': action,
    });

    if (imageFile != null) {
      formData.files.add(MapEntry(
        'imageFile',
        await MultipartFile.fromFile(imageFile.path, filename: imageFile.name),
      ));
    }

    try {
      Response response;
      if (id == null) {
        response = await _dio.post(
          '/api/seller/auctions',
          data: formData,
        );
      } else {
        response = await _dio.put(
          '/api/seller/auctions/$id',
          data: formData,
        );
      }

      final rawData = response.data is String
          ? jsonDecode(response.data as String)
          : response.data;

      final apiResponse = ApiResponse<AuctionModel>.fromJson(
        rawData as Map<String, dynamic>,
        (json) => AuctionModel.fromJson(json as Map<String, dynamic>),
      );

      if (apiResponse.success && apiResponse.data != null) {
        return apiResponse.data!;
      }
      throw Exception(apiResponse.message ?? 'Operation failed');
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Network error');
    }
  }

  Future<void> deleteDraftAuction(int id) async {
    final response = await _dio.delete('/api/seller/auctions/$id');
    if (response.data['success'] != true) {
      throw Exception(response.data['message']);
    }
  }

  Future<List<BidModel>> getAuctionBids(int auctionId) async {
    final response = await _dio.get('/api/seller/auctions/$auctionId/bids');
    final apiResponse = ApiResponse<List<BidModel>>.fromJson(
        response.data,
        (json) => (json as List).map((i) => BidModel.fromJson(i as Map<String, dynamic>)).toList(),
    );
    if (apiResponse.success && apiResponse.data != null) {
      return apiResponse.data!;
    }
    throw Exception(apiResponse.message ?? 'Failed to fetch bids');
  }

  Future<List<SellerBidOverviewModel>> getManagedBids({String filter = 'all'}) async {
    final normalizedFilter = filter.trim().toLowerCase();
    final backendStatus = switch (normalizedFilter) {
      'active' => 'ACTIVE',
      'ended' => 'ENDED',
      _ => null,
    };

    final response = await _dio.get(
      '/api/seller/bids',
      queryParameters: {if (backendStatus case final status?) 'status': status},
    );
    final apiResponse = ApiResponse<List<SellerBidOverviewModel>>.fromJson(
      response.data,
      (json) => (json as List)
          .map(
            (item) => SellerBidOverviewModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
    if (apiResponse.success && apiResponse.data != null) {
      return apiResponse.data!;
    }
    throw Exception(apiResponse.message ?? 'Failed to fetch seller bid management data');
  }
}

final sellerAuctionRepositoryProvider = Provider<SellerAuctionRepository>((ref) => SellerAuctionRepository(ref.watch(dioProvider)));

final sellerAuctionsListProvider = FutureProvider.autoDispose.family<PageResponse<AuctionModel>, SellerAuctionQuery>((ref, query) {
  return ref.watch(sellerAuctionRepositoryProvider).getMyAuctions(
    page: query.page, 
    size: query.size, 
    status: query.status,
  );
});
