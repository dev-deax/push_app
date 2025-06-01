import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:push_app/features/home/presentation/blocs/notifications/notifications_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: context.select((NotificationsBloc bloc) => Text(bloc.state.authorizationStatus.toString())),
          actions: [
            IconButton(
              onPressed: () => context.read<NotificationsBloc>().requestPermission(),
              icon: const Icon(Icons.settings),
            ),
          ],
        ),
        body: const _HomeView(),
      );
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final notifications = context.watch<NotificationsBloc>().state.notifications;
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(notifications[index].title),
        subtitle: Text(notifications[index].body),
        leading: notifications[index].image != null ? Image.network(notifications[index].image!) : null,
        trailing: Text(notifications[index].sentAt.toString()),
        onTap: () => context.push('/notification/${notifications[index].messageId}'),
      ),
    );
  }
}
