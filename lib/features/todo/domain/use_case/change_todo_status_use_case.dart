import 'package:dartz/dartz.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/app/use_case/use_case.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';
import 'package:todo/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo/features/todo/domain/use_case/params/params.dart';

class ChangeTodoStatusUseCase implements IUseCase<void, ChangeTodoStatusParam> {
  final ITodoRepository todoRepository;

  const ChangeTodoStatusUseCase({required this.todoRepository});

  @override
  Future<Either<Failure, TodoEntity>> call(ChangeTodoStatusParam params) =>
      todoRepository.updateTodo(params.todo, status: params.status);
}
