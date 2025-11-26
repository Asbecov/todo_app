import 'package:todo/features/todo/domain/enitities/todo_entity.dart';

class ChangeTodoStatusParam {
  final TodoEntity todo;
  final TodoStatus status;

  const ChangeTodoStatusParam(this.todo, this.status);
}
