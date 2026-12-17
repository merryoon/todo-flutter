
import 'package:go_router/go_router.dart';

import '../screens/home_screen.dart';
import '../screens/add_todo_screen.dart';
import '../screens/todo_details_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddTodoScreen(),
    ),
    GoRoute(
      path: '/todo/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return TodoDetailsScreen(todoId: id);
      },
    ),
  ],
);
