import 'package:go_router/go_router.dart';
import 'package:vasantham/features/auth/screens/login_screen.dart';
import 'package:vasantham/features/bookings/screens/confirm_booking.dart';
import 'package:vasantham/features/bookings/screens/review_bookings.dart';
import 'package:vasantham/features/package/screens/rental_package_screen.dart';
import 'package:vasantham/features/ride/screens/local_ride_screen.dart';
import 'package:vasantham/features/ride/screens/outstation_screen.dart';
import 'package:vasantham/features/ride/screens/home_screen.dart';
import 'package:vasantham/features/trips/screens/ride_details_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/rental-package',
      builder: (context, state) => const RentalPackageScreen(),
    ),
    GoRoute(
      path: '/local-ride',
      builder: (context, state) => const LocalRideScreen(),
    ),
    GoRoute(
      path: '/review-bookings',
      builder: (context, state) => const FareAndRulesPage(),
    ),
    GoRoute(
      path: '/confirm-booking',
      builder: (context, state) => const BookingSummaryScreen(),
    ),
    GoRoute(
      path: '/outstation',
      builder: (context, state) => const OutstationScreen(),
    ),
    GoRoute(
      path: '/ride-details',
      builder: (context, state) => const RideDetailsScreen(),
    ),
  ],
);
