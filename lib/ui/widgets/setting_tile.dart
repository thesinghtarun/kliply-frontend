import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/icon_const.dart';

class SettingsGroupCard extends StatelessWidget {
  const SettingsGroupCard({
    super.key,
    required this.children,
  });

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: AppColor.dotInactive,
          width: 1.w,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Divider(
                height: 1.h,
                thickness: 1.h,
                indent: 66.w,
                endIndent: 16.w,
                color: AppColor.dotInactive.withAlpha(140),
              ),
          ],
        ],
      ),
    );
  }
}
class SettingTile extends StatelessWidget {
  const SettingTile({
    super.key,
    this.icon,
    this.imagePath,
    required this.title,
    this.trailingText,
    this.trailing,
    this.showChevron = true,
    this.onTap,
  }) : assert(icon != null || imagePath != null);

  final IconData? icon;
  final String? imagePath;
  final String title;
  final String? trailingText;
  final Widget? trailing;
  final bool showChevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 14.w,
          vertical: 12.h,
        ),
        child: Row(
          children: [
            Container(
              width: 38.w,
              height: 38.w,
              decoration: BoxDecoration(
                color: AppColor.softPurple,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: imagePath != null
                    ? Image.asset(
                        imagePath!,
                        width: 38.w,
                        height: 38.w,
                        fit: BoxFit.cover,
                        color: AppColor.bannerCaptionIcon,
                      )
                    : Center(
                        child: Icon(
                          icon,
                          size: 20.sp,
                          color: AppColor.purple,
                        ),
                      ),
              ),
            ),

            SizedBox(width: 14.w),

            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyle.body.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.lightText,
                ),
              ),
            ),

            if (trailing != null)
              trailing!
            else ...[
              if (trailingText != null) ...[
                Text(
                  trailingText!,
                  style: AppStyle.bodyMuted.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 6.w),
              ],
              if (showChevron)
                Icon(
                  IconConst.next,
                  size: 16.sp,
                  color: AppColor.muted,
                ),
            ],
          ],
        ),
      ),
    );
  }
}