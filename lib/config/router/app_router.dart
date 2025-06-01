import 'package:go_router/go_router.dart';
import 'package:push_app/features/home/presentation/screens/notification_details_screen.dart';
import 'package:push_app/features/home/presentation/screens/screens.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/notification/:messageId',
      builder: (context, state) => NotificationDetailsScreen(pushMessageId: state.pathParameters['messageId']!),
    ),
  ],
);
