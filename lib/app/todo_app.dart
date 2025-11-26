import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo/di/di.dart';

import 'package:todo/features/todo/domain/bloc/todo_bloc.dart';

class App extends StatelessWidget {
  const App({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) => BlocProvider<TodoBloc>(
    create: (context) => sl<TodoBloc>(),
    child: MaterialApp.router(routerConfig: router),
  );
}
