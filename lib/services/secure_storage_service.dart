import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

abstract final class SecureKeys {
  static const String authToken = 'authToken';
  static const String fcmToken = 'fcmToken';
}

class SecureStorageService extends GetxService {
  static SecureStorageService get to => Get.find<SecureStorageService>();

  late final FlutterSecureStorage _storage;

  Future<SecureStorageService> init() async {
    _storage = const FlutterSecureStorage();
    return this;
  }

  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  Future<String?> read(String key) => _storage.read(key: key);

  Future<void> delete(String key) => _storage.delete(key: key);

  Future<void> clear() => _storage.deleteAll();

  Future<String?> getAuthToken() => read(SecureKeys.authToken);

  Future<void> saveAuthToken(String token) => write(SecureKeys.authToken, token);

  Future<void> deleteAuthToken() => delete(SecureKeys.authToken);

  Future<String?> getFcmToken() => read(SecureKeys.fcmToken);

  Future<void> saveFcmToken(String token) => write(SecureKeys.fcmToken, token);
}
