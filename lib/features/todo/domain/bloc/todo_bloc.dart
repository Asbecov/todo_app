import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';

import 'package:todo/features/todo/domain/use_case/change_todo_status_use_case.dart';
import 'package:todo/features/todo/domain/use_case/check_expired_todo_use_case.dart';
import 'package:todo/features/todo/domain/use_case/delete_todo_use_case.dart';
import 'package:todo/features/todo/domain/use_case/fetch_todos_use_case.dart';
import 'package:todo/features/todo/domain/use_case/save_todo_use_case.dart';
import 'package:todo/features/todo/domain/use_case/sort_todo_list_use_case.dart';

import 'package:todo/app/use_case/use_case.dart';
import 'package:todo/features/todo/domain/use_case/params/params.dart';

import 'package:todo/features/todo/domain/bloc/todo_state.dart';
part 'todo_event.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final ChangeTodoStatusUseCase changeTodoStatus;
  final FetchTodosUseCase fetchTodoList;
  final SaveTodoUseCase saveTodo;
  final DeleteTodoUseCase deleteTodo;
  final CheckExpiredTodoUseCase checkExpiredTodo;
  final SortTodoListUseCase sortTodo;

  TodoBloc(
    this.changeTodoStatus,
    this.fetchTodoList,
    this.saveTodo,
    this.deleteTodo,
    this.checkExpiredTodo,
    this.sortTodo,
  ) : super(TodoState(todoList: {})) {
    on<FetchTodoEvent>(_onFetchTodoEvent);
    on<AddTodoEvent>(_onAddTodoEvent);
    on<RemoveTodoEvent>(_onRemoveTodoEvent);
    on<ChangeStatusTodoEvent>(_onChangeStatusTodoEvent);
  }

  Future _onFetchTodoEvent(
    FetchTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
    final response = await fetchTodoList.call(NoParams());

    response.fold((failure) => emit(state.copyWith(failure: failure)), (todos) {
      final sorted = sortTodo.call(TodoListParam(todos)).getOrElse(() => {});

      final Map<TodoStatus, List<(TodoEntity, bool)>> withExpired = {};

      for (final entry in sorted.entries) {
        withExpired[entry.key] = entry.value
            .map(
              (todo) => (
                todo,
                checkExpiredTodo.call(TodoParam(todo)).getOrElse(() => false),
              ),
            )
            .toList();
      }

      emit(state.copyWith(todoList: withExpired, failure: null));
    });
  }

  Future _onAddTodoEvent(AddTodoEvent event, Emitter<TodoState> emit) async {
    final response = await saveTodo.call(
      SaveTodoParam(event.title, event.endDate),
    );

    response.fold((failure) => emit(state.copyWith(failure: failure)), (_) {
      add(FetchTodoEvent());
    });
  }

  Future _onRemoveTodoEvent(
    RemoveTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
    final response = await deleteTodo.call(TodoParam(event.todo));

    response.fold((failure) => emit(state.copyWith(failure: failure)), (_) {
      add(FetchTodoEvent());
    });
  }

  Future _onChangeStatusTodoEvent(
    ChangeStatusTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
    final ChangeTodoStatusParam param = ChangeTodoStatusParam(
      event.todo,
      event.status,
    );
    final response = await changeTodoStatus.call(param);

    response.fold((failure) => emit(state.copyWith(failure: failure)), (_) {
      add(FetchTodoEvent());
    });
  }
}
