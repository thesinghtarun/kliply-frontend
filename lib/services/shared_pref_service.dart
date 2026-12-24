import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract final class PrefKeys {
  static const String isOnboardingDone = 'isOnboardingDone';
  static const String authToken = 'authToken';
  static const String fcmToken = 'fcmToken';
}

class SharedPrefService extends GetxService {
  static SharedPrefService get to => Get.find<SharedPrefService>();

  late final SharedPreferences _prefs;

  Future<SharedPrefService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  static Type _typeOf<T>() => T;

  T? getValue<T>(String key) {
    final value = _prefs.get(key);
    if (value is T) return value;
    if (T == _typeOf<List<String>>() && value is List<Object?>) {
      return value.whereType<String>().toList() as T;
    }
    return null;
  }

  Future<bool> setValue<T>(String key, T value) {
    return switch (value) {
      String v => _prefs.setString(key, v),
      int v => _prefs.setInt(key, v),
      double v => _prefs.setDouble(key, v),
      bool v => _prefs.setBool(key, v),
      List<String> v => _prefs.setStringList(key, v),
      _ => throw UnsupportedError(
          'SharedPrefService does not support type ${value.runtimeType}',
        ),
    };
  }

  bool getBool(String key, {bool defaultValue = false}) {
    return _prefs.getBool(key) ?? defaultValue;
  }

  Future<bool> setBool(String key, bool value) {
    return _prefs.setBool(key, value);
  }

  String? getString(String key) => _prefs.getString(key);

  Future<bool> setString(String key, String value) {
    return _prefs.setString(key, value);
  }

  int? getInt(String key) => _prefs.getInt(key);

  Future<bool> setInt(String key, int value) {
    return _prefs.setInt(key, value);
  }

  double? getDouble(String key) => _prefs.getDouble(key);

  Future<bool> setDouble(String key, double value) {
    return _prefs.setDouble(key, value);
  }

  List<String>? getStringList(String key) => _prefs.getStringList(key);

  Future<bool> setStringList(String key, List<String> value) {
    return _prefs.setStringList(key, value);
  }

  bool containsKey(String key) => _prefs.containsKey(key);

  Future<bool> remove(String key) => _prefs.remove(key);

  Future<bool> clear() => _prefs.clear();
}
