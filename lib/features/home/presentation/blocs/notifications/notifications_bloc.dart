import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:push_app/features/home/domain/entities/push_message.dart';
import 'package:push_app/firebase_options.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';

Future<void> fcmBackgroundMessageHandler(RemoteMessage message) async {
  log('FCM Background Message: ${message.data}');
}

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  int _messageId = 0;

  final Future<void> Function() requestLocalNotificationPermission;

  final void Function({required int id, String? title, String? body, String? payload})? showLocalNotification;

  NotificationsBloc({required this.requestLocalNotificationPermission, this.showLocalNotification}) : super(const NotificationsState()) {
    on<NotificationStatusChanged>(_onNotificationStatusChanged);
    on<PushMessageReceived>(_onPushMessageReceived);
    _initializeStatusCheck();
    _onForegroundMessage();
  }

  static Future<void> initializeFirebase() async {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }

  Future<void> requestPermission() async {
    final NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    await requestLocalNotificationPermission();
    add(NotificationStatusChanged(status: settings.authorizationStatus));
  }

  Future<void> _getFCMToken() async {
    final settings = await _firebaseMessaging.getNotificationSettings();
    if (settings.authorizationStatus != AuthorizationStatus.authorized) return;
    try {
      final token = await _firebaseMessaging.getToken();
      log('FCM Token: $token');
    } catch (e) {
      log('Error getting FCM Token: $e');
    }
  }

  Future<void> _initializeStatusCheck() async {
    final settings = await _firebaseMessaging.getNotificationSettings();
    add(NotificationStatusChanged(status: settings.authorizationStatus));
  }

  void _onNotificationStatusChanged(NotificationStatusChanged event, Emitter<NotificationsState> emit) {
    emit(state.copyWith(authorizationStatus: event.status));
    _getFCMToken();
  }

  void _onPushMessageReceived(PushMessageReceived event, Emitter<NotificationsState> emit) {
    emit(state.copyWith(notifications: [...state.notifications, event.pushMessage]));
  }

  Future<void> handleRemoteMessage(RemoteMessage message) async {
    if (message.notification == null) return;
    log('Notification: ${message.notification}');
    final pushMessage = PushMessage(
      messageId: message.messageId?.replaceAll(':', '').replaceAll('%', ''),
      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      sentAt: DateTime.now(),
      data: message.data,
      image: message.notification?.android?.imageUrl ?? message.notification?.apple?.imageUrl,
    );
    log('Message ID: $_messageId');
    if (showLocalNotification != null) {
      showLocalNotification!(
        id: ++_messageId,
        title: pushMessage.title,
        body: pushMessage.body,
        payload: pushMessage.messageId,
      );
    }
    add(PushMessageReceived(pushMessage: pushMessage));
  }

  Future<void> _onForegroundMessage() async {
    FirebaseMessaging.onMessage.listen(handleRemoteMessage);
  }

  PushMessage? getPushMessageById(String id) {
    final exist = state.notifications.any((element) => element.messageId == id);
    if (!exist) return null;
    return state.notifications.firstWhere((element) => element.messageId == id);
  }
}
