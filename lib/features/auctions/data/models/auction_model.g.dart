// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuctionModel _$AuctionModelFromJson(Map<String, dynamic> json) =>
    _AuctionModel(
      id: (json['id'] as num).toInt(),
      productName: json['productName'] as String,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      sellerName: json['sellerName'] as String?,
      sellerEmail: json['sellerEmail'] as String?,
      sellerPhone: json['sellerPhone'] as String?,
      sellerId: (json['sellerId'] as num?)?.toInt(),
      winnerName: json['winnerName'] as String?,
      winnerId: (json['winnerId'] as num?)?.toInt(),
      startingPrice: (json['startingPrice'] as num).toDouble(),
      currentPrice: (json['currentPrice'] as num?)?.toDouble(),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      visibility: json['visibility'] as String? ?? 'PUBLIC',
      status: json['status'] as String? ?? 'ACTIVE',
      bidCount: (json['bidCount'] as num?)?.toInt() ?? 0,
      bids:
          (json['bids'] as List<dynamic>?)
              ?.map((e) => BidModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AuctionModelToJson(_AuctionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productName': instance.productName,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'sellerName': instance.sellerName,
      'sellerEmail': instance.sellerEmail,
      'sellerPhone': instance.sellerPhone,
      'sellerId': instance.sellerId,
      'winnerName': instance.winnerName,
      'winnerId': instance.winnerId,
      'startingPrice': instance.startingPrice,
      'currentPrice': instance.currentPrice,
      'endTime': instance.endTime?.toIso8601String(),
      'visibility': instance.visibility,
      'status': instance.status,
      'bidCount': instance.bidCount,
      'bids': instance.bids,
    };
