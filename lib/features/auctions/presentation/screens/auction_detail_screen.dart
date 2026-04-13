import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../data/models/auction_detail_result.dart';
import '../../data/models/auction_model.dart';
import '../../data/repositories/auction_repository.dart';
import '../../../bids/data/repositories/bid_repository.dart';
import '../../../bids/data/models/bid_request.dart';
import '../../../bids/data/models/bid_model.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/network/stomp_client.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class AuctionDetailScreen extends ConsumerStatefulWidget {
  final int auctionId;
  const AuctionDetailScreen({super.key, required this.auctionId});

  @override
  ConsumerState<AuctionDetailScreen> createState() => _AuctionDetailScreenState();
}

class _AuctionDetailScreenState extends ConsumerState<AuctionDetailScreen> {
  bool _isLoading = true;
  String _errorMessage = '';
  AuctionDetailResult? _detail;
  final _unlockCodeCtrl = TextEditingController();
  bool _isUnlocking = false;
  Timer? _ticker;
  Timer? _syncTimer;
  DateTime _now = DateTime.now();

  double? _parseCurrencyInput(String rawValue) {
    final normalized = rawValue.replaceAll(RegExp(r'[^0-9]'), '');
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _now = DateTime.now());
    });
    // 100% building-safe initialization using Future.delayed
    Future.delayed(Duration.zero, () => _fetchDetailsAndSubscribe());
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _syncTimer?.cancel();
    _unlockCodeCtrl.dispose();
    _unsubscribe?.call();
    super.dispose();
  }

  Future<void> _fetchDetailsAndSubscribe() async {
    if (!mounted) return;
    try {
      final repo = ref.read(auctionRepositoryProvider);
      final data = await repo.getAuctionDetail(widget.auctionId);
      
      if (!mounted) return;
      setState(() {
        _detail = data;
        _isLoading = false;
        _errorMessage = '';
      });

      // Subscribe to WebSocket after data is loaded
      _subscribeToRealtime();
      // Start periodic HTTP sync as fallback when WebSocket is unreliable
      _startPeriodicSync();
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  void _startPeriodicSync() {
    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      // Only poll when auction is still active
      if (_detail?.auction.status != 'ACTIVE') {
        _syncTimer?.cancel();
        return;
      }
      _syncFromApi();
    });
  }

  Future<void> _syncFromApi() async {
    if (!mounted) return;
    try {
      final repo = ref.read(auctionRepositoryProvider);
      final data = await repo.getAuctionDetail(widget.auctionId);
      if (!mounted) return;

      // Detect auction ended
      if (data.auction.status == 'ENDED' && _detail?.auction.status == 'ACTIVE') {
        setState(() { _detail = data; });
        _syncTimer?.cancel();
        return;
      }

      // Update bids and price if newer data
      final newPrice = data.auction.currentPrice ?? 0;
      final oldPrice = _detail?.auction.currentPrice ?? 0;
      if (newPrice >= oldPrice) {
        setState(() { _detail = data; });
      }
    } catch (_) {
      // Silently ignore sync errors
    }
  }

  // Store the unsubscribe function to clean up properly
  void Function({Map<String, String>? unsubscribeHeaders})? _unsubscribe;

  void _subscribeToRealtime() {
    final stompService = ref.read(stompServiceProvider);
    
    stompService.connect(
      onConnect: (frame) {
        print("STOMP: Connected for auction ${widget.auctionId}");
        
        // Unsubscribe from previous if any
        _unsubscribe?.call();

        _unsubscribe = stompService.client?.subscribe(
          destination: '/topic/auction/${widget.auctionId}',
          callback: (frame) {
            if (frame.body != null && mounted) {
              try {
                final json = jsonDecode(frame.body!);
                print("STOMP: Incoming message: $json");

                if (json['eventType'] == 'AUCTION_ENDED') {
                  final currentAuction = _detail?.auction;
                  if (currentAuction != null) {
                    setState(() {
                      _detail = _detail?.copyWith(
                        auction: currentAuction.copyWith(
                          status: json['status']?.toString() ?? 'ENDED',
                        ),
                      );
                    });
                  }
                  return;
                }
                
                if (json['eventType'] == 'NEW_BID') {
                  final newAmount = (json['amount'] as num).toDouble();
                  final bidderName = json['bidderName'] as String;
                  
                  setState(() {
                    final currentAuction = _detail?.auction;
                    if (currentAuction != null) {
                      final bids = List<BidModel>.from(currentAuction.bids);
                      
                      // 1. Search for any bid with the same amount (epsilon check)
                      int existingIndex = -1;
                      for (int i = 0; i < bids.length; i++) {
                        if ((bids[i].amount - newAmount).abs() < 0.1) {
                          existingIndex = i;
                          break;
                        }
                      }

                      if (existingIndex != -1) {
                        print("STOMP: Match found at index $existingIndex for amount $newAmount. Updating.");
                        bids[existingIndex] = bids[existingIndex].copyWith(bidderName: bidderName);
                        _detail = _detail?.copyWith(
                          auction: currentAuction.copyWith(bids: bids),
                        );
                      } else if (newAmount >= (currentAuction.currentPrice ?? 0)) {
                        // 2. Only add if it's genuinely new or higher than what we have
                        print("STOMP: Adding new bid: $newAmount");
                        final newBid = BidModel(
                          id: DateTime.now().millisecondsSinceEpoch,
                          amount: newAmount,
                          bidderName: bidderName,
                          bidTime: DateTime.now(),
                        );
                        
                        _detail = _detail?.copyWith(
                          auction: currentAuction.copyWith(
                            currentPrice: newAmount,
                            bidCount: (newAmount > (currentAuction.currentPrice ?? 0))
                                ? currentAuction.bidCount + 1
                                : currentAuction.bidCount,
                            bids: [newBid, ...bids],
                          ),
                        );
                      }
                    }
                  });
                }
              } catch (e) {
                print("STOMP: Parse error: $e");
              }
            }
          },
        );
        print("STOMP: Subscribed to /topic/auction/${widget.auctionId}");
      },
      onDisconnect: (_) => print("STOMP: Disconnected in UI"),
    );
  }

  Widget _buildStatBox(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(backgroundColor: AppColors.background, body: LoadingView());
    if (_errorMessage.isNotEmpty) return Scaffold(backgroundColor: AppColors.background, body: EmptyView(title: 'Error', message: _errorMessage, icon: Icons.error_outline));
    if (_detail == null) return const Scaffold(backgroundColor: AppColors.background, body: EmptyView(title: 'No Data', message: 'Auction not found', icon: Icons.search_off));

    final detail = _detail!;
    final auction = detail.auction;
    final formatCurrency = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final price = formatCurrency.format(auction.currentPrice ?? auction.startingPrice);
    final isPrivateLocked =
        auction.visibility == 'PRIVATE' && detail.privateAccessRequired;
    final isOwner = detail.isOwner;
    final isExpired = _isExpired(auction);
    final canBid =
        auction.status == 'ACTIVE' && !isExpired && !isOwner && !isPrivateLocked;
    final bidButtonLabel = isOwner
        ? 'Your Auction'
        : isPrivateLocked
            ? 'Unlock to Bid'
            : auction.status == 'ACTIVE' && !isExpired
                ? 'Place Bid'
                : 'Auction Ended';

    String timeTxt = "Auction ended";
    Color timeColor = AppColors.textSecondary;
    if (auction.endTime != null && auction.status == 'ACTIVE') {
      if (isExpired) {
        timeTxt = "Auction ended";
        timeColor = AppColors.error;
      } else {
        timeTxt = _formatRemainingTime(auction.endTime!);
        timeColor = AppColors.primary;
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: _fetchDetailsAndSubscribe,
            color: AppColors.primary,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 350, pinned: true,
                  backgroundColor: AppColors.surface, foregroundColor: AppColors.textPrimary, elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (auction.fullImageUrl != null)
                          Image.network(auction.fullImageUrl!, fit: BoxFit.cover, errorBuilder: (_,__,___) => Container(color: AppColors.surfaceContainerLow, child: const Icon(Icons.broken_image_outlined, size: 64)))
                        else
                          Container(color: AppColors.surfaceContainerLow, child: const Icon(Icons.image_outlined, size: 64)),
                        Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black.withOpacity(0.4), Colors.transparent, Colors.black.withOpacity(0.6)])))),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(auction.productName, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: timeColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Row(children: [Icon(Icons.timer_outlined, size: 16, color: timeColor), const SizedBox(width: 6), Text(timeTxt, style: TextStyle(color: timeColor, fontWeight: FontWeight.bold))])),
                            const Spacer(),
                            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(12)), child: Row(children: [const Icon(Icons.local_fire_department_rounded, size: 16, color: AppColors.primary), const SizedBox(width: 6), Text('${auction.bidCount} Bids', style: const TextStyle(fontWeight: FontWeight.bold))])),
                          ],
                        ),
                        const SizedBox(height: 32),
                        const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text(auction.description ?? 'No description.', style: const TextStyle(color: AppColors.textSecondary, fontSize: 16)),
                        const SizedBox(height: 32),
                        if (isPrivateLocked) ...[
                          _buildPrivateUnlockCard(detail),
                          const SizedBox(height: 32),
                        ],
                        _buildRecentBids(auction),
                        const SizedBox(height: 32),
                        const Text('Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        _buildStatBox('Seller', auction.sellerName ?? 'Anonymous', Icons.storefront_rounded, Colors.purple),
                        const SizedBox(height: 12),
                        if (auction.sellerEmail != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildStatBox('Email', auction.sellerEmail!, Icons.email_outlined, Colors.blue),
                          ),
                        if (auction.sellerPhone != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildStatBox('Phone', auction.sellerPhone!, Icons.phone_outlined, Colors.green),
                          ),
                        _buildStatBox('Starting Price', formatCurrency.format(auction.startingPrice), Icons.payments_rounded, Colors.teal),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(32)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 32, offset: const Offset(0, -8))]),
              child: Row(
                children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Current Price', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)), const SizedBox(height: 4), Text(price, style: const TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold))])),
                  ElevatedButton(
                    onPressed: canBid ? () => _showBidDialog(context, auction) : null,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                    child: Text(bidButtonLabel, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRecentBids(AuctionModel auction) {
    if (_detail?.privateAccessRequired == true) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: const Text(
          'Enter the private access code to view bids and place your own bid.',
          style: TextStyle(color: AppColors.textSecondary, height: 1.4),
        ),
      );
    }
    if (auction.bids.isEmpty) return const SizedBox.shrink();
    final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recent Bidders', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(24)),
          child: Column(children: auction.bids.take(5).map((bid) => ListTile(leading: CircleAvatar(backgroundColor: AppColors.primary.withOpacity(0.1), child: Text(bid.bidderName?[0].toUpperCase() ?? 'U', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold))), title: Text(bid.bidderName ?? 'User', style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(bid.bidTime != null ? DateFormat('HH:mm, MMM d').format(bid.bidTime!) : ''), trailing: Text(fmt.format(bid.amount), style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.tertiary)))).toList()),
        ),
      ],
    );
  }

  bool _isExpired(AuctionModel auction) {
    if (auction.endTime == null) return false;
    return !auction.endTime!.isAfter(_now);
  }

  String _formatRemainingTime(DateTime endTime) {
    final diff = endTime.difference(_now);
    if (diff <= Duration.zero) {
      return 'Auction ended';
    }

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;
    final seconds = diff.inSeconds % 60;

    if (days > 0) {
      return '${days}d ${hours}h ${minutes}m ${seconds}s left';
    }
    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s left';
    }
    if (minutes > 0) {
      return '${minutes}m ${seconds}s left';
    }
    return '${seconds}s left';
  }

  Widget _buildPrivateUnlockCard(AuctionDetailResult detail) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Private Auction Access',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            detail.unlockAttemptsRemaining > 0
                ? 'Enter the access code to unlock bidding. Attempts remaining: ${detail.unlockAttemptsRemaining}.'
                : 'Enter the access code to unlock bidding.',
            style: const TextStyle(
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _unlockCodeCtrl,
            decoration: InputDecoration(
              labelText: 'Access Code',
              prefixIcon: const Icon(Icons.key_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isUnlocking ? null : _unlockAuction,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: _isUnlocking
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Unlock Auction',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _unlockAuction() async {
    final code = _unlockCodeCtrl.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the access code.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isUnlocking = true);
    try {
      final message = await ref
          .read(auctionRepositoryProvider)
          .unlockPrivateAuction(widget.auctionId, code);
      _unlockCodeCtrl.clear();
      await _fetchDetailsAndSubscribe();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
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
    } finally {
      if (mounted) setState(() => _isUnlocking = false);
    }
  }

  void _showBidDialog(BuildContext context, AuctionModel auction) {
    final ctrl = TextEditingController();
    final formatCurrency = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    final currentMax = auction.currentPrice ?? auction.startingPrice;
    final minRequired = auction.bidCount == 0 ? auction.startingPrice : currentMax + 1000;
    
    // Get current user name for high-fidelity optimistic update
    final authState = ref.read(authProvider);
    final currentUserName = authState.fullName ?? authState.email ?? "You";

    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: const Text('Place Your Bid'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [Text('Min bid: ${formatCurrency.format(minRequired)}'), const SizedBox(height: 16), TextField(controller: ctrl, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s]'))], decoration: InputDecoration(labelText: 'Amount (VND)', border: OutlineInputBorder(borderRadius: BorderRadius.circular(16))))]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            final amount = _parseCurrencyInput(ctrl.text);
            if (amount == null || amount < minRequired) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Please enter at least ${formatCurrency.format(minRequired)}.',
                  ),
                  backgroundColor: AppColors.error,
                ),
              );
              return;
            }
            Navigator.pop(ctx);
            try {
              // 1. API CALL
              await ref.read(bidRepositoryProvider).placeBid(BidRequest(auctionId: auction.id, amount: amount));
              
              // 2. OPTIMISTIC UPDATE: Only add if WebSocket hasn't already handled it
              if (mounted) {
                setState(() {
                  final currentAuction = _detail?.auction;
                  if (currentAuction != null) {
                    // Check if WebSocket already added this amount (Race Condition Safe)
                    bool alreadyAdded = false;
                    for (var bid in currentAuction.bids) {
                      if ((bid.amount - amount).abs() < 0.1) {
                        alreadyAdded = true;
                        break;
                      }
                    }

                    if (!alreadyAdded && amount >= (currentAuction.currentPrice ?? 0)) {
                      print("UI: Adding optimistic bid $amount");
                      final myBid = BidModel(
                        id: DateTime.now().millisecondsSinceEpoch,
                        amount: amount,
                        bidderName: currentUserName, 
                        bidTime: DateTime.now(),
                      );
                      
                      _detail = _detail?.copyWith(
                        auction: currentAuction.copyWith(
                          currentPrice: amount,
                          bidCount: (amount > (currentAuction.currentPrice ?? 0))
                              ? currentAuction.bidCount + 1
                              : currentAuction.bidCount,
                          bids: [myBid, ...currentAuction.bids],
                        ),
                      );
                    } else {
                      print("UI: WebSocket was faster, skipping optimistic update for $amount");
                    }
                  }
                });
                
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Bid placed successfully!'),
                  backgroundColor: AppColors.success
                ));
                // Sync from API to confirm bid is persisted
                _syncFromApi();
              }
            } catch (e) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(e.toString()), 
                  backgroundColor: AppColors.error
                ));
              }
            }
          },
          child: const Text('Confirm'),
        )
      ],
    ));
  }
}
