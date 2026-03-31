import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required int id,
    required String type,
    required double amount,
    double? balanceBefore,
    double? balanceAfter,
    String? description,
    DateTime? createdAt,
    int? relatedTransactionId,
    int? relatedAuctionId,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);
}
