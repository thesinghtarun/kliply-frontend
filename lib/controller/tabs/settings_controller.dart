import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/services/device_info_service.dart';

class SettingsController extends GetxController {
  final RxInt coins = 1497.obs;
 String get appVersion => DeviceInfoService.to.appVersion;
  final RxString appLanguage = StringConst.english.obs;
  final RxString exportQuality = StringConst.medium.obs;
  final RxBool isNotificationEnabled = false.obs;

  

  void toggleNotification(bool value) {
    isNotificationEnabled.value = value;
  }
}
