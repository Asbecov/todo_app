import 'package:dartz/dartz.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';

abstract interface class ITodoRepository {
  const ITodoRepository();

  Future<Either<Failure, TodoEntity>> fetchTodo(int id);

  Future<Either<Failure, List<TodoEntity>>> fetchTodoList();

  Future<Either<Failure, TodoEntity>> saveTodo(
    String title,
    DateTime endDate,
    TodoStatus status,
  );

  Future<Either<Failure, TodoEntity>> updateTodo(
    TodoEntity todo, {
    String? title,
    DateTime? endDate,
    TodoStatus? status,
  });

  Future<Either<Failure, void>> deleteTodo(TodoEntity todo);
}
