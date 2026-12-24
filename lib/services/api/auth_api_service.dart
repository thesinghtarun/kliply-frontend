import 'package:get/get.dart';
import 'package:kliply/routes/api_routes.dart';
import 'package:kliply/services/api/dio_client.dart';
import 'package:kliply/services/device_info_service.dart';
import 'package:kliply/services/fcm_service.dart';
import 'package:kliply/services/secure_storage_service.dart';

class AuthApiService extends GetxService {
  static AuthApiService get to => Get.find<AuthApiService>();

  Future<bool> guestLogin() async {
    try {
      final devicePayload = await DeviceInfoService.to.getDevicePayload();

      final fcmToken = Get.isRegistered<FcmService>()
          ? await FcmService.to.getOrFetchToken()
          : '';

      final payload = {
        ...devicePayload,
        'fcmToken': fcmToken,
      };

      final response = await DioClient.to.post(
        ApiRoutes.guestLogin,
        data: payload,
      );

      final token = _extractToken(response.data);
      if (token != null &&
          token.isNotEmpty &&
          Get.isRegistered<SecureStorageService>()) {
        await SecureStorageService.to.saveAuthToken(token);
      }

      return true;
    } catch (_) {
      return false;
    }
  }

  String? _extractToken(dynamic data) {
    if (data is! Map) return null;
    final direct = data['token'] ?? data['accessToken'];
    if (direct is String && direct.isNotEmpty) return direct;

    final nested = data['data'];
    if (nested is Map) {
      final nestedToken = nested['token'] ?? nested['accessToken'];
      if (nestedToken is String && nestedToken.isNotEmpty) return nestedToken;
    }
    return null;
  }
}
