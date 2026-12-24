import 'package:get/get.dart';
import 'package:kliply/bindings/feedback_binding.dart';
import 'package:kliply/bindings/home_binding.dart';
import 'package:kliply/bindings/onboarding_binding.dart';
import 'package:kliply/bindings/splash_binding.dart';
import 'package:kliply/home_screen.dart';
import 'package:kliply/ui/screens/feedback_screen.dart';
import 'package:kliply/ui/screens/splash_screen.dart';
import 'package:kliply/ui/screens/onboarding_screen.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashScreenBinding(),
    ),

    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),

    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: AppRoutes.feedback,
      page: () => const FeedbackScreen(),
      binding: FeedbackBinding(),
    ),
  ];
}