import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/icon_const.dart';

enum AppSnackbarType { success, info, error }

class AppSnackbar {
  AppSnackbar._();

  static void success({
    required String title,
    required String message,
    SnackPosition position = SnackPosition.BOTTOM,
    Duration duration = const Duration(seconds: 2),
  }) {
    show(
      title: title,
      message: message,
      type: AppSnackbarType.success,
      position: position,
      duration: duration,
    );
  }

  static void info({
    required String title,
    required String message,
    SnackPosition position = SnackPosition.BOTTOM,
    Duration duration = const Duration(seconds: 2),
  }) {
    show(
      title: title,
      message: message,
      type: AppSnackbarType.info,
      position: position,
      duration: duration,
    );
  }

  static void error({
    required String title,
    required String message,
    SnackPosition position = SnackPosition.BOTTOM,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      title: title,
      message: message,
      type: AppSnackbarType.error,
      position: position,
      duration: duration,
    );
  }

  static void show({
    required String title,
    required String message,
    AppSnackbarType type = AppSnackbarType.info,
    SnackPosition position = SnackPosition.BOTTOM,
    Duration duration = const Duration(seconds: 2),
  }) {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    final _SnackbarConfig config = switch (type) {
      AppSnackbarType.success => const _SnackbarConfig(
        color: AppColor.success,
        icon: IconConst.check,
      ),
      AppSnackbarType.info => const _SnackbarConfig(
        color: AppColor.blue,
        icon: IconConst.info,
      ),
      AppSnackbarType.error => const _SnackbarConfig(
        color: AppColor.error,
        icon: IconConst.alert,
      ),
    };

    Get.snackbar(
      '',
      '',
      snackPosition: position,
      snackStyle: SnackStyle.GROUNDED,
      duration: duration,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      borderRadius: 16.r,
      backgroundColor: AppColor.white,
      borderColor: config.color.withAlpha(75),
      borderWidth: 1.w,
      boxShadows: [
        BoxShadow(
          color: AppColor.black.withAlpha(20),
          blurRadius: 18.r,
          offset: Offset(0, 6.h),
        ),
      ],
      titleText: const SizedBox.shrink(),
      messageText: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: config.color.withAlpha(30),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(config.icon, size: 18.sp, color: config.color),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.title.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.lightText,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.bodyMuted.copyWith(fontSize: 12.5.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SnackbarConfig {
  const _SnackbarConfig({required this.color, required this.icon});

  final Color color;
  final IconData icon;
}
