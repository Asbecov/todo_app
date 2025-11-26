import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:todo/app/data/data_source/local_data_source.dart';
import 'package:todo/app/error/failures.dart';
import 'package:todo/features/todo/data/models/todo.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';
import 'package:todo/features/todo/domain/repositories/todo_repository.dart';

class TodoRepostoryImpl implements ITodoRepository {
  final IAppLocalDataSource todoLocalDataSource;

  const TodoRepostoryImpl({required this.todoLocalDataSource});

  @override
  Future<Either<Failure, void>> deleteTodo(TodoEntity todo) async {
    try {
      await todoLocalDataSource.delete(todo.id);
      return Right(null);
    } catch (e) {
      return Left(CacheFailure("Couldn't delete Todo: \n$e"));
    }
  }

  @override
  Future<Either<Failure, TodoEntity>> fetchTodo(int id) async {
    try {
      final String? todoJsonString = await todoLocalDataSource.fetchOne(id);

      if (todoJsonString == null) return Left(NotFoundFailure(""));

      final Map<String, dynamic> todoJson = jsonDecode(todoJsonString);
      todoJson.addAll({"id": id});
      final Todo todo = Todo.fromJson(todoJson);
      return Right(todo);
    } catch (e) {
      return Left(CacheFailure("Couldn't fetch Todo: \n$e"));
    }
  }

  @override
  Future<Either<Failure, List<TodoEntity>>> fetchTodoList() async {
    try {
      final Map<int, String> todoJsonStringList = await todoLocalDataSource
          .fetchAll();

      final List<Todo> resultingTodoList = todoJsonStringList.entries.map((
        entry,
      ) {
        final Map<String, dynamic> todoJson = jsonDecode(entry.value);
        todoJson.addAll({"id": entry.key});

        return Todo.fromJson(todoJson);
      }).toList();

      return Right(resultingTodoList);
    } catch (e) {
      return Left(CacheFailure("Couldn't fetch Todo list: \n$e"));
    }
  }

  @override
  Future<Either<Failure, TodoEntity>> saveTodo(
    String title,
    DateTime endDate,
    TodoStatus status,
  ) async {
    final Todo todo = Todo(
      id: 0,
      title: title,
      endDate: endDate,
      status: status,
    );

    try {
      final int id = await todoLocalDataSource.save(jsonEncode(todo.toJson()));

      final Todo resultingTodo = Todo(
        id: id,
        title: title,
        endDate: endDate,
        status: status,
      );
      return Right(resultingTodo);
    } catch (e) {
      return Left(CacheFailure("Couldn't save Todo: \n$e"));
    }
  }

  @override
  Future<Either<Failure, TodoEntity>> updateTodo(
    TodoEntity todo, {
    String? title,
    DateTime? endDate,
    TodoStatus? status,
  }) async {
    final Todo newTodo = Todo(
      id: todo.id,
      title: title ?? todo.title,
      endDate: endDate ?? todo.endDate,
      status: status ?? todo.status,
    );

    try {
      await todoLocalDataSource.update(todo.id, jsonEncode(newTodo.toJson()));
      return Right(newTodo);
    } catch (e) {
      return Left(CacheFailure("Couldn't update Todo: \n$e"));
    }
  }
}
