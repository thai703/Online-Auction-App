import 'package:freezed_annotation/freezed_annotation.dart';

part 'bid_model.freezed.dart';
part 'bid_model.g.dart';

@freezed
abstract class BidModel with _$BidModel {
  const factory BidModel({
    required int id,
    required double amount,
    DateTime? bidTime,
    int? bidderId,
    String? bidderName,
    int? auctionId,
    String? productName,
    String? auctionStatus,
    String? status,
  }) = _BidModel;

  factory BidModel.fromJson(Map<String, dynamic> json) => _$BidModelFromJson(json);
}
