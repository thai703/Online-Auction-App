import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_response.dart';
import '../models/bid_model.dart';
import '../models/bid_request.dart';
import '../../../auctions/data/models/auction_model.dart';
import '../models/user_bid_group_response.dart';

typedef BidQuery = ({int page, int size});

class BidRepository {
  final Dio _dio;

  BidRepository(this._dio);

  Future<BidModel> placeBid(BidRequest request) async {
    try {
      final response = await _dio.post('/api/bids', data: request.toJson());
      final apiResponse = ApiResponse<BidModel>.fromJson(
        response.data,
        (json) => BidModel.fromJson(json as Map<String, dynamic>),
      );
      if (apiResponse.success && apiResponse.data != null) {
        return apiResponse.data!;
      }
      throw Exception(apiResponse.message ?? 'Failed to place bid');
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Network error');
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<PageResponse<UserBidGroupResponse>> getMyBids({int page = 0, int size = 10}) async {
    try {
      final response = await _dio.get('/api/bids/my', queryParameters: {'page': page, 'size': size});
      return _parseBidGroupPage(response);
    } catch (e) {
      throw Exception('Failed to load bids: $e');
    }
  }

  Future<PageResponse<AuctionModel>> getWonAuctions({int page = 0, int size = 10}) async {
    try {
      final response = await _dio.get('/api/bids/won', queryParameters: {'page': page, 'size': size});
      final apiResponse = ApiResponse<PageResponse<AuctionModel>>.fromJson(
        response.data,
        (json) => PageResponse<AuctionModel>.fromJson(
          json as Map<String, dynamic>,
          (item) => AuctionModel.fromJson(item as Map<String, dynamic>),
        ),
      );
      return apiResponse.data ?? const PageResponse<AuctionModel>();
    } catch (e) {
      throw Exception('Failed to load won auctions: $e');
    }
  }

  Future<List<BidModel>> getActiveBids() async {
    try {
      final response = await _dio.get('/api/bids/active');
      final apiResponse = ApiResponse<List<BidModel>>.fromJson(
        response.data,
        (json) => (json as List<dynamic>).map((e) => BidModel.fromJson(e as Map<String, dynamic>)).toList(),
      );
      return apiResponse.data ?? [];
    } catch (e) {
      throw Exception('Failed to load active bids: $e');
    }
  }

  PageResponse<UserBidGroupResponse> _parseBidGroupPage(Response response) {
    final apiResponse = ApiResponse<PageResponse<UserBidGroupResponse>>.fromJson(
      response.data,
      (json) => PageResponse<UserBidGroupResponse>.fromJson(
        json as Map<String, dynamic>,
        (item) => UserBidGroupResponse.fromJson(item as Map<String, dynamic>),
      ),
    );
    if (apiResponse.success && apiResponse.data != null) {
      return apiResponse.data!;
    }
    throw Exception(apiResponse.message ?? 'Error');
  }
}

final bidRepositoryProvider = Provider<BidRepository>((ref) => BidRepository(ref.watch(dioProvider)));

final myBidsProvider = FutureProvider.autoDispose.family<PageResponse<UserBidGroupResponse>, BidQuery>((ref, query) {
  return ref.watch(bidRepositoryProvider).getMyBids(page: query.page, size: query.size);
});

final wonAuctionsProvider = FutureProvider.autoDispose.family<PageResponse<AuctionModel>, BidQuery>((ref, query) {
  return ref.watch(bidRepositoryProvider).getWonAuctions(page: query.page, size: query.size);
});
