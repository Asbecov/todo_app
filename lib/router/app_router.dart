import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo/features/todo/presentation/todo_routes.dart';

class AppRouter {
  const AppRouter();

  static final rootNavigatorKey = GlobalKey<NavigatorState>();

  static String get initialLocation => '/main';

  static GoRouter createRouter() {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: initialLocation,
      routes: [TodoRoutes.mainRoute],
    );
  }
}
