import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> _requestLocalNotificationPermission() async {
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()!
        .requestNotificationsPermission();
  }

  Future<NotificationSettings> requestNotificationPermission() async {
    // final result = await Permission.notification.request();
    await FirebaseMessaging.instance.setAutoInitEnabled(true);
    _requestLocalNotificationPermission();
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings result = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    return result;
  }

  Future<bool> checkNotificationPermissionService() async {
    final status = await Permission.notification.status;
    return status == PermissionStatus.granted ? true : false;
  }
}
