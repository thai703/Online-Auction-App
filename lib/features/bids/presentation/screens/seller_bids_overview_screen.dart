import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../auctions/data/repositories/seller_auction_repository.dart';
import '../../data/models/bid_model.dart';
import '../../data/models/seller_bid_overview_model.dart';

final sellerBidOverviewProvider =
    FutureProvider.autoDispose.family<List<SellerBidOverviewModel>, String>((
      ref,
      filter,
    ) {
      return ref
          .watch(sellerAuctionRepositoryProvider)
          .getManagedBids(filter: filter);
    });

class SellerBidsOverviewScreen extends ConsumerStatefulWidget {
  const SellerBidsOverviewScreen({super.key});

  @override
  ConsumerState<SellerBidsOverviewScreen> createState() =>
      _SellerBidsOverviewScreenState();
}

class _SellerBidsOverviewScreenState
    extends ConsumerState<SellerBidsOverviewScreen> {
  String _filter = 'active';

  Future<void> _refreshOverview() async {
    await ref.refresh(sellerBidOverviewProvider(_filter).future);
  }

  @override
  Widget build(BuildContext context) {
    final asyncData = ref.watch(sellerBidOverviewProvider(_filter));
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final dateFormat = DateFormat('HH:mm - dd/MM/yyyy');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Bids Management'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'My Auctions',
            icon: const Icon(Icons.inventory_2_outlined),
            onPressed: () => context.push('/my_auctions'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Track bidding activity at a glance',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Quickly review total bids, bidders, and the top price for each auction.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFilterChip('All', 'all'),
                    _buildFilterChip('Active', 'active'),
                    _buildFilterChip('Ended', 'ended'),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),
          Expanded(
            child: asyncData.when(
              data: (items) {
                if (items.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: _refreshOverview,
                    color: AppColors.primary,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 140),
                        EmptyView(
                          title: 'No Auctions Found',
                          message: 'No auctions match the selected filter.',
                          icon: Icons.inbox_rounded,
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: _refreshOverview,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final overview = items[index];
                      return _buildAuctionCard(
                        context,
                        overview,
                        currencyFormat,
                        dateFormat,
                      );
                    },
                  ),
                );
              },
              loading: () => const LoadingView(),
              error: (error, _) => EmptyView(
                title: 'Error',
                message: error.toString(),
                icon: Icons.error_outline_rounded,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _filter == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      showCheckmark: false,
      onSelected: (selected) {
        if (selected) {
          setState(() => _filter = value);
        }
      },
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.textPrimary,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
      ),
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.surface,
      side: BorderSide(
        color: isSelected ? AppColors.primary : AppColors.outlineVariant,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
    );
  }

  String _maskName(String name) {
    if (name.length <= 2) return '${name[0]}***';
    return '${name[0]}***${name[name.length - 1]}';
  }

  String _resolveNameForOverview(SellerBidOverviewModel overview, BidModel bid) {
    final rawName = bid.bidderName ?? 'Unknown bidder';
    if (overview.auction.visibility != 'PRIVATE') return rawName;
    // For ended private auctions, show winner name only
    if (overview.auction.status == 'ENDED' &&
        overview.auction.winnerId != null &&
        bid.bidderId == overview.auction.winnerId) {
      return rawName;
    }
    return _maskName(rawName);
  }

  Widget _buildAuctionCard(
    BuildContext context,
    SellerBidOverviewModel overview,
    NumberFormat currencyFormat,
    DateFormat dateFormat,
  ) {
    final auction = overview.auction;
    final isEnded = auction.status == 'ENDED';
    final highlightedPrice =
        overview.topBid?.amount ?? auction.currentPrice ?? auction.startingPrice;
    final visibleBids = overview.bids.take(3).toList();
    final remainingBidCount = overview.bids.length - visibleBids.length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      auction.productName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isEnded
                          ? 'Ended: ${_formatDate(auction.endTime)}'
                          : 'Ends: ${_formatDate(auction.endTime)}',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _buildStatusBadge(auction.status),
            ],
          ),
          if (isEnded && (auction.winnerName?.isNotEmpty ?? false)) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer.withOpacity(0.18),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Winner: ${auction.winnerName}  |  Final Price: ${currencyFormat.format(highlightedPrice)}',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total Bids',
                  overview.bids.length.toString(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  isEnded ? 'Final Price' : 'Top Bid',
                  currencyFormat.format(highlightedPrice),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Bidders',
                  overview.uniqueBidderCount.toString(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (overview.bids.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'No bids on this auction yet.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Top bids',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                ...visibleBids.asMap().entries.map(
                  (entry) => Padding(
                    padding: EdgeInsets.only(
                      bottom: entry.key == visibleBids.length - 1 ? 0 : 12,
                    ),
                    child: _buildBidRow(
                      bid: entry.value,
                      isTopBid: entry.key == 0,
                      isEnded: isEnded,
                      currencyFormat: currencyFormat,
                      dateFormat: dateFormat,
                      displayName: _resolveNameForOverview(overview, entry.value),
                    ),
                  ),
                ),
                if (remainingBidCount > 0) ...[
                  const SizedBox(height: 12),
                  Text(
                    '+$remainingBidCount more bids',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => context.push(
                '/seller/auction/${auction.id}/bids',
                extra: {'visibility': auction.visibility, 'winnerId': auction.winnerId},
              ),
              icon: const Icon(Icons.gavel_rounded),
              label: const Text('View Full Bids'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color backgroundColor;
    Color foregroundColor;

    switch (status) {
      case 'ACTIVE':
        backgroundColor = AppColors.tertiaryContainer.withOpacity(0.18);
        foregroundColor = AppColors.success;
        break;
      case 'ENDED':
        backgroundColor = AppColors.errorContainer.withOpacity(0.6);
        foregroundColor = AppColors.error;
        break;
      case 'DRAFT':
        backgroundColor = AppColors.surfaceContainerHigh;
        foregroundColor = AppColors.textPrimary;
        break;
      default:
        backgroundColor = AppColors.surfaceContainerLow;
        foregroundColor = AppColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: foregroundColor,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBidRow({
    required BidModel bid,
    required bool isTopBid,
    required bool isEnded,
    required NumberFormat currencyFormat,
    required DateFormat dateFormat,
    required String displayName,
  }) {
    final highlightLabel = isEnded ? 'Winning Bid' : 'Highest Bid';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isTopBid
            ? AppColors.primary.withOpacity(0.08)
            : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isTopBid ? AppColors.primary.withOpacity(0.3) : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currencyFormat.format(bid.amount),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isTopBid ? FontWeight.w900 : FontWeight.w700,
                    color: isTopBid ? AppColors.primary : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$displayName  |  ${_formatBidDate(bid.bidTime, dateFormat)}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (isTopBid)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                highlightLabel,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? dateTime) {
    if (dateTime == null) return 'Unknown';
    return DateFormat('HH:mm - dd/MM/yyyy').format(dateTime);
  }

  String _formatBidDate(DateTime? dateTime, DateFormat dateFormat) {
    if (dateTime == null) return 'Unknown time';
    return dateFormat.format(dateTime);
  }
}
