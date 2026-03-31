import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_response.dart';
import '../models/auction_detail_result.dart';
import '../models/auction_model.dart';

// Record type for provider family key (value-equality, prevents infinite rebuild)
typedef AuctionQuery = ({String keyword, String visibility, int page, int size});

class AuctionRepository {
  final Dio _dio;
  AuctionRepository(this._dio);

  Future<PageResponse<AuctionModel>> getAuctions({
    int page = 0,
    int size = 10,
    String keyword = '',
    String visibility = '',
    String sort = '',
  }) async {
    try {
      final response = await _dio.get(
        '/api/auctions',
        queryParameters: {
          'page': page,
          'size': size,
          if (keyword.isNotEmpty) 'keyword': keyword,
          if (visibility.isNotEmpty) 'visibility': visibility,
          if (sort.isNotEmpty) 'sort': sort,
        },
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
      throw Exception(apiResponse.message ?? 'Failed to load auctions');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<AuctionDetailResult> getAuctionDetail(int id) async {
    try {
      final response = await _dio.get('/api/auctions/$id');
      final apiResponse = ApiResponse<AuctionDetailResult>.fromJson(
        response.data,
        (json) {
          return AuctionDetailResult.fromJson(json as Map<String, dynamic>);
        },
      );
      if (apiResponse.success && apiResponse.data != null) {
        return apiResponse.data!;
      }
      throw Exception(apiResponse.message ?? 'Failed to load auction detail');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<String> unlockPrivateAuction(int id, String accessCode) async {
    try {
      final response = await _dio.post(
        '/api/auctions/$id/unlock',
        data: {'accessCode': accessCode},
      );
      if (response.data['success'] == true) {
        return response.data['message']?.toString() ??
            'Auction unlocked successfully.';
      }
      throw Exception(response.data['message'] ?? 'Failed to unlock auction');
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to unlock auction');
    }
  }
}

final auctionRepositoryProvider = Provider<AuctionRepository>((ref) {
  return AuctionRepository(ref.watch(dioProvider));
});

final auctionsListProvider = FutureProvider.autoDispose.family<PageResponse<AuctionModel>, AuctionQuery>((ref, query) {
  final repo = ref.watch(auctionRepositoryProvider);
  return repo.getAuctions(
    page: query.page,
    size: query.size,
    keyword: query.keyword,
    visibility: query.visibility,
  );
});
