import 'dart:developer';
import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  static final _localNotifications = FlutterLocalNotificationsPlugin();
  static final _firebaseMessaging = FirebaseMessaging.instance;
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    // Initialize local notifications
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidSettings);

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) {
        print('🔘 Notification Clicked: ${details.payload}');
      },
    );

    // Create notification channel (required for Android 8+)
    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
      const AndroidNotificationChannel(
        'default_channel',
        'Default Notifications',
        description: 'Used for all basic notifications',
        importance: Importance.max,
      ),
    );

    // ✅ Foreground
    FirebaseMessaging.onMessage.listen((message) {
      logMessage(message); // Log for debugging
      showLocalNotification(message);
    });

    // ✅ App opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      logMessage(message);
    });

    // ✅ App opened from terminated state
    final initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      logMessage(initialMessage);
      await showLocalNotification(initialMessage);
    }

    // ✅ Permissions
    if (Platform.isIOS) {
      await _firebaseMessaging.requestPermission();
    } else {
      await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
    }

    final token = await _firebaseMessaging.getToken();
    log("📱 FCM Token: $token");
  }

  // 🔔 Show notification using flutter_local_notifications
  static Future<void> showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null && android != null) {
      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          'default_channel',
          'Default Notifications',
          channelDescription: 'Used for all basic notifications',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
      );

      await _localNotifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        notification.title,
        notification.body,
        details,
      );
    }
  }

  // 🧾 Log the full RemoteMessage to analyze structure
  static void logMessage(RemoteMessage message) {
    log("📨 RemoteMessage: ${message.toMap()}");
    log("🔑 From: ${message.from}");
    log("🔔 Title: ${message.notification?.title}");
    log("📄 Body: ${message.notification?.body}");
    log("📦 Data: ${message.data}");
  }
}
