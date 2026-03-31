import 'package:freezed_annotation/freezed_annotation.dart';
import 'bid_model.dart';

part 'user_bid_group_response.freezed.dart';
part 'user_bid_group_response.g.dart';

@freezed
abstract class UserBidGroupResponse with _$UserBidGroupResponse {
  const factory UserBidGroupResponse({
    required int auctionId,
    String? productName,
    String? auctionStatus,
    required double highestBid,
    DateTime? latestBidTime,
    @Default([]) List<BidModel> bidHistory,
  }) = _UserBidGroupResponse;

  factory UserBidGroupResponse.fromJson(Map<String, dynamic> json) => _$UserBidGroupResponseFromJson(json);
}
