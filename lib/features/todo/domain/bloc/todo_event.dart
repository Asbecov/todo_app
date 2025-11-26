part of 'todo_bloc.dart';

sealed class TodoEvent {
  const TodoEvent();
}

class FetchTodoEvent extends TodoEvent {
  const FetchTodoEvent();
}

class AddTodoEvent extends TodoEvent {
  final String title;
  final DateTime endDate;

  const AddTodoEvent({required this.title, required this.endDate});
}

class RemoveTodoEvent extends TodoEvent {
  final TodoEntity todo;

  const RemoveTodoEvent({required this.todo});
}

class ChangeStatusTodoEvent extends TodoEvent {
  final TodoEntity todo;
  final TodoStatus status;

  const ChangeStatusTodoEvent({required this.todo, required this.status});
}
