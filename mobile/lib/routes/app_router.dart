import 'package:flutter/material.dart';

import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/health_screen.dart';
import '../screens/tracking_screen.dart';
import '../screens/booking_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case SplashScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      case LoginScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case HomeScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case HealthScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const HealthScreen(),
          settings: settings,
        );

      case TrackingScreen.routeName:
        final bookingId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => TrackingScreen(bookingId: bookingId),
        );

      case BookingScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const BookingScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
    }
  }
}
