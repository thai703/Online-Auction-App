import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../features/auctions/data/models/auction_model.dart';
import '../../core/theme/app_colors.dart';

class AuctionCard extends StatelessWidget {
  final AuctionModel auction;
  final VoidCallback onTap;

  const AuctionCard({super.key, required this.auction, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final formatCurrency = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final formattedPrice = formatCurrency.format(auction.currentPrice ?? auction.startingPrice);

    String timeTxt = 'Ended';
    Color badgeBg = AppColors.surfaceContainerHigh;
    Color dotColor = AppColors.onSurfaceVariant;

    switch (auction.status) {
      case 'DRAFT':
        timeTxt = 'Draft';
        badgeBg = AppColors.secondaryContainer;
        dotColor = AppColors.textPrimary;
        break;
      case 'CANCELLED':
        timeTxt = 'Cancelled';
        badgeBg = AppColors.surfaceContainerHigh;
        dotColor = AppColors.textSecondary;
        break;
      case 'ACTIVE':
        if (auction.endTime != null) {
          final diff = auction.endTime!.difference(DateTime.now());
          if (diff.isNegative) {
            timeTxt = 'Ended';
            badgeBg = AppColors.errorContainer;
            dotColor = AppColors.error;
          } else {
            final d = diff.inDays;
            final h = diff.inHours % 24;
            final m = diff.inMinutes % 60;
            timeTxt = d > 0 ? '${d}d ${h}h left' : '${h}h ${m}m left';
            badgeBg = AppColors.tertiaryContainer;
            dotColor = Colors.white;
          }
        } else {
          timeTxt = 'Live';
          badgeBg = AppColors.tertiaryContainer;
          dotColor = Colors.white;
        }
        break;
      case 'ENDED':
      default:
        timeTxt = 'Ended';
        badgeBg = AppColors.surfaceContainerHigh;
        dotColor = AppColors.onSurfaceVariant;
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          )
        ]
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Media-First: Flush to top & sides
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: AspectRatio(
                  aspectRatio: 16 / 11,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      auction.fullImageUrl != null
                          ? Image.network(auction.fullImageUrl!, fit: BoxFit.cover,
                              errorBuilder: (ctx, err, stack) => _buildPlaceholder())
                          : _buildPlaceholder(),
                      
                      // Status Badge (Live/Ending)
                      Positioned(
                        top: 12,
                        right: 12,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: badgeBg.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    timeTxt, 
                                    style: GoogleFonts.inter(color: dotColor, fontSize: 11, fontWeight: FontWeight.w700)
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      auction.productName,
                      style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w800, 
                        fontSize: 17, 
                        color: AppColors.textPrimary,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (auction.sellerName?.isNotEmpty == true) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Seller: ${auction.sellerName}',
                        style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CURRENT PRICE', 
                                style: GoogleFonts.inter(
                                  color: AppColors.textSecondary, 
                                  fontSize: 10, 
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                )
                              ),
                              const SizedBox(height: 4),
                              Text(
                                formattedPrice,
                                style: GoogleFonts.manrope(
                                  fontSize: 18, // Reduced slightly to save space
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                  letterSpacing: -0.5,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Bid Count Indicator
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.flash_on_rounded, size: 14, color: AppColors.secondary),
                              const SizedBox(width: 4),
                              Text(
                                '${auction.bidCount}', 
                                style: GoogleFonts.inter(
                                  color: AppColors.textPrimary, 
                                  fontWeight: FontWeight.w800, 
                                  fontSize: 12,
                                )
                              ),
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppColors.surfaceContainerLow,
      child: const Icon(Icons.style_outlined, size: 40, color: AppColors.outlineVariant),
    );
  }
}
