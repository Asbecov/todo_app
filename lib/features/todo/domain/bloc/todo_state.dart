// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';

part 'todo_state.freezed.dart';

@freezed
abstract class TodoState with _$TodoState {
  factory TodoState({
    required Map<TodoStatus, List<(TodoEntity, bool)>> todoList,
    Failure? failure,
  }) = _TodoState;
}
