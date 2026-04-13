import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_routes.dart';

import '../../presentation/auth/splash_screen.dart';
import '../../presentation/auth/welcome_screen.dart';
import '../../presentation/auth/placeholder_screen.dart';
import '../../presentation/auth/component_showcase_screen.dart';
import '../../presentation/auth/phone_login_screen.dart';
import '../../presentation/auth/otp_screen.dart';
import '../../presentation/auth/role_select_screen.dart';
import '../../presentation/auth/client_register_screen.dart';
import '../../presentation/auth/rider_register_screens.dart';
import '../../presentation/client/client_home_screen.dart';
import '../../presentation/client/client_shell.dart';
import '../../presentation/client/location_selection_screen.dart';
import '../../presentation/client/booking_preview_screen.dart';
import '../../presentation/client/qr_pairing_screen.dart';
import '../../presentation/client/broadcast_screen.dart';
import '../../presentation/client/tracking_screen.dart';
import '../../presentation/client/payment_rating_screen.dart';
import '../../presentation/ai/ai_assistant_screen.dart';
import '../../presentation/rider/rider_home_screen.dart';

/// GoRouter configuration with all routes
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      // ═══════════════════════════════════════════════════
      // AUTH ROUTES (Phase 1 + Phase 2)
      // ═══════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.phoneLogin,
        builder: (context, state) => const PhoneLoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: AppRoutes.roleSelect,
        builder: (context, state) => const RoleSelectScreen(),
      ),
      GoRoute(
        path: AppRoutes.clientRegister,
        builder: (context, state) => const ClientRegisterScreen(),
      ),

      // ═══════════════════════════════════════════════════
      // RIDER REGISTRATION (Phase 2)
      // ═══════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.riderRegisterStep1,
        builder: (context, state) => const RiderRegisterStep1Screen(),
      ),
      GoRoute(
        path: AppRoutes.riderRegisterStep2,
        builder: (context, state) => const RiderRegisterStep2Screen(),
      ),
      GoRoute(
        path: AppRoutes.riderRegisterStep3,
        builder: (context, state) => const RiderRegisterStep3Screen(),
      ),
      GoRoute(
        path: AppRoutes.riderRegisterStep4,
        builder: (context, state) => const RiderRegisterStep4Screen(),
      ),
      GoRoute(
        path: AppRoutes.riderPending,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Verification Pending',
          icon: Icons.hourglass_top,
          subtitle: 'Skipped — auto-approved',
        ),
      ),

      // ═══════════════════════════════════════════════════
      // CLIENT DASHBOARD (Phase 3 + 8)
      // ═══════════════════════════════════════════════════
      ShellRoute(
        builder: (context, state, child) => ClientShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.clientHome,
            builder: (context, state) => const ClientHomeScreen(),
          ),
          GoRoute(
            path: AppRoutes.clientRidesHistory,
            builder: (context, state) => const PlaceholderScreen(
              title: 'Ride History',
              icon: Icons.history,
              subtitle: 'Phase 8',
            ),
          ),
          GoRoute(
            path: AppRoutes.clientWallet,
            builder: (context, state) => const PlaceholderScreen(
              title: 'Wallet',
              icon: Icons.account_balance_wallet,
              subtitle: 'Phase 8',
            ),
          ),
          GoRoute(
            path: AppRoutes.clientProfile,
            builder: (context, state) => const PlaceholderScreen(
              title: 'Profile',
              icon: Icons.person,
              subtitle: 'Phase 8',
            ),
          ),
        ],
      ),

      GoRoute(
        path: AppRoutes.clientBookingPickup,
        builder: (context, state) => const LocationSelectionScreen(isPickup: true),
      ),
      GoRoute(
        path: AppRoutes.clientBookingDestination,
        builder: (context, state) => const LocationSelectionScreen(isPickup: false),
      ),
      GoRoute(
        path: AppRoutes.clientBookingPreview,
        builder: (context, state) => const BookingPreviewScreen(),
      ),
      GoRoute(
        path: AppRoutes.clientBroadcast,
        builder: (context, state) => const BroadcastScreen(),
      ),
      GoRoute(
        path: AppRoutes.clientQrPair,
        builder: (context, state) => const QrPairingScreen(),
      ),
      GoRoute(
        path: AppRoutes.clientTracking,
        builder: (context, state) => const TrackingScreen(),
      ),
      GoRoute(
        path: AppRoutes.clientPayment,
        builder: (context, state) => const PaymentRatingScreen(),
      ),

      // ═══════════════════════════════════════════════════
      // RIDER ROUTES
      // ═══════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.riderHome,
        builder: (context, state) => const RiderHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.riderJobCard,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Incoming Job',
          icon: Icons.work_outline,
          subtitle: 'Coming in Phase 9',
        ),
      ),
      GoRoute(
        path: AppRoutes.riderActiveJob,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Active Job',
          icon: Icons.navigation,
          subtitle: 'Coming in Phase 9',
        ),
      ),
      GoRoute(
        path: AppRoutes.riderJobComplete,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Job Complete',
          icon: Icons.check_circle,
          subtitle: 'Coming in Phase 9',
        ),
      ),
      GoRoute(
        path: AppRoutes.riderRating,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Rate Client',
          icon: Icons.star_outline,
          subtitle: 'Coming in Phase 9',
        ),
      ),
      GoRoute(
        path: AppRoutes.riderEarnings,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Earnings',
          icon: Icons.bar_chart,
          subtitle: 'Coming in Phase 9',
        ),
      ),
      GoRoute(
        path: AppRoutes.riderHistory,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Trip History',
          icon: Icons.history,
          subtitle: 'Coming in Phase 9',
        ),
      ),
      GoRoute(
        path: AppRoutes.riderProfile,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Rider Profile',
          icon: Icons.person,
          subtitle: 'Coming in Phase 9',
        ),
      ),

      // ═══════════════════════════════════════════════════
      // AI ASSISTANT
      // ═══════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.aiAssistant,
        builder: (context, state) => const AiAssistantScreen(),
      ),

      // ═══════════════════════════════════════════════════
      // DEV TOOLS
      // ═══════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.componentShowcase,
        builder: (context, state) => const ComponentShowcaseScreen(),
      ),
    ],
  );
});
