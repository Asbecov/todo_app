import 'package:equatable/equatable.dart';

abstract class TodoEntity extends Equatable {
  final int id;
  final String title;
  final DateTime endDate;
  final TodoStatus status;

  const TodoEntity({
    required this.id,
    required this.title,
    required this.endDate,
    required this.status,
  });
}

enum TodoStatus { todo, inProgress, evaluating, done }
