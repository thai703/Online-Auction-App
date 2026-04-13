import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/repositories/seller_auction_repository.dart';
import '../../../../shared/widgets/auction_card.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../core/theme/app_colors.dart';

class MyAuctionsScreen extends ConsumerStatefulWidget {
  const MyAuctionsScreen({super.key});
  @override
  ConsumerState<MyAuctionsScreen> createState() => _MyAuctionsScreenState();
}

class _MyAuctionsScreenState extends ConsumerState<MyAuctionsScreen> {
  String _status = ''; // empty means all

  Future<void> _refreshAuctions() async {
    await ref.refresh(
      sellerAuctionsListProvider((page: 0, size: 50, status: _status)).future,
    );
  }

  Future<void> _deleteDraftAuction(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete draft?'),
        content: const Text('This draft will be removed permanently.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await ref.read(sellerAuctionRepositoryProvider).deleteDraftAuction(id);
      ref.invalidate(sellerAuctionsListProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Draft deleted successfully.'),
          backgroundColor: AppColors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = (page: 0, size: 50, status: _status);
    final asyncData = ref.watch(sellerAuctionsListProvider(query));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Auctions'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        actions: [
           IconButton(
             tooltip: 'Bids Management',
             icon: const Icon(
               Icons.query_stats_rounded,
               color: AppColors.primary,
               size: 26,
             ),
             onPressed: () => context.push('/auctions/management/bids'),
           ),
           IconButton(
             icon: const Icon(Icons.add_circle_rounded, color: AppColors.primary, size: 28), 
             onPressed: () async {
               await context.push('/create_auction');
               ref.invalidate(sellerAuctionsListProvider);
             }
           ),
           const SizedBox(width: 8)
        ],
      ),
      body: Column(
        children: [
          // Filter Row
          Container(
            color: AppColors.surface,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                 mainAxisAlignment: MainAxisAlignment.start,
                 children: [
                   _buildFilterChip('All Items', ''),
                   _buildFilterChip('Drafts', 'DRAFT'),
                   _buildFilterChip('Active', 'ACTIVE'),
                   _buildFilterChip('Ended', 'ENDED'),
                   _buildFilterChip('Cancelled', 'CANCELLED'),
                 ]
              ),
            ),
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),
          
          Expanded(
            child: asyncData.when(
               data: (resp) {
                  if (resp.content.isEmpty) {
                    return RefreshIndicator(
                      onRefresh: _refreshAuctions,
                      color: AppColors.primary,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(height: 140),
                          EmptyView(
                            title: 'No Items Found',
                            message: 'You don\'t have any listings in this category.',
                            icon: Icons.inventory_2_outlined,
                          ),
                        ],
                      ),
                    );
                  }
                   return RefreshIndicator(
                    onRefresh: _refreshAuctions,
                    color: AppColors.primary,
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(16),
                      itemCount: resp.content.length,
                      separatorBuilder: (_,__) => const SizedBox(height: 16),
                      itemBuilder: (ctx, idx) {
                        final item = resp.content[idx];
                        final parentContext = context;
                        return AuctionCard(
                           auction: item, 
                           onTap: () {
                             showModalBottomSheet(
                               context: context,
                               backgroundColor: AppColors.surface,
                               shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                               builder: (context) => SafeArea(
                                 child: Padding(
                                   padding: const EdgeInsets.symmetric(vertical: 24),
                                   child: Column(
                                     mainAxisSize: MainAxisSize.min,
                                     children: [
                                       Container(
                                         width: 40, height: 4,
                                         margin: const EdgeInsets.only(bottom: 24),
                                         decoration: BoxDecoration(color: AppColors.outlineVariant, borderRadius: BorderRadius.circular(2)),
                                       ),
                                       Text('Manage Inventory', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                       const SizedBox(height: 16),
                                       ListTile(
                                         leading: Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: const BoxDecoration(color: AppColors.surfaceContainerLow, shape: BoxShape.circle),
                                            child: const Icon(Icons.remove_red_eye_rounded, color: AppColors.textPrimary)
                                         ),
                                         title: const Text('View Public Details', style: TextStyle(fontWeight: FontWeight.w600)),
                                         subtitle: const Text('See how your auction looks to buyers', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                         onTap: () {
                                           Navigator.pop(context);
                                           parentContext.push('/auctions/detail/${item.id}');
                                         },
                                       ),
                                       if (item.status == 'DRAFT')
                                         ListTile(
                                           leading: Container(
                                             padding: const EdgeInsets.all(12),
                                             decoration: BoxDecoration(
                                               color: AppColors.primary.withOpacity(0.1),
                                               shape: BoxShape.circle,
                                             ),
                                             child: const Icon(
                                               Icons.edit_rounded,
                                               color: AppColors.primary,
                                             ),
                                           ),
                                           title: const Text(
                                             'Edit Draft',
                                             style: TextStyle(
                                               fontWeight: FontWeight.bold,
                                               color: AppColors.primary,
                                             ),
                                           ),
                                           subtitle: const Text(
                                             'Update auction details before publishing',
                                             style: TextStyle(
                                               color: AppColors.textSecondary,
                                               fontSize: 13,
                                             ),
                                           ),
                                           onTap: () async {
                                             Navigator.pop(context);
                                             await parentContext.push(
                                               '/edit_auction',
                                               extra: item,
                                             );
                                             ref.invalidate(sellerAuctionsListProvider);
                                           },
                                         ),
                                       if (item.status == 'DRAFT')
                                         ListTile(
                                           leading: Container(
                                             padding: const EdgeInsets.all(12),
                                             decoration: BoxDecoration(
                                               color: AppColors.errorContainer,
                                               shape: BoxShape.circle,
                                             ),
                                             child: const Icon(
                                               Icons.delete_outline_rounded,
                                               color: AppColors.error,
                                             ),
                                           ),
                                           title: const Text(
                                             'Delete Draft',
                                             style: TextStyle(
                                               fontWeight: FontWeight.bold,
                                               color: AppColors.error,
                                             ),
                                           ),
                                           subtitle: const Text(
                                             'Remove this unpublished auction',
                                             style: TextStyle(
                                               color: AppColors.textSecondary,
                                               fontSize: 13,
                                             ),
                                           ),
                                           onTap: () async {
                                             Navigator.pop(context);
                                             await _deleteDraftAuction(item.id);
                                           },
                                         ),
                                       if (item.status != 'DRAFT')
                                         ListTile(
                                           leading: Container(
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), shape: BoxShape.circle),
                                              child: const Icon(Icons.group_rounded, color: AppColors.primary)
                                           ),
                                           title: const Text('Manage Bids', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                                           subtitle: const Text('Review users who placed bids on this item', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                           onTap: () {
                                             Navigator.pop(context);
                                             parentContext.push(
                                               '/seller/auction/${item.id}/bids',
                                               extra: {'visibility': item.visibility, 'winnerId': item.winnerId},
                                             );
                                           },
                                         ),
                                     ],
                                   ),
                                 ),
                               )
                             );
                           }
                        );
                      }
                    )
                  );
               },
               loading: () => const LoadingView(),
               error: (e,s) => EmptyView(title: 'Error', message: e.toString(), icon: Icons.error_outline),
            ),
          )
        ],
      )
    );
  }

  Widget _buildFilterChip(String label, String status) {
     final isSelected = _status == status;
     return Padding(
       padding: const EdgeInsets.only(right: 8.0),
       child: ChoiceChip(
         label: Text(label),
         selected: isSelected,
         showCheckmark: false,
         onSelected: (val) {
           if (val) setState(() => _status = status);
         },
         labelStyle: TextStyle(
          color: isSelected ? Colors.white : AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
         ),
         selectedColor: AppColors.primary,
         backgroundColor: AppColors.surface,
         side: BorderSide(
           color: isSelected ? AppColors.primary : AppColors.outlineVariant,
         ),
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
       ),
     );
  }
}
