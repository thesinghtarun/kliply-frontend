import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:kliply/const/api_const.dart';
import 'package:kliply/services/secure_storage_service.dart';

class ApiInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers.putIfAbsent('Accept', () => ApiConst.accept);
    options.headers.putIfAbsent('Content-Type', () => ApiConst.contentType);

    if (Get.isRegistered<SecureStorageService>()) {
      final token = await SecureStorageService.to.getAuthToken();
      if (token != null && token.isNotEmpty) {
        options.headers[ApiConst.authorizationHeader] =
            '${ApiConst.bearerPrefix} $token';
      }
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401 &&
        Get.isRegistered<SecureStorageService>()) {
      await SecureStorageService.to.deleteAuthToken();
    }
    handler.next(err);
  }
}
