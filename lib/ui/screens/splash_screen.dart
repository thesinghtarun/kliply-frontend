import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/image_const.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/controller/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.lightBackground,
      body: Stack(
        children: [
          // Top gradient decoration
          Positioned(
            top: -100.h,
            right: -90.w,
            child: Container(
              height: 280.w,
              width: 280.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColor.purple.withAlpha(51),
                    AppColor.blue.withAlpha(20),
                  ],
                ),
              ),
            ),
          ),

          // Bottom gradient decoration
          Positioned(
            bottom: -130.h,
            left: -100.w,
            child: Container(
              height: 320.w,
              width: 320.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColor.blue.withAlpha(41),
                    AppColor.purple.withAlpha(20),
                  ],
                ),
              ),
            ),
          ),

          // Main content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo animation
                FadeTransition(
                  opacity: controller.logoFade,
                  child: ScaleTransition(
                    scale: controller.logoScale,
                    child: Container(
                      height: 126.w,
                      width: 126.w,
                      padding: EdgeInsets.all(22.w),
                      decoration: BoxDecoration(
                        color: AppColor.softPurple,
                        borderRadius: BorderRadius.circular(34.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.purple.withAlpha(38),
                            blurRadius: 30.r,
                            offset: Offset(0, 12.h),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        ImageConst.splashLogo,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 22.h),

                // Title animation
                FadeTransition(
                  opacity: controller.titleFade,
                  child: SlideTransition(
                    position: controller.titleSlide,
                    child: Text(
                      StringConst.appName,
                      style: AppStyle.display.copyWith(
                        fontSize: 54.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -2,
                        color: AppColor.lightText,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: AppStyle.space8),

                // Subtitle animation
                FadeTransition(
                  opacity: controller.subtitleFade,
                  child: SlideTransition(
                    position: controller.subtitleSlide,
                    child: Text(
                      StringConst.splashCaption,
                      style: AppStyle.body.copyWith(
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.2,
                        color: AppColor.muted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Continuous left-to-right infinite loading indicator
          Positioned(
            bottom: 55.h,
            left: 0,
            right: 0,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  width: 150.w,
                  height: 4.h,
                  color: AppColor.purple.withAlpha(38),
                  child: AnimatedBuilder(
                    animation: controller.loadingAnimation,
                    builder: (context, child) {
                      final double trackWidth = 150.w;
                      final double indicatorWidth = 60.w;
                      final double left = -indicatorWidth +
                          (trackWidth + indicatorWidth) *
                              controller.loadingAnimation.value;

                      return Stack(
                        children: [
                          Positioned(
                            left: left,
                            top: 0,
                            bottom: 0,
                            width: indicatorWidth,
                            child: child!,
                          ),
                        ],
                      );
                    },
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        gradient: AppColor.aiGradient,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
