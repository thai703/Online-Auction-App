// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BuyerDashboardModel _$BuyerDashboardModelFromJson(Map<String, dynamic> json) =>
    _BuyerDashboardModel(
      participatingAuctions:
          (json['participatingAuctions'] as num?)?.toInt() ?? 0,
      highestBidderCount: (json['highestBidderCount'] as num?)?.toInt() ?? 0,
      wonCount: (json['wonCount'] as num?)?.toInt() ?? 0,
      totalSpent: (json['totalSpent'] as num?)?.toDouble() ?? 0.0,
      watched: (json['watched'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BuyerDashboardModelToJson(
  _BuyerDashboardModel instance,
) => <String, dynamic>{
  'participatingAuctions': instance.participatingAuctions,
  'highestBidderCount': instance.highestBidderCount,
  'wonCount': instance.wonCount,
  'totalSpent': instance.totalSpent,
  'watched': instance.watched,
};

_SellerDashboardModel _$SellerDashboardModelFromJson(
  Map<String, dynamic> json,
) => _SellerDashboardModel(
  activeAuctions: (json['activeAuctions'] as num?)?.toInt() ?? 0,
  successfulAuctions: (json['successfulAuctions'] as num?)?.toInt() ?? 0,
  totalSales: (json['totalSales'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$SellerDashboardModelToJson(
  _SellerDashboardModel instance,
) => <String, dynamic>{
  'activeAuctions': instance.activeAuctions,
  'successfulAuctions': instance.successfulAuctions,
  'totalSales': instance.totalSales,
};
