import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';

class FeatureBannerItem {
  const FeatureBannerItem({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.icon,
    required this.gradient,
    required this.iconBgColor,
    required this.iconColor,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String imagePath;
  final IconData icon;
  final LinearGradient gradient;
  final Color iconBgColor;
  final Color iconColor;
  final VoidCallback? onTap;
}

class FeatureBannerCard extends StatelessWidget {
  const FeatureBannerCard({
    super.key,
    required this.item,
  });

  final FeatureBannerItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        height: 160.h,
        padding: EdgeInsets.fromLTRB(16.w, 14.h, 10.w, 18.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          gradient: item.gradient,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 36.w,
                    height: 36.w,
                    decoration: BoxDecoration(
                      color: item.iconBgColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        item.icon,
                        size: 19.sp,
                        color: item.iconColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyle.title.copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColor.lightText,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    item.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyle.body.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                      color: AppColor.lightText,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              flex: 5,
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
