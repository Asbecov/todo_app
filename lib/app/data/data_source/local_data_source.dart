import 'dart:async';

abstract interface class IAppLocalDataSource {
  const IAppLocalDataSource();

  FutureOr<Map<int, String>> fetchAll();

  FutureOr<String?> fetchOne(int id);

  FutureOr<int> save(String object);

  FutureOr<void> update(int id, String object);

  FutureOr<void> delete(int id);

  FutureOr<void> deleteFromDisk();
}
