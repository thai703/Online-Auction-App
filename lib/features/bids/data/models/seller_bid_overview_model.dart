import '../../../auctions/data/models/auction_model.dart';
import 'bid_model.dart';

class SellerBidOverviewModel {
  final AuctionModel auction;
  final List<BidModel> bids;
  final int uniqueBidderCount;

  const SellerBidOverviewModel({
    required this.auction,
    required this.bids,
    required this.uniqueBidderCount,
  });

  factory SellerBidOverviewModel.fromJson(Map<String, dynamic> json) {
    return SellerBidOverviewModel(
      auction: AuctionModel.fromJson(
        (json['auction'] as Map?)?.cast<String, dynamic>() ??
            const <String, dynamic>{},
      ),
      bids: ((json['bids'] as List?) ?? const [])
          .map((item) => BidModel.fromJson(
                (item as Map).cast<String, dynamic>(),
              ))
          .toList(),
      uniqueBidderCount: _readInt(json['uniqueBidderCount']),
    );
  }

  BidModel? get topBid => bids.isEmpty ? null : bids.first;

  static int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
