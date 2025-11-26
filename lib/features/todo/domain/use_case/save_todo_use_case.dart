import 'package:dartz/dartz.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/app/use_case/use_case.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';
import 'package:todo/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo/features/todo/domain/use_case/params/save_todo_param.dart';

class SaveTodoUseCase implements IUseCase<TodoEntity, SaveTodoParam> {
  final ITodoRepository todoRepository;

  const SaveTodoUseCase({required this.todoRepository});

  @override
  Future<Either<Failure, TodoEntity>> call(SaveTodoParam params) =>
      todoRepository.saveTodo(params.title, params.endDate, TodoStatus.todo);
}
