import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/dashboard/presentation/screens/buyer_dashboard.dart';
import '../../features/dashboard/presentation/screens/seller_dashboard.dart';
import '../../features/auctions/presentation/screens/auction_browse_screen.dart';
import '../../features/auctions/presentation/screens/auction_detail_screen.dart';
import '../../features/auctions/presentation/screens/create_auction_screen.dart';
import '../../features/auctions/presentation/screens/my_auctions_screen.dart';
import '../../features/auctions/data/models/auction_model.dart';
import '../../features/bids/presentation/screens/my_bids_screen.dart';
import '../../features/bids/presentation/screens/won_auctions_screen.dart';
import '../../features/wallet/presentation/screens/wallet_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/account_detail_screen.dart';
import '../../features/bids/presentation/screens/seller_bid_management_screen.dart';
import '../../features/bids/presentation/screens/seller_bids_overview_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/verify_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/dashboard/presentation/widgets/scaffold_with_nav_bar.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final appRouterProvider = Provider<GoRouter>((ref) {
  final routerNotifier = RouterNotifier(ref);
  final authState = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    refreshListenable: routerNotifier,
    redirect: (context, state) {
      final isAuth = authState.status == AuthStatus.authenticated;
      final isSplash = state.uri.path == '/splash';
      final isLogin = state.uri.path == '/login';
      final isRegister = state.uri.path == '/register';
      final isVerify = state.uri.path == '/verify';

      if (authState.status == AuthStatus.initial) {
        return isSplash ? null : '/splash';
      }

      final isForgotPassword = state.uri.path == '/forgot-password';

      if (!isAuth) {
        if (!isLogin && !isRegister && !isVerify && !isForgotPassword) return '/login';
        return null; 
      }

      if (isAuth && (isLogin || isSplash || isRegister || isVerify || isForgotPassword)) {
        return '/auctions';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/verify',
        builder: (context, state) => VerifyScreen(
          email:
              state.uri.queryParameters['email'] ??
              (state.extra is String ? state.extra as String : ''),
        ),
      ),
      
      // Persistent Bottom Navigation Shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(
            navigationShell: navigationShell,
            isSeller: authState.isSeller,
          );
        },
        branches: [
          // Home / Auctions
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/auctions',
                builder: (context, state) => const AuctionBrowseScreen(),
                routes: [
                  GoRoute(
                    path: 'management/bids',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) =>
                        const SellerBidsOverviewScreen(),
                  ),
                  GoRoute(
                    path: 'detail/:id',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => AuctionDetailScreen(
                      auctionId: int.parse(state.pathParameters['id']!),
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Bids / History
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/my_bids',
                builder: (context, state) => authState.isSeller
                    ? const SellerDashboard()
                    : const MyBidsScreen(),
                routes: [
                   GoRoute(
                    path: 'won',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const WonAuctionsScreen(),
                  ),
                ],
              ),
            ],
          ),
          // Wallet
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/wallet',
                builder: (context, state) => const WalletScreen(),
              ),
            ],
          ),
          // Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Full-screen routes (no bottom nav)
      GoRoute(
        path: '/account_details',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AccountDetailScreen(),
      ),
      GoRoute(
        path: '/won_auctions',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const WonAuctionsScreen(),
      ),
      GoRoute(
        path: '/my_auctions',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MyAuctionsScreen(),
      ),
      GoRoute(
        path: '/create_auction',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CreateAuctionScreen(),
      ),
      GoRoute(
        path: '/edit_auction',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => CreateAuctionScreen(
          initialAuction: state.extra as AuctionModel,
        ),
      ),
      GoRoute(
        path: '/seller/auction/:id/bids',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          final extra = state.extra as Map<String, dynamic>?;
          return SellerBidManagementScreen(
            auctionId: id,
            visibility: extra?['visibility'] as String? ?? 'PUBLIC',
            winnerId: extra?['winnerId'] as int?,
          );
        },
      ),
      // Dashboard routes (accessible from shortcuts)
      GoRoute(
        path: '/dashboard/buyer',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const BuyerDashboard(),
      ),
      GoRoute(
        path: '/dashboard/seller',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SellerDashboard(),
      ),
    ],
  );
});

class RouterNotifier extends ChangeNotifier {
  final Ref ref;

  RouterNotifier(this.ref) {
    ref.listen<AuthState>(authProvider, (_, __) {
      notifyListeners();
    });
  }
}
