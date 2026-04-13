import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/repositories/bid_repository.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/user_bid_group_response.dart';
import '../../data/models/bid_model.dart';

class MyBidsScreen extends ConsumerStatefulWidget {
  const MyBidsScreen({super.key});
  @override
  ConsumerState<MyBidsScreen> createState() => _MyBidsScreenState();
}

class _MyBidsScreenState extends ConsumerState<MyBidsScreen> {
  final query = (page: 0, size: 50);

  Future<void> _refreshBids() async {
    await ref.refresh(myBidsProvider(query).future);
  }

  void _showBidHistorySheet(BuildContext context, UserBidGroupResponse group) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _BidHistorySheet(group: group),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bidsAsync = ref.watch(myBidsProvider(query));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Bids'),
      ),
      body: bidsAsync.when(
        data: (pageResponse) {
          if (pageResponse.content.isEmpty) { 
            return RefreshIndicator(
              onRefresh: _refreshBids,
              color: AppColors.primary,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 140),
                  EmptyView(
                    title: 'Empty',
                    message: 'You have not placed any bids yet.',
                    icon: Icons.gavel_rounded,
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: _refreshBids,
            color: AppColors.primary,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 100), // Bottom padding for nav
              itemCount: pageResponse.content.length,
              itemBuilder: (context, index) {
                final group = pageResponse.content[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildBidCard(context, group),
                );
              },
            ),
          );
        },
        loading: () => const LoadingView(),
        error: (e,s) => EmptyView(title: 'Error', message: e.toString(), icon: Icons.error_outline),
      ),
    );
  }

  Widget _buildBidCard(BuildContext context, UserBidGroupResponse group) {
    final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final isLive = group.auctionStatus == 'ACTIVE';

    return InkWell(
      onTap: () => _showBidHistorySheet(context, group),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.onSurface.withOpacity(0.04),
              blurRadius: 16,
              offset: const Offset(0, 8),
            )
          ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    group.productName ?? 'Product #${group.auctionId}',
                    style: GoogleFonts.manrope(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.textPrimary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusChip(isLive ? 'LIVE' : 'ENDED', isLive),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildDataCol('YOUR BID', fmt.format(group.highestBid), true),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDataCol('BID COUNT', '${group.bidHistory.length} bids', false),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => context.push('/auctions/detail/${group.auctionId}'),
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: const Text('View Auction Detail', style: TextStyle(fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String label, bool isLive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isLive ? AppColors.tertiary.withOpacity(0.1) : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLive) ...[
            Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.tertiary, shape: BoxShape.circle)),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: GoogleFonts.inter(
              color: isLive ? AppColors.tertiary : AppColors.textSecondary,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataCol(String label, String value, bool isPrimary) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.manrope(
            fontWeight: FontWeight.w800,
            fontSize: isPrimary ? 18 : 16,
            color: isPrimary ? AppColors.primary : AppColors.textPrimary,
            letterSpacing: isPrimary ? -0.5 : 0,
          ),
        ),
      ],
    );
  }
}

class _BidHistorySheet extends StatelessWidget {
  final UserBidGroupResponse group;
  const _BidHistorySheet({required this.group});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      minChildSize: 0.4,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
             color: AppColors.surfaceContainerLowest,
             borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(width: 40, height: 5, decoration: BoxDecoration(color: AppColors.surfaceContainerHigh, borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Bid History',
                  style: GoogleFonts.manrope(fontWeight: FontWeight.w800, fontSize: 22, letterSpacing: -0.5),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  group.productName ?? 'Auction #${group.auctionId}',
                  style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
                  maxLines: 1, 
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: group.bidHistory.length,
                  itemBuilder: (ctx, i) {
                     final bid = group.bidHistory[i];
                     final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
                     final isHighest = bid.amount == group.highestBid;
                     
                     return Padding(
                       padding: const EdgeInsets.only(bottom: 16),
                       child: Container(
                         padding: const EdgeInsets.all(16),
                         decoration: BoxDecoration(
                           color: isHighest ? AppColors.primary.withOpacity(0.05) : AppColors.surfaceContainerLow,
                           borderRadius: BorderRadius.circular(16),
                         ),
                         child: Row(
                           children: [
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text(
                                   bid.bidTime != null ? DateFormat('HH:mm, dd/MM/yyyy').format(bid.bidTime!) : '--:--',
                                   style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.textPrimary)
                                 ),
                                 Text(
                                   'Status: SUCCESSFUL',
                                   style: GoogleFonts.inter(color: AppColors.tertiary, fontSize: 11, fontWeight: FontWeight.w600)
                                 ),
                               ],
                             ),
                             const Spacer(),
                             Text(
                               fmt.format(bid.amount),
                               style: GoogleFonts.manrope(
                                 fontWeight: FontWeight.w800, 
                                 fontSize: 16, 
                                 color: isHighest ? AppColors.primary : AppColors.textPrimary
                               ),
                             ),
                           ]
                         ),
                       ),
                     );
                  }
                )
              )
            ],
          )
        );
      }
    );
  }
}
