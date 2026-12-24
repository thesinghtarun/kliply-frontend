import 'package:get/get.dart';
import 'package:kliply/controller/home_screen_controller.dart';
import 'package:kliply/controller/tabs/home_controller.dart';
import 'package:kliply/controller/tabs/projects_controller.dart';
import 'package:kliply/controller/tabs/settings_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeScreenController>(() => HomeScreenController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<ProjectsController>(() => ProjectsController());
    Get.lazyPut<SettingsController>(() => SettingsController());
  }
}
