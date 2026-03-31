import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/repositories/wallet_repository.dart';
import '../../data/repositories/transaction_repository.dart';
import '../widgets/payment_confirmation_sheet.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../core/theme/app_colors.dart';

class WalletScreen extends ConsumerStatefulWidget {
  const WalletScreen({super.key});
  @override
  ConsumerState<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends ConsumerState<WalletScreen> {
  final _amountCtrl = TextEditingController();

  double? _parseCurrencyInput(String rawValue) {
    final normalized = rawValue.replaceAll(RegExp(r'[^0-9]'), '');
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }

  Future<void> _refreshWallet() async {
    ref.invalidate(walletProvider);
    ref.invalidate(purchaseHistoryProvider);
    ref.invalidate(pendingPaymentsProvider);
    await Future.wait([
      ref.read(walletProvider.future),
      ref.read(purchaseHistoryProvider.future),
      ref.read(pendingPaymentsProvider.future),
    ]);
  }

  void _showDepositDialog() {
    showDialog(context: context, builder: (ctx) {
      return AlertDialog(
        backgroundColor: AppColors.surfaceContainerLowest,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text('Top Up Wallet', style: GoogleFonts.manrope(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Enter the amount you want to add (VND).',
              style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s]')),
              ],
              style: GoogleFonts.manrope(fontWeight: FontWeight.bold, fontSize: 18),
              decoration: InputDecoration(
                hintText: '100000 or 100.000',
                suffixText: 'đ',
                fillColor: AppColors.surfaceContainerLow,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx), 
            child: Text('Cancel', style: GoogleFonts.inter(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () async {
              final amt = _parseCurrencyInput(_amountCtrl.text);
              if (amt == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter a valid amount.'),
                    backgroundColor: AppColors.error,
                  ),
                );
                return;
              }
              if (amt < 1000) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('The minimum top-up amount is 1,000 VND.'),
                    backgroundColor: AppColors.error,
                  ),
                );
                return;
              }
              if (amt > 50000000) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Each top-up can be up to 50,000,000 VND.'),
                    backgroundColor: AppColors.error,
                  ),
                );
                return;
              }
              Navigator.pop(ctx);
              try {
                final message = await ref.read(walletRepositoryProvider).deposit(amt);
                _amountCtrl.clear();
                await _refreshWallet();
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: AppColors.success,
                  ),
                );
              } catch (e) {
                 if (!mounted) return;
                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()), backgroundColor: AppColors.error));
              }
            },
            child: const Text('Continue'),
          )
        ]
      );
    });
  }

  void _showPaymentSheet(BuildContext context, WidgetRef ref, dynamic transaction) async {
    final success = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => PaymentConfirmationSheet(transaction: transaction),
    );

    if (success == true) {
      await _refreshWallet();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment completed successfully!'), backgroundColor: AppColors.success));
    }
  }

  @override
  Widget build(BuildContext context) {
    final walletAsync = ref.watch(walletProvider);
    final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');

    return Scaffold(
      body: walletAsync.when(
        data: (wallet) {
          return RefreshIndicator(
            onRefresh: _refreshWallet,
            color: AppColors.primary,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 240,
                  pinned: true,
                  stretch: true,
                  backgroundColor: AppColors.primary,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Gradient background
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.primary, AppColors.primaryContainer],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        ),
                        // Balance info
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 40),
                            Text(
                              'AVAILABLE BALANCE',
                              style: GoogleFonts.inter(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.5),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              fmt.format(wallet.balance),
                              style: GoogleFonts.manrope(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w800, letterSpacing: -1),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Action Buttons
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                    child: _buildMainAction(
                      icon: Icons.add_circle_outline_rounded,
                      label: 'Top Up',
                      onTap: _showDepositDialog,
                    ),
                  ),
                ),

                // Pending Payments
                SliverToBoxAdapter(child: _buildPendingSection(ref)),

                // Transactions header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                    child: Text(
                      'Transaction History',
                      style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.5),
                    ),
                  ),
                ),

                // Transactions list
                if (wallet.transactions == null || wallet.transactions!.content.isEmpty)
                  const SliverFillRemaining(child: EmptyView(title: 'Empty', message: 'You do not have any transactions yet.', icon: Icons.receipt_long))
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final txn = wallet.transactions!.content[index];
                          final isPlus = txn.type == 'TOP_UP' || txn.type == 'SALE_IN';
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: _buildTransactionItem(txn, isPlus, fmt),
                          );
                        },
                        childCount: wallet.transactions!.content.length,
                      ),
                    ),
                  ),
                
                const SliverToBoxAdapter(child: SizedBox(height: 100)), // Bottom nav padding
              ],
            ),
          );
        },
        loading: () => const LoadingView(),
        error: (e, s) => Center(child: Text(e.toString())),
      ),
    );
  }

  Widget _buildMainAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = AppColors.primary,
    Color textColor = Colors.white,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: textColor, size: 20),
            const SizedBox(width: 8),
            Text(label, style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w700, fontSize: 15)),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingSection(WidgetRef ref) {
    final pendingAsync = ref.watch(pendingPaymentsProvider);
    final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');

    return pendingAsync.when(
      data: (list) {
        if (list.isEmpty) return const SizedBox.shrink();
        return Container(
          margin: const EdgeInsets.only(top: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Text('Pending Payments', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(20)),
                      child: Text('${list.length}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: list.length,
                  itemBuilder: (ctx, i) {
                    final t = list[i];
                    return Container(
                      width: 260,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.error.withOpacity(0.1)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(t.itemName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text(fmt.format(t.price), style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _showPaymentSheet(context, ref, t),
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, padding: const EdgeInsets.symmetric(horizontal: 12)),
                            child: const Text('Pay Now', style: TextStyle(fontSize: 12)),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Widget _buildTransactionItem(dynamic txn, bool isPlus, NumberFormat fmt) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isPlus ? AppColors.tertiary.withOpacity(0.1) : AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(isPlus ? Icons.add_rounded : Icons.remove_rounded, color: isPlus ? AppColors.tertiary : AppColors.textPrimary, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                txn.type.replaceAll('_', ' '), 
                style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 15, color: AppColors.textPrimary)
              ),
              const SizedBox(height: 2),
              Text(
                txn.createdAt != null ? DateFormat('HH:mm, dd/MM/yyyy').format(txn.createdAt!) : '',
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 12)
              ),
            ],
          ),
        ),
        Text(
          '${isPlus ? '+' : '-'}${fmt.format(txn.amount)}', 
          style: GoogleFonts.manrope(color: isPlus ? AppColors.tertiary : AppColors.textPrimary, fontWeight: FontWeight.w800, fontSize: 16)
        ),
      ],
    );
  }
}
