// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auction_transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuctionTransaction _$AuctionTransactionFromJson(Map<String, dynamic> json) =>
    _AuctionTransaction(
      id: (json['id'] as num).toInt(),
      itemName: json['itemName'] as String,
      itemDescription: json['itemDescription'] as String?,
      price: (json['price'] as num).toDouble(),
      status: json['status'] as String,
      transactionDate: json['transactionDate'] == null
          ? null
          : DateTime.parse(json['transactionDate'] as String),
      auctionId: (json['auctionId'] as num).toInt(),
      buyerId: (json['buyerId'] as num?)?.toInt(),
      buyerName: json['buyerName'] as String?,
      buyerEmail: json['buyerEmail'] as String?,
      sellerId: (json['sellerId'] as num?)?.toInt(),
      sellerName: json['sellerName'] as String?,
      sellerEmail: json['sellerEmail'] as String?,
    );

Map<String, dynamic> _$AuctionTransactionToJson(_AuctionTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemName': instance.itemName,
      'itemDescription': instance.itemDescription,
      'price': instance.price,
      'status': instance.status,
      'transactionDate': instance.transactionDate?.toIso8601String(),
      'auctionId': instance.auctionId,
      'buyerId': instance.buyerId,
      'buyerName': instance.buyerName,
      'buyerEmail': instance.buyerEmail,
      'sellerId': instance.sellerId,
      'sellerName': instance.sellerName,
      'sellerEmail': instance.sellerEmail,
    };
