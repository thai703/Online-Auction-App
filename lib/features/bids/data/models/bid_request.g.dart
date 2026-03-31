// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bid_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BidRequest _$BidRequestFromJson(Map<String, dynamic> json) => _BidRequest(
  auctionId: (json['auctionId'] as num).toInt(),
  amount: (json['amount'] as num).toDouble(),
);

Map<String, dynamic> _$BidRequestToJson(_BidRequest instance) =>
    <String, dynamic>{
      'auctionId': instance.auctionId,
      'amount': instance.amount,
    };
