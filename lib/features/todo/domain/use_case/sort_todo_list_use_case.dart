import 'package:dartz/dartz.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/app/use_case/use_case.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';
import 'package:todo/features/todo/domain/use_case/params/todo_list_param.dart';

class SortTodoListUseCase
    implements IUseCase<Map<TodoStatus, List<TodoEntity>>, TodoListParam> {
  @override
  Either<Failure, Map<TodoStatus, List<TodoEntity>>> call(
    TodoListParam params,
  ) {
    try {
      final List<TodoEntity> todoList = params.todoList;

      final Map<TodoStatus, List<TodoEntity>> grouped = {};

      for (final TodoEntity todo in todoList) {
        grouped.putIfAbsent(todo.status, () => []);
        grouped[todo.status]!.add(todo);
      }

      return Right(grouped);
    } catch (e) {
      return Left(UseCaseFailure("Couldn't group Todo list: \n$e"));
    }
  }
}
