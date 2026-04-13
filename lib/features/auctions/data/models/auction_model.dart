import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/config/app_config.dart';
import '../../../bids/data/models/bid_model.dart';

part 'auction_model.freezed.dart';
part 'auction_model.g.dart';

@freezed
abstract class AuctionModel with _$AuctionModel {
  const AuctionModel._(); // Needed for custom getters

  const factory AuctionModel({
    required int id,
    required String productName,
    String? description,
    String? imageUrl,
    String? sellerName,
    String? sellerEmail,
    String? sellerPhone,
    int? sellerId,
    String? winnerName,
    int? winnerId,
    required double startingPrice,
    double? currentPrice,
    DateTime? endTime,
    @Default('PUBLIC') String visibility,
    @Default('ACTIVE') String status,
    @Default(0) int bidCount,
    @Default([]) List<BidModel> bids,
  }) = _AuctionModel;

  factory AuctionModel.fromJson(Map<String, dynamic> json) => _$AuctionModelFromJson(json);

  String? get fullImageUrl {
    if (imageUrl == null || imageUrl!.isEmpty) return null;
    if (imageUrl!.startsWith('http')) return imageUrl;
    
    // Ensure base URL doesn't have trailing slash and path HAS leading slash
    final base = AppConfig.baseUrl.endsWith('/') 
        ? AppConfig.baseUrl.substring(0, AppConfig.baseUrl.length - 1) 
        : AppConfig.baseUrl;
    
    final path = imageUrl!.startsWith('/') ? imageUrl! : '/$imageUrl';
    
    return '$base$path';
  }
}
