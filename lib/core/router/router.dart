import 'package:go_router/go_router.dart';
import '../../features/story/presentation/story_screen.dart';
import '../../features/story/presentation/story_map_screen.dart';
import '../../features/progress/presentation/dashboard_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const StoryMapScreen(),
    ),
    GoRoute(
      path: '/story',
      builder: (context, state) => const StoryScreen(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
  ],
);
