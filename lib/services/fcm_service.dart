import 'dart:async';
import 'dart:developer' as developer;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:kliply/services/secure_storage_service.dart';
import 'package:kliply/ui/widgets/app_snackbar.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  if (kDebugMode) {
    developer.log(
      'Background message: ${message.messageId}',
      name: 'FCM',
    );
  }
}

class FcmService extends GetxService {
  static FcmService get to => Get.find<FcmService>();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final RxnString fcmToken = RxnString();
  bool _permissionRequested = false;

  Future<FcmService> init() async {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    _listenTokenRefresh();
    _listenForegroundMessages();
    unawaited(_setupAsync());

    return this;
  }

  Future<void> _setupAsync() async {
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    await _handleInitialAndOpenedMessages();
  }

  Future<void> _requestPermissionIfNeeded() async {
    if (_permissionRequested) return;
    _permissionRequested = true;
    try {
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      if (kDebugMode) {
        developer.log(
          'Notification permission: ${settings.authorizationStatus}',
          name: 'FCM',
        );
      }
    } catch (e) {
      if (kDebugMode) {
        developer.log('Permission request failed: $e', name: 'FCM');
      }
    }
  }

  Future<String> getOrFetchToken({
    Duration timeout = const Duration(seconds: 4),
  }) async {
    final memoryToken = fcmToken.value;
    if (memoryToken != null && memoryToken.isNotEmpty) {
      return memoryToken;
    }

    if (Get.isRegistered<SecureStorageService>()) {
      final storedToken = await SecureStorageService.to.getFcmToken();
      if (storedToken != null && storedToken.isNotEmpty) {
        fcmToken.value = storedToken;
        return storedToken;
      }
    }

    try {
      await _requestPermissionIfNeeded();
      final tokenFuture = _messaging.onRegistered.first.timeout(timeout);
      await _messaging.register();
      final token = await tokenFuture;
      if (token.isNotEmpty) {
        fcmToken.value = token;
        if (Get.isRegistered<SecureStorageService>()) {
          await SecureStorageService.to.saveFcmToken(token);
        }
        return token;
      }
    } catch (e) {
      if (kDebugMode) {
        developer.log('Failed to fetch FCM token: $e', name: 'FCM');
      }
    }

    return '';
  }

  void _listenTokenRefresh() {
    _messaging.onRegistered.listen((newToken) async {
      if (newToken.isEmpty) return;
      fcmToken.value = newToken;
      if (Get.isRegistered<SecureStorageService>()) {
        await SecureStorageService.to.saveFcmToken(newToken);
      }
      if (kDebugMode) {
        developer.log('FCM Token saved: $newToken', name: 'FCM');
      }
    });
  }

  void _listenForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (kDebugMode) {
        developer.log(
          'Foreground message: ${notification?.title ?? message.messageId}',
          name: 'FCM',
        );
      }
      if (notification != null) {
        AppSnackbar.info(
          title: notification.title ?? '',
          message: notification.body ?? '',
          position: SnackPosition.TOP,
        );
      }
    });
  }

  Future<void> _handleInitialAndOpenedMessages() async {
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _onNotificationTap(initialMessage);
    }

    FirebaseMessaging.onMessageOpenedApp.listen(_onNotificationTap);
  }

  void _onNotificationTap(RemoteMessage message) {
    if (kDebugMode) {
      developer.log(
        'Notification tapped: ${message.data}',
        name: 'FCM',
      );
    }
  }

  Future<void> subscribeToTopic(String topic) =>
      _messaging.subscribeToTopic(topic);

  Future<void> unsubscribeFromTopic(String topic) =>
      _messaging.unsubscribeFromTopic(topic);
}
