import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/main/presentation/screens/main_wrapper_screen.dart';
import '../../features/ride/presentation/screens/ride_details_screen.dart';
import '../../features/ride/presentation/screens/payment_screen.dart';
import '../../features/ride/presentation/screens/live_trip_tracking_screen.dart';
import '../../features/ride/presentation/screens/split_fare_screen.dart';
import '../../features/driver/presentation/screens/driver_dashboard_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const OnboardingScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/home',
        builder: (context, state) => const MainWrapperScreen(),
      ),
      GoRoute(
        path: '/ride-details',
        builder: (context, state) => const RideDetailsScreen(),
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) => const PaymentScreen(),
      ),
      GoRoute(
        path: '/live-tracking',
        builder: (context, state) => const LiveTripTrackingScreen(),
      ),
      GoRoute(
        path: '/split-fare',
        builder: (context, state) => const SplitFareScreen(),
      ),
      GoRoute(
        path: '/driver-dashboard',
        builder: (context, state) => const DriverDashboardScreen(),
      ),
    ],
  );
});
