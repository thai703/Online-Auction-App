import 'package:freezed_annotation/freezed_annotation.dart';

part 'bid_request.freezed.dart';
part 'bid_request.g.dart';

@freezed
abstract class BidRequest with _$BidRequest {
  const factory BidRequest({
    required int auctionId,
    required double amount,
  }) = _BidRequest;

  factory BidRequest.fromJson(Map<String, dynamic> json) => _$BidRequestFromJson(json);
}
