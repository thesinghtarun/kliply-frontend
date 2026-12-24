import 'package:kliply/routes/app_routes.dart';
import 'package:kliply/services/shared_pref_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kliply/const/image_const.dart';
import 'package:kliply/const/string_const.dart';

class OnboardingController extends GetxController {
  final RxInt currentIndex = 0.obs;

  /// `1` when moving forward (next), `-1` when moving backward (previous).
  final RxInt slideDirection = 1.obs;

  final List<String> images = [
    ImageConst.onBoarding1,
    ImageConst.onBoarding2,
    ImageConst.onBoarding3,
  ];

  final List<String> onboardingTitle = [
    StringConst.onboardingTitle1,
    StringConst.onboardingTitle2,
    StringConst.onboardingTitle3,
  ];

  final List<String> onboardingSubTitle = [
    StringConst.onboardingSubTitle1,
    StringConst.onboardingSubTitle2,
    StringConst.onboardingSubTitle3,
  ];

  bool get isLastPage => currentIndex.value == images.length - 1;

  void goToPage(int index) {
    if (index < 0 || index >= images.length || index == currentIndex.value) {
      return;
    }

    slideDirection.value = index > currentIndex.value ? 1 : -1;
    currentIndex.value = index;
  }

  void onHorizontalDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity;
    if (velocity == null) return;

    if (velocity < -200) {
      // Swipe right-to-left -> next item
      if (!isLastPage) {
        goToPage(currentIndex.value + 1);
      }
    } else if (velocity > 200) {
      // Swipe left-to-right -> previous item
      if (currentIndex.value > 0) {
        goToPage(currentIndex.value - 1);
      }
    }
  }

  // Called when the user taps Next.
  void nextPage() {
    if (isLastPage) {
      getStarted();
    } else {
      goToPage(currentIndex.value + 1);
    }
  }

  Future<void> getStarted() async {
    if (Get.isRegistered<SharedPrefService>()) {
      await Get.find<SharedPrefService>().setBool(
        PrefKeys.isOnboardingDone,
        true,
      );
    }
    // Navigate to home screen.
    Get.offAllNamed(AppRoutes.home);
  }
}
