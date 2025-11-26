import 'package:dartz/dartz.dart';

import 'package:todo/app/error/failures.dart';
import 'package:todo/app/use_case/use_case.dart';

import 'package:todo/features/todo/domain/enitities/todo_entity.dart';
import 'package:todo/features/todo/domain/repositories/todo_repository.dart';

class FetchTodosUseCase implements IUseCase<List<TodoEntity>, NoParams> {
  final ITodoRepository todoRepository;

  const FetchTodosUseCase({required this.todoRepository});

  @override
  Future<Either<Failure, List<TodoEntity>>> call(NoParams params) =>
      todoRepository.fetchTodoList();
}
