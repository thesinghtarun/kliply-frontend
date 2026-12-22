import 'package:kliply/const/string_const.dart';
import 'package:kliply/static/app_color.dart';
import 'package:kliply/static/app_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:kliply/const/image_const.dart';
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
            top: -100,
            right: -90,
            child: Container(
              height: 280,
              width: 280,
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
            bottom: -130,
            left: -100,
            child: Container(
              height: 320,
              width: 320,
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
                      height: 126,
                      width: 126,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: AppColor.softPurple,
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.purple.withAlpha(38),
                            blurRadius: 30,
                            offset: const Offset(0, 12),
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

                const SizedBox(height: 22),

                // Title animation
                FadeTransition(
                  opacity: controller.titleFade,
                  child: SlideTransition(
                    position: controller.titleSlide,
                    child: Text(
                      StringConst.appName,
                      style: AppStyle.display.copyWith(
                        fontSize: 54,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -2,
                        color: AppColor.lightText,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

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
            bottom: 55,
            left: 0,
            right: 0,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 150,
                  height: 4,
                  color: AppColor.purple.withAlpha(38),
                  child: AnimatedBuilder(
                    animation: controller.loadingAnimation,
                    builder: (context, child) {
                      const double trackWidth = 150;
                      const double indicatorWidth = 60;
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
                        borderRadius: BorderRadius.circular(10),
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
