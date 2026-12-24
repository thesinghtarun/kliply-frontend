import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kliply/const/app_color.dart';

class AppStyle {
  AppStyle._();

  static const String fontFamily = 'Inter';

  // Typography Scale (Figma)
  static TextStyle get display => TextStyle(
    fontFamily: fontFamily,
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    color: AppColor.black,
    height: 1.2,
  );

  static TextStyle get heading => TextStyle(
    fontFamily: fontFamily,
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: AppColor.black,
    height: 1.25,
  );

  static TextStyle get title => TextStyle(
    fontFamily: fontFamily,
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: AppColor.black,
    height: 1.3,
  );

  /// Alias for [title]
  static TextStyle get subheading => title;

  static TextStyle get body => TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColor.black,
    height: 1.45,
  );

  static TextStyle get bodyMuted => TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColor.muted,
    height: 1.45,
  );

  static TextStyle get button => TextStyle(
    fontFamily: fontFamily,
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    color: AppColor.black,
    height: 1.2,
  );

  static TextStyle get label => TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColor.muted,
    height: 1.3,
  );

  // Spacing Scale (Figma)
  static double get space4 => 4.h;
  static double get space8 => 8.h;
  static double get space12 => 12.h;
  static double get space16 => 16.h;
  static double get space20 => 20.h;
  static double get space24 => 24.h;
  static double get space32 => 32.h;
  static double get space40 => 40.h;
}
