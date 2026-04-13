import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/widgets/auction_card.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/repositories/auction_repository.dart';

class AuctionBrowseScreen extends ConsumerStatefulWidget {
  const AuctionBrowseScreen({super.key});
  @override
  ConsumerState<AuctionBrowseScreen> createState() => _AuctionBrowseScreenState();
}

class _AuctionBrowseScreenState extends ConsumerState<AuctionBrowseScreen> {
  String _keyword = '';
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refreshAuctions() async {
    await ref.refresh(
      auctionsListProvider(
        (keyword: _keyword, visibility: '', page: 0, size: 20),
      ).future,
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = (keyword: _keyword, visibility: '', page: 0, size: 20);
    final auctionsAsyncValue = ref.watch(auctionsListProvider(query));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Discover',
          style: GoogleFonts.manrope(fontWeight: FontWeight.w800, fontSize: 24, letterSpacing: -0.5),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Elegant Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: TextField(
              controller: _searchController,
              style: GoogleFonts.inter(fontWeight: FontWeight.w500),
              decoration: InputDecoration(
                hintText: 'Search exclusive items...',
                hintStyle: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 14),
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.primary, size: 22),
                suffixIcon: _keyword.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded, size: 20),
                        onPressed: () {
                          _searchController.clear();
                          setState(() { _keyword = ''; });
                        },
                      )
                    : null,
                fillColor: AppColors.surfaceContainerLow,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
              onSubmitted: (value) {
                setState(() { _keyword = value.trim(); });
              },
            ),
          ),
          const SizedBox(height: 8),

          // Main Auction Grid
          Expanded(
            child: auctionsAsyncValue.when(
              data: (pageResponse) {
                if (pageResponse.content.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: _refreshAuctions,
                    color: AppColors.primary,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 140),
                        EmptyView(
                          title: 'No Items Found',
                          message: 'Try adjusting your search or check back later for new listings.',
                          icon: Icons.search_off_rounded,
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: _refreshAuctions,
                  color: AppColors.primary,
                  child: GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                    itemCount: pageResponse.content.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                      childAspectRatio: 0.62,
                    ),
                    itemBuilder: (context, index) {
                      final auction = pageResponse.content[index];
                      return AuctionCard(
                        auction: auction,
                        onTap: () {
                          context.push('/auctions/detail/${auction.id}');
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const LoadingView(),
              error: (error, stack) => EmptyView(
                title: 'Network Error',
                message: error.toString(),
                icon: Icons.wifi_off_rounded,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
