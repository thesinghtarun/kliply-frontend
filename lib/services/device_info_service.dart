import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

class DeviceInfoService extends GetxService {
  static DeviceInfoService get to => Get.find<DeviceInfoService>();

  static const MethodChannel _specsChannel =
      MethodChannel('com.kliply.editor.video.ai/device_specs');

  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();
  PackageInfo? _packageInfo;

  String get appVersion => _packageInfo?.version ?? '';

  Future<DeviceInfoService> init() async {
    _packageInfo = await PackageInfo.fromPlatform();
    return this;
  }

  Future<String> getDeviceId() async {
    if (Platform.isAndroid) {
      final android = await _deviceInfo.androidInfo;
      return android.id;
    }
    if (Platform.isIOS) {
      final ios = await _deviceInfo.iosInfo;
      return ios.identifierForVendor ?? 'unknown';
    }
    return 'unknown';
  }

  Future<(String, String)> _getRamAndRom() async {
    if (!Platform.isAndroid) return ('0', '0');
    try {
      final result = await _specsChannel
          .invokeMapMethod<String, dynamic>('getRamAndRom');
      final ram = result?['ram']?.toString() ?? '0';
      final rom = result?['rom']?.toString() ?? '0';
      return (ram, rom);
    } catch (_) {
      return ('0', '0');
    }
  }

  Future<Map<String, String>> getDevicePayload() async {
    final packageInfo = _packageInfo ?? await PackageInfo.fromPlatform();
    final appVersion = packageInfo.version;

    if (Platform.isAndroid) {
      final android = await _deviceInfo.androidInfo;
      final (ram, rom) = await _getRamAndRom();
      return {
        'deviceId': android.id,
        'platform': 'Android',
        'ram': ram,
        'rom': rom,
        'osVersion': 'Android ${android.version.release}',
        'appVersion': appVersion,
      };
    }

    if (Platform.isIOS) {
      final ios = await _deviceInfo.iosInfo;
      return {
        'deviceId': ios.identifierForVendor ?? 'unknown',
        'platform': 'iOS',
        'ram': '0',
        'rom': '0',
        'osVersion': 'iOS ${ios.systemVersion}',
        'appVersion': appVersion,
      };
    }

    return {
      'deviceId': 'unknown',
      'platform': Platform.operatingSystem,
      'ram': '0',
      'rom': '0',
      'osVersion': Platform.operatingSystemVersion,
      'appVersion': appVersion,
    };
  }
}
