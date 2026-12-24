import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/controller/onboarding_controller.dart';
import 'package:kliply/ui/widgets/glow_circle.dart';
import 'package:kliply/ui/widgets/glow_star.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Widget _buildDirectionalTransition(
    Widget child,
    Animation<double> animation,
    Key currentKey,
    int direction, {
    double offsetScale = 0.25,
  }) {
    final isIncoming = child.key == currentKey;
    final beginOffset = isIncoming
        ? Offset(direction * offsetScale, 0)
        : Offset(-direction * offsetScale, 0);

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: beginOffset,
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    return Scaffold(
      backgroundColor: AppColor.lightBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppStyle.space24),
          child: Column(
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragEnd: controller.onHorizontalDragEnd,
                  child: Obx(() {
                    final index = controller.currentIndex.value;
                    final direction = controller.slideDirection.value;
                    final imageKey = ValueKey('onboarding_image_$index');
                    final textKey = ValueKey('onboarding_text_$index');

                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Image
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 420),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) =>
                              _buildDirectionalTransition(
                                child,
                                animation,
                                imageKey,
                                direction,
                                offsetScale: 0.28,
                              ),
                          child: Container(
                            key: imageKey,
                            width: double.infinity,
                            height: 300.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23.r),
                              gradient: const RadialGradient(
                                colors: [AppColor.purple, AppColor.black],
                                radius: 0.85,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(23.r),
                              child: _OnboardingStarOverlay(
                                pageIndex: index,
                                child: Image.asset(
                                  controller.images[index],
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: AppStyle.space24),

                        // Title & Subtitle
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 380),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) =>
                              _buildDirectionalTransition(
                                child,
                                animation,
                                textKey,
                                direction,
                                offsetScale: 0.18,
                              ),
                          child: Column(
                            key: textKey,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                controller.onboardingTitle[index],
                                textAlign: TextAlign.center,
                                style: AppStyle.heading.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.8,
                                  color: AppColor.lightText,
                                ),
                              ),
                              SizedBox(height: AppStyle.space12),
                              Text(
                                controller.onboardingSubTitle[index],
                                textAlign: TextAlign.center,
                                style: AppStyle.body.copyWith(
                                  fontWeight: FontWeight.w500,
                                  height: 1.6,
                                  color: AppColor.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
              // Bottom navigation
              Padding(
                padding: EdgeInsets.only(bottom: 24.h),
                child: Row(
                  children: [
                    // Onboarding dots
                    Expanded(
                      child: Obx(
                        () => Row(
                          children: List.generate(controller.images.length, (
                            index,
                          ) {
                            final selected =
                                controller.currentIndex.value == index;

                            return GestureDetector(
                              onTap: () => controller.goToPage(index),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 350),
                                curve: Curves.easeInOut,
                                margin: EdgeInsets.only(right: 8.w),
                                height: 8.h,
                                width: selected ? 26.w : 8.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r),
                                  color: selected
                                      ? AppColor.purple
                                      : AppColor.dotInactive,
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),

                    // Next button
                    Obx(
                      () => GestureDetector(
                        onTap: controller.nextPage,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: EdgeInsets.symmetric(
                            horizontal: 28.w,
                            vertical: 15.h,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            gradient: AppColor.aiGradient,
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.purple.withAlpha(55),
                                blurRadius: 16.r,
                                offset: Offset(0, 6.h),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                controller.isLastPage ? 'Get Started' : 'Next',
                                style: AppStyle.button.copyWith(
                                  fontSize: 14.sp,
                                  color: AppColor.ink,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 18.sp,
                                color: AppColor.ink,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DecorItem {
  const _DecorItem({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.start,
    required this.end,
    required this.widget,
  });

  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final double start;
  final double end;
  final Widget widget;
}

class _OnboardingStarOverlay extends StatefulWidget {
  const _OnboardingStarOverlay({required this.pageIndex, required this.child});

  final int pageIndex;
  final Widget child;

  @override
  State<_OnboardingStarOverlay> createState() => _OnboardingStarOverlayState();
}

class _OnboardingStarOverlayState extends State<_OnboardingStarOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_DecorItem> _itemsForPage(int index) {
    switch (index) {
      case 0:
        return [
          _DecorItem(
            top: 22.h,
            left: 22.w,
            start: 0.0,
            end: 0.55,
            widget: GlowStar(size: 46.w, rotation: -0.15),
          ),
          _DecorItem(
            top: 32.h,
            right: 26.w,
            start: 0.15,
            end: 0.68,
            widget: GlowCircle(size: 24.w),
          ),
          _DecorItem(
            top: 72.h,
            right: 52.w,
            start: 0.25,
            end: 0.78,
            widget: GlowStar(size: 22.w, rotation: 0.2),
          ),
          _DecorItem(
            bottom: 34.h,
            left: 28.w,
            start: 0.30,
            end: 0.85,
            widget: GlowCircle(
              size: 18.w,
              baseColor: AppColor.accent,
              deepColor: AppColor.deepPurple,
            ),
          ),
          _DecorItem(
            bottom: 24.h,
            right: 24.w,
            start: 0.40,
            end: 1.0,
            widget: GlowStar(size: 36.w, rotation: 0.18),
          ),
        ];
      case 1:
        return [
          _DecorItem(
            top: 20.h,
            right: 24.w,
            start: 0.0,
            end: 0.55,
            widget: GlowStar(size: 48.w, rotation: 0.14),
          ),
          _DecorItem(
            top: 36.h,
            left: 28.w,
            start: 0.14,
            end: 0.68,
            widget: GlowCircle(size: 26.w),
          ),
          _DecorItem(
            top: 84.h,
            left: 20.w,
            start: 0.26,
            end: 0.78,
            widget: GlowStar(size: 20.w, rotation: -0.22),
          ),
          _DecorItem(
            bottom: 26.h,
            left: 26.w,
            start: 0.34,
            end: 0.88,
            widget: GlowStar(size: 34.w, rotation: -0.12),
          ),
          _DecorItem(
            bottom: 42.h,
            right: 30.w,
            start: 0.42,
            end: 1.0,
            widget: GlowCircle(size: 20.w),
          ),
        ];
      default:
        return [
          _DecorItem(
            bottom: 22.h,
            right: 22.w,
            start: 0.0,
            end: 0.55,
            widget: GlowStar(size: 50.w, rotation: math.pi / 14),
          ),
          _DecorItem(
            top: 24.h,
            left: 24.w,
            start: 0.14,
            end: 0.66,
            widget: GlowStar(size: 34.w, rotation: -0.16),
          ),
          _DecorItem(
            top: 26.h,
            right: 30.w,
            start: 0.24,
            end: 0.78,
            widget: GlowCircle(size: 26.w),
          ),
          _DecorItem(
            bottom: 70.h,
            left: 22.w,
            start: 0.34,
            end: 0.88,
            widget: GlowCircle(
              size: 16.w,
              baseColor: AppColor.accent,
              deepColor: AppColor.deepPurple,
            ),
          ),
          _DecorItem(
            bottom: 24.h,
            left: 44.w,
            start: 0.42,
            end: 1.0,
            widget: GlowStar(size: 22.w, rotation: 0.25),
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _itemsForPage(widget.pageIndex);

    return Stack(
      fit: StackFit.expand,
      children: [
        Center(child: widget.child),
        for (final item in items)
          Positioned(
            top: item.top,
            bottom: item.bottom,
            left: item.left,
            right: item.right,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final t = CurvedAnimation(
                  parent: _controller,
                  curve: Interval(
                    item.start,
                    item.end,
                    curve: Curves.easeOutBack,
                  ),
                ).value;

                final opacity = CurvedAnimation(
                  parent: _controller,
                  curve: Interval(item.start, item.end, curve: Curves.easeOut),
                ).value;

                return Opacity(
                  opacity: opacity.clamp(0.0, 1.0),
                  child: Transform.scale(
                    scale: t.clamp(0.0, 1.25),
                    child: child,
                  ),
                );
              },
              child: item.widget,
            ),
          ),
      ],
    );
  }
}
