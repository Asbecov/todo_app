import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:todo/app/data/data_source/local_data_soruce_impl.dart';
import 'package:todo/app/data/data_source/local_data_source.dart';
import 'package:todo/features/todo/data/repositories/todo_repostory_impl.dart';
import 'package:todo/features/todo/domain/bloc/todo_bloc.dart';
import 'package:todo/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo/features/todo/domain/use_case/change_todo_status_use_case.dart';
import 'package:todo/features/todo/domain/use_case/check_expired_todo_use_case.dart';
import 'package:todo/features/todo/domain/use_case/delete_todo_use_case.dart';
import 'package:todo/features/todo/domain/use_case/fetch_todos_use_case.dart';
import 'package:todo/features/todo/domain/use_case/save_todo_use_case.dart';
import 'package:todo/features/todo/domain/use_case/sort_todo_list_use_case.dart';

final sl = GetIt.instance;

class AppDI {
  static Future<void> init() async {
    final Box<String> todoBox = await Hive.openBox<String>('todo_box');

    sl.registerLazySingleton<Box<String>>(() => todoBox);

    sl.registerLazySingleton<IAppLocalDataSource>(
      () => AppLocalDataSourceImpl(hiveBox: sl()),
    );

    sl.registerLazySingleton<ITodoRepository>(
      () => TodoRepostoryImpl(todoLocalDataSource: sl()),
    );

    sl.registerLazySingleton(() => FetchTodosUseCase(todoRepository: sl()));
    sl.registerLazySingleton(() => SaveTodoUseCase(todoRepository: sl()));
    sl.registerLazySingleton(() => DeleteTodoUseCase(todoRepository: sl()));
    sl.registerLazySingleton(
      () => ChangeTodoStatusUseCase(todoRepository: sl()),
    );
    sl.registerLazySingleton(() => CheckExpiredTodoUseCase());
    sl.registerLazySingleton(() => SortTodoListUseCase());

    sl.registerFactory(
      () => TodoBloc(
        sl<ChangeTodoStatusUseCase>(),
        sl<FetchTodosUseCase>(),
        sl<SaveTodoUseCase>(),
        sl<DeleteTodoUseCase>(),
        sl<CheckExpiredTodoUseCase>(),
        sl<SortTodoListUseCase>(),
      ),
    );
  }
}
