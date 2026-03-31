import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../data/repositories/bid_repository.dart';
import '../../../wallet/data/repositories/wallet_repository.dart';
import '../../../wallet/data/repositories/transaction_repository.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auctions/data/models/auction_model.dart';
import 'package:go_router/go_router.dart';
import '../../../wallet/data/models/auction_transaction.dart';

class WonAuctionsScreen extends ConsumerStatefulWidget {
  const WonAuctionsScreen({super.key});

  @override
  ConsumerState<WonAuctionsScreen> createState() => _WonAuctionsScreenState();
}

class _WonAuctionsScreenState extends ConsumerState<WonAuctionsScreen> {
  Future<void> _refreshWonAuctions() async {
    await Future.wait([
      ref.refresh(wonAuctionsProvider((page: 0, size: 50)).future),
      ref.refresh(purchaseHistoryProvider.future),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final query = (page: 0, size: 50);
    final asyncVal = ref.watch(wonAuctionsProvider(query));
    final purchasesAsync = ref.watch(purchaseHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Won Auctions'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
        elevation: 0,
      ),
      body: asyncVal.when(
        data: (resp) => purchasesAsync.when(
          data: (transactions) {
            if (resp.content.isEmpty) {
               return RefreshIndicator(
                 onRefresh: _refreshWonAuctions,
                 color: AppColors.primary,
                 child: ListView(
                   physics: const AlwaysScrollableScrollPhysics(),
                   children: const [
                     SizedBox(height: 140),
                     EmptyView(
                       title: 'No Trophy Yet',
                       message: 'You haven\'t won any auctions. Place bids and bring home the victory!',
                       icon: Icons.emoji_events_outlined,
                     ),
                   ],
                 ),
               );
            }

            final transactionsByAuction = <int, AuctionTransaction>{
              for (final transaction in transactions) transaction.auctionId: transaction,
            };

            return RefreshIndicator(
              onRefresh: _refreshWonAuctions,
              color: AppColors.primary,
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                itemCount: resp.content.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (ctx, i) {
                  final auction = resp.content[i];
                  return _buildWonCard(
                    auction,
                    context,
                    transactionsByAuction[auction.id],
                  );
                },
              ),
            );
          },
          loading: () => const LoadingView(),
          error: (e, _) => EmptyView(
            title: 'Error',
            message: e.toString(),
            icon: Icons.error_outline,
          ),
        ),
        loading: () => const LoadingView(),
        error: (e, stack) => EmptyView(title: 'Error', message: e.toString(), icon: Icons.error_outline),
      ),
    );
  }

  Widget _buildWonCard(
    AuctionModel auction,
    BuildContext context,
    AuctionTransaction? transaction,
  ) {
    final formatCurrency = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final formattedPrice = formatCurrency.format(auction.currentPrice ?? auction.startingPrice);
    final normalizedStatus = transaction?.status.trim().toUpperCase();
    final isPaid = normalizedStatus == 'COMPLETED';
    final isPendingPayment = normalizedStatus == 'PENDING';
    final sellerName =
        transaction?.sellerName ??
        (auction.sellerName?.isNotEmpty == true ? auction.sellerName : null) ??
        'Unknown seller';
    
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.success.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          )
        ]
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => context.push('/auctions/detail/${auction.id}'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Header
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                child: AspectRatio(
                  aspectRatio: 21 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      auction.fullImageUrl != null 
                        ? Image.network(auction.fullImageUrl!, fit: BoxFit.cover, errorBuilder: (_,__,___) => const _ImagePlaceholder())
                        : const _ImagePlaceholder(),
                      Positioned(
                        top: 12, left: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(12)),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.emoji_events_rounded, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text('WON', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 0.5)),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      auction.productName,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Seller: $sellerName',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: AppColors.outlineVariant, height: 1),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Winning Bid', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                            const SizedBox(height: 4),
                            Text(
                              formattedPrice,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.success, letterSpacing: -0.5),
                            ),
                            if (isPaid || isPendingPayment) ...[
                              const SizedBox(height: 6),
                              Text(
                                isPaid ? 'Payment completed' : 'Pending wallet payment',
                                style: TextStyle(
                                  color: isPaid ? AppColors.success : AppColors.secondary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ],
                        ),
                        
                        ElevatedButton(
                          onPressed: isPaid ? null : () => _payForAuction(auction),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isPaid ? AppColors.surfaceContainerHigh : AppColors.primary,
                            foregroundColor: isPaid ? AppColors.textSecondary : Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          ),
                          child: Text(
                            isPaid ? 'Paid' : 'Pay Now',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _payForAuction(AuctionModel auction) async {
    final formatCurrency = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final formattedPrice = formatCurrency.format(auction.currentPrice ?? auction.startingPrice);
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Confirm Payment', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('System will deduct $formattedPrice from your wallet. This action cannot be undone.', style: const TextStyle(height: 1.4)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary))),
          ElevatedButton(
             onPressed: () => Navigator.pop(ctx, true), 
             style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
             child: const Text('Confirm')
          ),
        ],
      )
    );

    if (confirm != true) return;

    try {
      await ref.read(walletRepositoryProvider).payForAuction(auction.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Payment successful!'),
        backgroundColor: AppColors.success,
      ));
      ref.invalidate(wonAuctionsProvider);
      ref.invalidate(walletProvider);
      ref.invalidate(purchaseHistoryProvider);
      ref.invalidate(pendingPaymentsProvider);
    } catch(e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(e.toString()),
        backgroundColor: AppColors.error,
      ));
    }
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceContainerLow,
      child: const Icon(Icons.image_not_supported_rounded, color: AppColors.outlineVariant, size: 40),
    );
  }
}
