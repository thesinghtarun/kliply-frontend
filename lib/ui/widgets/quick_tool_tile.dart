import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/icon_const.dart';

class QuickToolItem {
  const QuickToolItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final LinearGradient gradient;
  final VoidCallback? onTap;
}

class QuickToolTile extends StatelessWidget {
  const QuickToolTile({
    super.key,
    required this.item,
  });

  final QuickToolItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 68.w,
            height: 68.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18.r),
              gradient: item.gradient,
            ),
            child: Center(
              child: Icon(
                item.icon,
                size: 30.sp,
                color: AppColor.white,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            item.title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyle.body.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColor.lightText,
            ),
          ),
        ],
      ),
    );
  }
}

class QuickToolListTile extends StatelessWidget {
  const QuickToolListTile({
    super.key,
    required this.item,
  });

  final QuickToolItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: AppColor.dotInactive,
            width: 1.w,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 54.w,
              height: 54.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
                gradient: item.gradient,
              ),
              child: Center(
                child: Icon(
                  item.icon,
                  size: 26.sp,
                  color: AppColor.white,
                ),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyle.title.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColor.lightText,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    item.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyle.bodyMuted.copyWith(
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Icon(
              IconConst.next,
              size: 16.sp,
              color: AppColor.lightText,
            ),
          ],
        ),
      ),
    );
  }
}
