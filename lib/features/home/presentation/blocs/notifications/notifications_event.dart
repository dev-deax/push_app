part of 'notifications_bloc.dart';

sealed class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object> get props => [];
}

class NotificationStatusChanged extends NotificationsEvent {
  final AuthorizationStatus status;

  const NotificationStatusChanged({required this.status});

  @override
  List<Object> get props => [status];
}

class PushMessageReceived extends NotificationsEvent {
  final PushMessage pushMessage;

  const PushMessageReceived({required this.pushMessage});
}
