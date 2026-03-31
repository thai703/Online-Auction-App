import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class BuyerDashboard extends ConsumerWidget {
  const BuyerDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(buyerDashboardProvider);
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard - Buyer'),
        actions: [
          IconButton(
             icon: const Icon(Icons.account_balance_wallet),
             tooltip: 'My Wallet',
             onPressed: () => context.push('/wallet'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: dashboardAsync.when(
        data: (dashboard) => RefreshIndicator(
          onRefresh: () async {
            await ref.refresh(buyerDashboardProvider.future);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Welcome back, ${authState.fullName ?? authState.email ?? "Buyer"}!',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
              const SizedBox(height: 8),
              const Text('Here\'s what\'s happening with your account:', style: TextStyle(color: Colors.grey, fontSize: 16)),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: InkWell(onTap: () => context.push('/my_bids'), child: _buildStatCard(context, 'Active Auctions Participating', dashboard.participatingAuctions, Icons.gavel, Colors.blue))),
                  const SizedBox(width: 16),
                  Expanded(child: InkWell(onTap: () => context.push('/my_bids'), child: _buildStatCard(context, 'Leading Bids', dashboard.highestBidderCount, Icons.star, Colors.orange))),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: InkWell(onTap: () => context.push('/won_auctions'), child: _buildStatCard(context, 'Total Auctions Won', dashboard.wonCount, Icons.emoji_events, Colors.green))),
                  const SizedBox(width: 16),
                  Expanded(child: _buildStatCard(context, 'Watched Auctions', dashboard.watched, Icons.visibility, Colors.pink)),
                ],
              ),
              const SizedBox(height: 16),
              _buildStatCard(context, 'Total Spent', dashboard.totalSpent, Icons.payments, Colors.purple, isCurrency: true),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () => context.push('/auctions'),
                icon: const Icon(Icons.search),
                label: const Text('Explore Auctions'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
        loading: () => const LoadingView(),
        error: (error, stack) => EmptyView(
          title: 'Data Error',
          message: error.toString(),
          icon: Icons.error_outline,
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, dynamic value, IconData icon, Color color, {bool isCurrency = false}) {
    String displayValue = value.toString();
    if (isCurrency && value is double) {
      displayValue = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ').format(value);
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 16),
            Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text(
              displayValue,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
