import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:todo/app/todo_app.dart';
import 'package:todo/di/di.dart';
import 'package:todo/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await AppDI.init();

  runApp(App(router: AppRouter.createRouter()));
}
