import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:todo/features/todo/domain/enitities/todo_entity.dart';

import 'package:todo/features/todo/domain/bloc/todo_bloc.dart';
import 'package:todo/features/todo/domain/bloc/todo_state.dart';
import 'package:todo/features/todo/presentation/widgets/create_sheet.dart';

import 'package:todo/features/todo/presentation/widgets/todo_section.dart';

class TodoView extends StatefulWidget {
  const TodoView({super.key});

  @override
  State<TodoView> createState() => _TodoViewState();
}

class _TodoViewState extends State<TodoView> {
  @override
  void initState() {
    super.initState();

    context.read<TodoBloc>().add(FetchTodoEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo"),
        actions: [
          Container(
            height: 48,
            margin: .only(right: 12),
            child: AspectRatio(
              aspectRatio: 1.0,
              child: Button(
                color: Color(0xFF007D88),
                onTap: () => showCreateTodoSheet(context),
                child: Center(
                  child: Icon(Icons.add, size: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) => ListView(
          padding: .all(12),
          children: TodoStatus.values.map((status) {
            return TodoSection(
              title: todoStatusNameMapper(status),
              status: status,
              todos: state.todoList[status] ?? [],
            );
          }).toList(),
        ),
      ),
    );
  }
}

String todoStatusNameMapper(TodoStatus status) => switch (status) {
  TodoStatus.todo => "К выполнению",
  TodoStatus.inProgress => "В работе",
  TodoStatus.evaluating => "На проверке",
  TodoStatus.done => "Выполнено",
};
