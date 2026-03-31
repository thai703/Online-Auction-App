import 'auction_model.dart';

class AuctionDetailResult {
  final AuctionModel auction;
  final bool privateAccessRequired;
  final bool isOwner;
  final int unlockAttemptsRemaining;

  const AuctionDetailResult({
    required this.auction,
    this.privateAccessRequired = false,
    this.isOwner = false,
    this.unlockAttemptsRemaining = 0,
  });

  factory AuctionDetailResult.fromJson(Map<String, dynamic> json) {
    return AuctionDetailResult(
      auction: AuctionModel.fromJson(json),
      privateAccessRequired: json['privateAccessRequired'] == true,
      isOwner: json['isOwner'] == true,
      unlockAttemptsRemaining:
          (json['unlockAttemptsRemaining'] as num?)?.toInt() ?? 0,
    );
  }

  AuctionDetailResult copyWith({
    AuctionModel? auction,
    bool? privateAccessRequired,
    bool? isOwner,
    int? unlockAttemptsRemaining,
  }) {
    return AuctionDetailResult(
      auction: auction ?? this.auction,
      privateAccessRequired:
          privateAccessRequired ?? this.privateAccessRequired,
      isOwner: isOwner ?? this.isOwner,
      unlockAttemptsRemaining:
          unlockAttemptsRemaining ?? this.unlockAttemptsRemaining,
    );
  }
}
