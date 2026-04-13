import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auctions/data/repositories/seller_auction_repository.dart';
import '../../data/models/bid_model.dart';

final sellerBidsProvider = FutureProvider.autoDispose.family<List<BidModel>, int>((ref, auctionId) {
  return ref.watch(sellerAuctionRepositoryProvider).getAuctionBids(auctionId);
});

class SellerBidManagementScreen extends ConsumerWidget {
  final int auctionId;
  final String visibility;
  final int? winnerId;
  const SellerBidManagementScreen({
    super.key,
    required this.auctionId,
    this.visibility = 'PUBLIC',
    this.winnerId,
  });

  String _maskName(String name) {
    if (name.length <= 2) return '${name[0]}***';
    return '${name[0]}***${name[name.length - 1]}';
  }

  String _resolveBidderName(BidModel bid, bool isTopBid) {
    final rawName = bid.bidderName ?? 'Anonymous User';
    if (visibility != 'PRIVATE') return rawName;
    // For private auctions, only show winner name (top bid)
    if (isTopBid && winnerId != null && bid.bidderId == winnerId) {
      return rawName;
    }
    return _maskName(rawName);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncBids = ref.watch(sellerBidsProvider(auctionId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Bid Management'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
        elevation: 0,
      ),
      body: asyncBids.when(
        data: (bids) {
          if (bids.isEmpty) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () async {
                await ref.refresh(sellerBidsProvider(auctionId).future);
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 140),
                  EmptyView(
                    title: 'No Bids Yet',
                    message: 'There are currently no bids on this item.',
                    icon: Icons.gavel_rounded,
                  ),
                ],
              ),
            );
          }

          final formatCurrency = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async {
              await ref.refresh(sellerBidsProvider(auctionId).future);
            },
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(24),
              itemCount: bids.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (ctx, i) {
                final bid = bids[i];
                final isTopBid = i == 0;

                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isTopBid ? AppColors.primary : AppColors.outlineVariant,
                      width: isTopBid ? 2 : 1,
                    ),
                    boxShadow: [
                      if (isTopBid)
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.1),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        )
                    ]
                  ),
                  child: Row(
                    children: [
                      // Avatar
                      Container(
                        width: 50, height: 50,
                        decoration: BoxDecoration(
                          color: isTopBid ? AppColors.primary.withOpacity(0.1) : AppColors.surfaceContainerLow,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            isTopBid ? Icons.military_tech_rounded : Icons.person_rounded,
                            color: isTopBid ? AppColors.primary : AppColors.textSecondary,
                            size: 28,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _resolveBidderName(bid, isTopBid),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isTopBid ? FontWeight.bold : FontWeight.w600,
                                color: AppColors.textPrimary
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              bid.bidTime != null ? DateFormat('HH:mm - dd/MM/yyyy').format(bid.bidTime!) : 'Unknown Time',
                              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                      // Amount
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (isTopBid)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              margin: const EdgeInsets.only(bottom: 4),
                              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                              child: const Text('WINNING', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                            ),
                          Text(
                            formatCurrency.format(bid.amount),
                            style: TextStyle(
                              fontSize: 18, 
                              fontWeight: isTopBid ? FontWeight.w900 : FontWeight.bold,
                              color: isTopBid ? AppColors.primary : AppColors.textPrimary,
                              letterSpacing: -0.5
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          );
        },
        loading: () => const LoadingView(),
        error: (e, s) => EmptyView(title: 'Error', message: e.toString(), icon: Icons.error_outline),
      ),
    );
  }
}
