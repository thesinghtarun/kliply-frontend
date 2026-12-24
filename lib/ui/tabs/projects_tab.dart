import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/icon_const.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/controller/tabs/projects_controller.dart';
import 'package:kliply/ui/widgets/project_card.dart';

class ProjectsTab extends GetView<ProjectsController> {
  const ProjectsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(StringConst.myProjects, style: AppStyle.display),
                Icon(IconConst.search, size: 25.w,weight: 1000,),
              ],
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.only(bottom: 96.h),
                itemCount: controller.projects.length,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  final project = controller.projects[index];
                  return ProjectCard(
                    imagePath: project['image'] ?? '',
                    title: project['title'] ?? '',
                    subtitle: project['date-time'] ?? '',
                    duration: project['duration'] as String?,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
