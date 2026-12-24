import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kliply/routes/app_routes.dart';
import 'package:kliply/services/api/auth_api_service.dart';
import 'package:kliply/services/shared_pref_service.dart';

class SplashController extends GetxController
    with GetTickerProviderStateMixin {

  late AnimationController introController;
  late AnimationController loadingController;

  late Animation<double> logoFade;
  late Animation<double> logoScale;

  late Animation<double> titleFade;
  late Animation<Offset> titleSlide;

  late Animation<double> subtitleFade;
  late Animation<Offset> subtitleSlide;

  late Animation<double> loadingAnimation;

  @override
  void onInit() {
    super.onInit();

    introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    logoFade = CurvedAnimation(
      parent: introController,
      curve: const Interval(0.0, 0.35, curve: Curves.easeIn),
    );

    logoScale = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(
        parent: introController,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOutBack),
      ),
    );

    titleFade = CurvedAnimation(
      parent: introController,
      curve: const Interval(0.40, 0.65, curve: Curves.easeIn),
    );

    titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: introController,
        curve: const Interval(0.40, 0.65, curve: Curves.easeOut),
      ),
    );

    subtitleFade = CurvedAnimation(
      parent: introController,
      curve: const Interval(0.70, 0.95, curve: Curves.easeIn),
    );

    subtitleSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: introController,
        curve: const Interval(0.70, 0.95, curve: Curves.easeOut),
      ),
    );

    // Loading animation
    loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    loadingAnimation = CurvedAnimation(
      parent: loadingController,
      curve: Curves.linear,
    );

    // Start loading after intro completes
    introController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        startLoading();
      }
    });
  }

  Future<void> startLoading() async {
    loadingController.repeat();

    if (Get.isRegistered<AuthApiService>()) {
      await AuthApiService.to.guestLogin();
    }

    if (isClosed) return;

    final isOnboardingDone = Get.isRegistered<SharedPrefService>()
        ? Get.find<SharedPrefService>().getBool(PrefKeys.isOnboardingDone)
        : false;

    Get.offNamed(
      isOnboardingDone ? AppRoutes.home : AppRoutes.onboarding,
    );
  }

  @override
  void onReady() {
    super.onReady();
    introController.forward();
  }

  @override
  void onClose() {
    introController.dispose();
    loadingController.dispose();
    super.onClose();
  }
}
