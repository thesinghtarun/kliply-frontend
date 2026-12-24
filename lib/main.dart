import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/routes/app_pages.dart';
import 'package:kliply/routes/app_routes.dart';
import 'package:kliply/services/api/auth_api_service.dart';
import 'package:kliply/services/api/dio_client.dart';
import 'package:kliply/services/device_info_service.dart';
import 'package:kliply/services/fcm_service.dart';
import 'package:kliply/services/secure_storage_service.dart';
import 'package:kliply/services/shared_pref_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await SystemChrome.setPreferredOrientations([.portraitUp]);
  await Get.putAsync<SharedPrefService>(() => SharedPrefService().init());
  await Get.putAsync<SecureStorageService>(() => SecureStorageService().init());
  await Get.putAsync<DeviceInfoService>(() => DeviceInfoService().init());
  await Get.putAsync<DioClient>(() => DioClient().init());
  Get.put<AuthApiService>(AuthApiService(), permanent: true);
  await Get.putAsync<FcmService>(() => FcmService().init());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Kliply',
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.splash,
          getPages: AppPages.routes,
        );
      },
    );
  }
}
