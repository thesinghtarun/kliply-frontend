import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/controller/tabs/home_controller.dart';
import 'package:kliply/ui/widgets/quick_tool_tile.dart';

class StudioTab extends GetView<HomeController> {
  const StudioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(StringConst.studio, style: AppStyle.display),
          SizedBox(height: 4.h),
          Text(StringConst.studioSubtitle, style: AppStyle.bodyMuted),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: 96.h),
              itemCount: controller.quickTools.length,
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                return QuickToolListTile(item: controller.quickTools[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
