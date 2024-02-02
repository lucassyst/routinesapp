abstract class IDatabaseProvider {
  T getDAO<T extends DatabaseDAO>();

  T getTable<T extends DatabaseTable>();

  Future<void> clearDatabase();

  getTransaction(Function() action);

  Future<String> getDatabasePath();
}

abstract class DatabaseTable {}

abstract class DatabaseDAO<T> {
  Future<T> save(T entity);

  Future<List<T>> findAll();
}

abstract class DatabaseFilter {
  String get where;

  List<dynamic> get args;
}
