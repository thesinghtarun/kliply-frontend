import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:kliply/controller/onboarding_controller.dart';
import 'package:kliply/static/app_color.dart';
import 'package:kliply/static/app_style.dart';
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
          padding: const EdgeInsets.symmetric(horizontal: 24),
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
                            height: 300,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23),
                              gradient: const RadialGradient(
                                colors: [AppColor.purple, AppColor.black],
                                radius: 0.85,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(23),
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

                        const SizedBox(height: 24),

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
                              const SizedBox(height: AppStyle.space12),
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
                padding: const EdgeInsets.only(bottom: 24),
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
                                margin: const EdgeInsets.only(right: 8),
                                height: 8,
                                width: selected ? 26 : 8,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 15,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: AppColor.aiGradient,
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.purple.withAlpha(55),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                controller.isLastPage ? 'Get Started' : 'Next',
                                style: AppStyle.button.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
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
  const _OnboardingStarOverlay({
    required this.pageIndex,
    required this.child,
  });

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
          const _DecorItem(
            top: 22,
            left: 22,
            start: 0.0,
            end: 0.55,
            widget: GlowStar(size: 46, rotation: -0.15),
          ),
          const _DecorItem(
            top: 32,
            right: 26,
            start: 0.15,
            end: 0.68,
            widget: GlowCircle(size: 24),
          ),
          const _DecorItem(
            top: 72,
            right: 52,
            start: 0.25,
            end: 0.78,
            widget: GlowStar(size: 22, rotation: 0.2),
          ),
          const _DecorItem(
            bottom: 34,
            left: 28,
            start: 0.30,
            end: 0.85,
            widget: GlowCircle(
              size: 18,
              baseColor: AppColor.accent,
              deepColor: AppColor.deepPurple,
            ),
          ),
          const _DecorItem(
            bottom: 24,
            right: 24,
            start: 0.40,
            end: 1.0,
            widget: GlowStar(size: 36, rotation: 0.18),
          ),
        ];
      case 1:
        return [
          const _DecorItem(
            top: 20,
            right: 24,
            start: 0.0,
            end: 0.55,
            widget: GlowStar(size: 48, rotation: 0.14),
          ),
          const _DecorItem(
            top: 36,
            left: 28,
            start: 0.14,
            end: 0.68,
            widget: GlowCircle(size: 26),
          ),
          const _DecorItem(
            top: 84,
            left: 20,
            start: 0.26,
            end: 0.78,
            widget: GlowStar(size: 20, rotation: -0.22),
          ),
          const _DecorItem(
            bottom: 26,
            left: 26,
            start: 0.34,
            end: 0.88,
            widget: GlowStar(size: 34, rotation: -0.12),
          ),
          const _DecorItem(
            bottom: 42,
            right: 30,
            start: 0.42,
            end: 1.0,
            widget: GlowCircle(size: 20),
          ),
        ];
      default:
        return [
          const _DecorItem(
            bottom: 22,
            right: 22,
            start: 0.0,
            end: 0.55,
            widget: GlowStar(size: 50, rotation: math.pi / 14),
          ),
          const _DecorItem(
            top: 24,
            left: 24,
            start: 0.14,
            end: 0.66,
            widget: GlowStar(size: 34, rotation: -0.16),
          ),
          const _DecorItem(
            top: 26,
            right: 30,
            start: 0.24,
            end: 0.78,
            widget: GlowCircle(size: 26),
          ),
          const _DecorItem(
            bottom: 70,
            left: 22,
            start: 0.34,
            end: 0.88,
            widget: GlowCircle(
              size: 16,
              baseColor: AppColor.accent,
              deepColor: AppColor.deepPurple,
            ),
          ),
          const _DecorItem(
            bottom: 24,
            left: 44,
            start: 0.42,
            end: 1.0,
            widget: GlowStar(size: 22, rotation: 0.25),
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
                  curve: Interval(
                    item.start,
                    item.end,
                    curve: Curves.easeOut,
                  ),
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
