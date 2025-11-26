import 'dart:async';

import 'package:hive/hive.dart';

import 'package:todo/app/data/data_source/local_data_source.dart';

class AppLocalDataSourceImpl implements IAppLocalDataSource {
  final Box<String> hiveBox;

  const AppLocalDataSourceImpl({required this.hiveBox});

  @override
  Future delete(int id) => hiveBox.delete(id);

  @override
  Map<int, String> fetchAll() =>
      Map.fromIterables(hiveBox.keys.cast<int>(), hiveBox.values);

  @override
  String? fetchOne(int id) => hiveBox.get(id);

  @override
  Future<int> save(String object) => hiveBox.add(object);

  @override
  Future<void> update(int id, String object) => hiveBox.put(id, object);

  @override
  FutureOr<void> deleteFromDisk() => hiveBox.deleteFromDisk();
}
