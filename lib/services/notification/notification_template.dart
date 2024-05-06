import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationTemplate {
  Future initialize(
      FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    AndroidInitializationSettings androidInitialize =
        const AndroidInitializationSettings('mipmap/launcher_icon');

    InitializationSettings initializationsSettings = InitializationSettings(
      android: androidInitialize,
      iOS: const DarwinInitializationSettings(),
    );
    await flutterLocalNotificationsPlugin.initialize(initializationsSettings);
  }

  Future showSimpleNotification(
      {required int id,
      required String? title,
      required body,
      var payload,
      required FlutterLocalNotificationsPlugin flutterNotification}) async {
    AndroidNotificationDetails androidNotificationDetails =
        const AndroidNotificationDetails(
      'hello', 'inside_golf_channel',
      playSound: true,
      // sound: RawResourceAndroidNotificationSound('notification'),
      importance: Importance.max,
      priority: Priority.high,
    );

    DarwinNotificationDetails iOSNotificationDetails =
        const DarwinNotificationDetails(
            presentAlert: true, presentBadge: true, presentSound: true);

    NotificationDetails notification = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iOSNotificationDetails,
    );

    await flutterNotification.show(id, title, body, notification);
  }

  Future<Uint8List> getImageBytes(String imageUrl) async {
    final dio = Dio();
    final response = await dio.get(imageUrl,
        options: Options(responseType: ResponseType.bytes));
    return response.data;
  }

  void showImageNotification(
      {required int id,
      required String? title,
      required body,
      String? url,
      var payload,
      required FlutterLocalNotificationsPlugin fln}) {
    getImageBytes(url!).then((bodyBytes) async {
      AndroidBitmap<Object> androidBitmap =
          ByteArrayAndroidBitmap.fromBase64String(base64.encode(bodyBytes));
      AndroidNotificationDetails androidNotificationDetails =
          AndroidNotificationDetails(
        'hello', 'inside_golf_channel',
        playSound: true,
        // sound: RawResourceAndroidNotificationSound('notification'),
        importance: Importance.max,
        largeIcon: androidBitmap,
        priority: Priority.high,
      );

      DarwinNotificationDetails iOSNotificationDetails =
          const DarwinNotificationDetails(
              presentAlert: true, presentBadge: true, presentSound: true);

      NotificationDetails notif = NotificationDetails(
        android: androidNotificationDetails,
        iOS: iOSNotificationDetails,
      );

      await fln.show(id, title, body, notif);
    });
  }
}
