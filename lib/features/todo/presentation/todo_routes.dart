import 'package:go_router/go_router.dart';
import 'package:todo/features/todo/presentation/views/todo_view.dart';

abstract final class TodoRoutes {
  static const String mainScreenName = 'main_screen';

  static const String _mainScreenPath = '/main';

  static GoRoute get mainRoute => GoRoute(
    path: _mainScreenPath,
    name: mainScreenName,
    builder: (context, state) => TodoView(),
  );
}
