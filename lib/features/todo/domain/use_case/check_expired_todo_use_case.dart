import 'package:dartz/dartz.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/app/use_case/use_case.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';
import 'package:todo/features/todo/domain/use_case/params/params.dart';

class CheckExpiredTodoUseCase implements IUseCase<bool, TodoParam> {
  /// Returns false if the expiration date hasn't come yet
  const CheckExpiredTodoUseCase();

  @override
  Either<Failure, bool> call(TodoParam params) {
    final TodoEntity todo = params.todo;

    return Right(todo.endDate.isBefore(DateTime.now()));
  }
}
