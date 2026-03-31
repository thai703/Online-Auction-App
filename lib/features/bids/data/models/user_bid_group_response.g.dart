// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_bid_group_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserBidGroupResponse _$UserBidGroupResponseFromJson(
  Map<String, dynamic> json,
) => _UserBidGroupResponse(
  auctionId: (json['auctionId'] as num).toInt(),
  productName: json['productName'] as String?,
  auctionStatus: json['auctionStatus'] as String?,
  highestBid: (json['highestBid'] as num).toDouble(),
  latestBidTime: json['latestBidTime'] == null
      ? null
      : DateTime.parse(json['latestBidTime'] as String),
  bidHistory:
      (json['bidHistory'] as List<dynamic>?)
          ?.map((e) => BidModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$UserBidGroupResponseToJson(
  _UserBidGroupResponse instance,
) => <String, dynamic>{
  'auctionId': instance.auctionId,
  'productName': instance.productName,
  'auctionStatus': instance.auctionStatus,
  'highestBid': instance.highestBid,
  'latestBidTime': instance.latestBidTime?.toIso8601String(),
  'bidHistory': instance.bidHistory,
};
