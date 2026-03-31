import 'package:freezed_annotation/freezed_annotation.dart';

part 'auction_transaction.freezed.dart';
part 'auction_transaction.g.dart';

@freezed
abstract class AuctionTransaction with _$AuctionTransaction {
  const factory AuctionTransaction({
    required int id,
    required String itemName,
    String? itemDescription,
    required double price,
    required String status,
    DateTime? transactionDate,
    required int auctionId,
    int? buyerId,
    String? buyerName,
    String? buyerEmail,
    int? sellerId,
    String? sellerName,
    String? sellerEmail,
  }) = _AuctionTransaction;

  factory AuctionTransaction.fromJson(Map<String, dynamic> json) => _$AuctionTransactionFromJson(json);
}
