import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/controller/home_screen_controller.dart';
import 'package:kliply/ui/tabs/home_tab.dart';
import 'package:kliply/ui/tabs/projects_tab.dart';
import 'package:kliply/ui/tabs/settings_tab.dart';
import 'package:kliply/ui/tabs/studio_tab.dart';

class HomeScreen extends GetView<HomeScreenController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(
          () => Stack(
            children: [
              IndexedStack(
                index: controller.selectedIndex.value,
                
                children: const [
                  HomeTab(),
                  StudioTab(),
                  ProjectsTab(),
                  SettingsTab(),
                ],
              ),
              Positioned(
                left: 20.w,
                right: 20.w,
                bottom: 12.h,
                child: SafeArea(
                  top: false,
                  child: _FloatingBottomNav(
                    selectedIndex: controller.selectedIndex.value,
                    onTap: controller.changeTabIndex,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FloatingBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _FloatingBottomNav({required this.selectedIndex, required this.onTap});

  static const Color selectedColor = AppColor.navSelected;

  static const List<IconData> icons = [
    Icons.home_rounded,
    Icons.auto_awesome_rounded,
    Icons.folder_rounded,
    Icons.settings_rounded,
  ];

  static const List<String> labels = ['Home', 'Studio', 'Projects', 'Settings'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68.h,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: AppColor.softPurple,
        borderRadius: BorderRadius.circular(40.r),
        border: Border.all(color: AppColor.ink.withAlpha(18), width: 1.w),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withAlpha(45),
            blurRadius: 25.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: Row(
        children: List.generate(icons.length, (index) {
          final isSelected = selectedIndex == index;

          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                decoration: BoxDecoration(
                  color: isSelected ? selectedColor : null,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icons[index],
                      size: 22.sp,
                      color: isSelected
                          ? AppColor.ink
                          : AppColor.muted,
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: isSelected
                          ? Padding(
                              padding: EdgeInsets.only(left: 7.w),
                              child: Text(
                                labels[index],
                                style: AppStyle.label.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.ink,
                                ),
                              ),
                            )
                          : const SizedBox(width: 0),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
