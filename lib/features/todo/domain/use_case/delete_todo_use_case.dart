import 'package:dartz/dartz.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/app/use_case/use_case.dart';
import 'package:todo/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo/features/todo/domain/use_case/params/todo_param.dart';

class DeleteTodoUseCase implements IUseCase<void, TodoParam> {
  final ITodoRepository todoRepository;

  const DeleteTodoUseCase({required this.todoRepository});

  @override
  Future<Either<Failure, void>> call(TodoParam params) =>
      todoRepository.deleteTodo(params.todo);
}
