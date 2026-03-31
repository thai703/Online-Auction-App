// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bid_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BidModel _$BidModelFromJson(Map<String, dynamic> json) => _BidModel(
  id: (json['id'] as num).toInt(),
  amount: (json['amount'] as num).toDouble(),
  bidTime: json['bidTime'] == null
      ? null
      : DateTime.parse(json['bidTime'] as String),
  bidderId: (json['bidderId'] as num?)?.toInt(),
  bidderName: json['bidderName'] as String?,
  auctionId: (json['auctionId'] as num?)?.toInt(),
  productName: json['productName'] as String?,
  auctionStatus: json['auctionStatus'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$BidModelToJson(_BidModel instance) => <String, dynamic>{
  'id': instance.id,
  'amount': instance.amount,
  'bidTime': instance.bidTime?.toIso8601String(),
  'bidderId': instance.bidderId,
  'bidderName': instance.bidderName,
  'auctionId': instance.auctionId,
  'productName': instance.productName,
  'auctionStatus': instance.auctionStatus,
  'status': instance.status,
};
