import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/icon_const.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/controller/tabs/home_controller.dart';
import 'package:kliply/ui/widgets/current_coins.dart';
import 'package:kliply/ui/widgets/feature_banner_card.dart';
import 'package:kliply/ui/widgets/project_card.dart';
import 'package:kliply/ui/widgets/quick_tool_tile.dart';

class HomeTab extends GetView<HomeController> {
  const HomeTab({super.key});

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onSeeAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppStyle.heading),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onSeeAll,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                StringConst.seeAll,
                style: AppStyle.body.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.lightText,
                ),
              ),
              SizedBox(width: 2.w),
              Icon(IconConst.next, size: 14.sp, color: AppColor.lightText),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final recentProjects = controller.recentProjects;

    return Padding(
      padding: .only(left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(StringConst.appName, style: AppStyle.display),
              const CurrentCoins(),
            ],
          ),

          SizedBox(height: 15.h),

          SizedBox(
            height: 160.h,
            child: Stack(
              children: [
                Listener(
                  onPointerDown: (_) => controller.stopBannerAutoScroll(),
                  onPointerUp: (_) => controller.startBannerAutoScroll(),
                  onPointerCancel: (_) => controller.startBannerAutoScroll(),
                  child: PageView.builder(
                    controller: controller.bannerPageController,
                    onPageChanged: controller.onBannerPageChanged,
                    itemBuilder: (context, index) {
                      final item =
                          controller.featureBanners[index %
                              controller.featureBanners.length];
                      return FeatureBannerCard(item: item);
                    },
                  ),
                ),
                Positioned(
                  bottom: 10.h,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Obx(
                      () => Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.white.withAlpha(190),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(
                            controller.featureBanners.length,
                            (index) {
                              final isSelected =
                                  controller.currentBannerIndex.value == index;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                margin: EdgeInsets.symmetric(horizontal: 3.w),
                                height: 6.h,
                                width: isSelected ? 16.w : 6.w,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColor.purple
                                      : AppColor.dotInactive,
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15.h),

          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: 96.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(
                    title: StringConst.quickTools,
                    onSeeAll: controller.openStudioTab,
                  ),

                  SizedBox(height: 14.h),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.quickTools.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 8.h,
                      crossAxisSpacing: 12.w,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (context, index) {
                      return QuickToolTile(item: controller.quickTools[index]);
                    },
                  ),

                  SizedBox(height: 7.h),
                  _buildSectionHeader(
                    title: StringConst.recentProjects,
                    onSeeAll: controller.openProjectsTab,
                  ),

                  SizedBox(height: 12.h),

                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: recentProjects.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 10.h),
                    itemBuilder: (context, index) {
                      final project = recentProjects[index];
                      return ProjectCard(
                        imagePath: project['image'] ?? '',
                        title: project['title'] ?? '',
                        subtitle: project['date-time'] ?? '',
                        duration: project['duration'] as String?,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
