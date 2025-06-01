import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:push_app/features/home/domain/enitities/push_message.dart';
import 'package:push_app/features/home/presentation/blocs/notifications/notifications_bloc.dart';

class NotificationDetailsScreen extends StatelessWidget {
  final String pushMessageId;

  const NotificationDetailsScreen({required this.pushMessageId, super.key});

  @override
  Widget build(BuildContext context) {
    final PushMessage? pushMessage = context.watch<NotificationsBloc>().getPushMessageById(pushMessageId);
    return Scaffold(
      appBar: AppBar(title: const Text('Notification Details')),
      body: pushMessage != null ? _NotificationDetailsView(pushMessage: pushMessage) : const Center(child: Text('Notification not found')),
    );
  }
}

class _NotificationDetailsView extends StatelessWidget {
  final PushMessage pushMessage;
  const _NotificationDetailsView({required this.pushMessage});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text(pushMessage.title),
          Text(pushMessage.body),
          Text(pushMessage.sentAt.toString()),
        ],
      );
}
