import '../../../../core/network/api_response.dart';
import 'transaction_model.dart';

class WalletModel {
  final double balance;
  final PageResponse<TransactionModel>? transactions;

  WalletModel({required this.balance, this.transactions});

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      transactions: json['transactions'] != null 
          ? PageResponse<TransactionModel>.fromJson(
              json['transactions'] as Map<String, dynamic>,
              (item) => TransactionModel.fromJson(item as Map<String, dynamic>),
            )
          : null,
    );
  }
}
