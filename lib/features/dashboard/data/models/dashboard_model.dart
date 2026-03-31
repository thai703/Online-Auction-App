import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_model.freezed.dart';
part 'dashboard_model.g.dart';

@freezed
abstract class BuyerDashboardModel with _$BuyerDashboardModel {
  const factory BuyerDashboardModel({
    @Default(0) int participatingAuctions,
    @Default(0) int highestBidderCount,
    @Default(0) int wonCount,
    @Default(0.0) double totalSpent,
    @Default(0) int watched,
  }) = _BuyerDashboardModel;

  factory BuyerDashboardModel.fromJson(Map<String, dynamic> json) => _$BuyerDashboardModelFromJson(json);
}

@freezed
abstract class SellerDashboardModel with _$SellerDashboardModel {
  const factory SellerDashboardModel({
    @Default(0) int activeAuctions,
    @Default(0) int successfulAuctions,
    @Default(0.0) double totalSales,
  }) = _SellerDashboardModel;

  factory SellerDashboardModel.fromJson(Map<String, dynamic> json) => _$SellerDashboardModelFromJson(json);
}
