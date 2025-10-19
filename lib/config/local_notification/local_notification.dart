import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotification {
  static Future<void> requestPermissionLocalNotification() async {
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
  }

  static Future<void> initializeLocalNotification() async {
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    const androidInitializationSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    //TODO: Add iOS initialization settings
    const initializationSettings = InitializationSettings(android: androidInitializationSettings);
    //TODO: Add iOS initialization settings
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      //TODO: metodo para manejar las notificaciones
    );
  }

  static Future<void> showNotification({required int id, String? title, String? body, String? payload}) async {
    const androidDetails = AndroidNotificationDetails(
      'local_notification_channel_id',
      'local_notification_channel_name',
      playSound: true,
      importance: Importance.max,
      priority: Priority.high,
    );
    const notificationDetails = NotificationDetails(
      android: androidDetails,
      //TODO: Add iOS notification details
    );
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }
}
