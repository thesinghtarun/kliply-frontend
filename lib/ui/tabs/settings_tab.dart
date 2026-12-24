import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/icon_const.dart';
import 'package:kliply/const/image_const.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/controller/tabs/settings_controller.dart';
import 'package:kliply/routes/app_routes.dart';
import 'package:kliply/ui/widgets/setting_tile.dart';

class SettingsTab extends GetView<SettingsController> {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(StringConst.settings, style: AppStyle.display),
          SizedBox(height: 16.h),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: 96.h),
              child: Column(
                children: [
                  const _UpgradeToProCard(),
                  SizedBox(height: 16.h),
                  Obx(
                    () => SettingsGroupCard(
                      children: [
                        SettingTile(
                          icon: IconConst.coins,
                          title: StringConst.coins,
                          trailingText: controller.coins.value.toString(),
                        ),
                        SettingTile(
                          icon: IconConst.globe,
                          title: StringConst.appLanguage,
                          trailingText: controller.appLanguage.value,
                        ),
                        SettingTile(
                          icon: IconConst.quality,
                          title: StringConst.exportQuality,
                          trailingText: controller.exportQuality.value,
                        ),
                        SettingTile(
                          icon: IconConst.bell,
                          title: StringConst.notification,
                          trailing: CupertinoSwitch(
                            value: controller.isNotificationEnabled.value,
                            activeTrackColor: AppColor.purple,
                            onChanged: controller.toggleNotification,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),
                  SettingsGroupCard(
                    children: [
                      const SettingTile(
                        icon: IconConst.star,
                        title: StringConst.rateThisApp,
                      ),
                      const SettingTile(
                        icon: IconConst.share,
                        title: StringConst.shareApp,
                      ),
                      SettingTile(
                        icon: IconConst.message,
                        title: StringConst.sendFeedback,
                        onTap: () => Get.toNamed(AppRoutes.feedback),
                      ),
                      const SettingTile(
                        icon: IconConst.shield,
                        title: StringConst.privacyPolicy,
                      ),
                      const SettingTile(
                        icon: IconConst.terms,
                        title: StringConst.termsOfUse,
                      ),
                      const SettingTile(
                        icon: IconConst.login,
                        title: StringConst.testLogin,
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    '${StringConst.appName} ${controller.appVersion}',
                    style: AppStyle.bodyMuted,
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

class _UpgradeToProCard extends StatelessWidget {
  const _UpgradeToProCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        gradient: AppColor.aiGradient,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          Container(
            width: 44.w,
            height: 44.w,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColor.white.withAlpha(45),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Image.asset(ImageConst.crownIcon, fit: BoxFit.contain),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  StringConst.upgradeToPro,
                  style: AppStyle.title.copyWith(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColor.white,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  StringConst.upgradeToProSubtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.body.copyWith(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColor.white.withAlpha(220),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Icon(IconConst.next, size: 16.sp, color: AppColor.white),
        ],
      ),
    );
  }
}
