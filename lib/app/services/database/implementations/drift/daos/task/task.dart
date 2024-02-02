import 'package:drift/drift.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/task/task.dart';

import '../../database.dart';

part 'task.g.dart';

@DriftAccessor(tables: [
  TaskTable,
])
class TaskDAO extends DatabaseAccessor<DatabaseProvider>
    with _$TaskDAOMixin
    implements DatabaseDAO<Task> {
  TaskDAO(DatabaseProvider databaseProvider) : super(databaseProvider);

  @override
  Future<List<Task>> findAll() async {
    final query = select(taskTable).join([
      leftOuterJoin(
          goalTable, goalTable.id.equalsExp(taskTable.goal)),
    ]);
    query.orderBy(
        [OrderingTerm(expression: taskTable.id, mode: OrderingMode.desc)]);

    final result = await query.get();

    return result
        .map((e) => TaskDBMapper.fromJoinMap(e.rawData.data))
        .toList();
  }

  @override
  Future<Task?> findByUuid(String uuid) async {
    final result = await (select(taskTable)
          ..where((tbl) => tbl.uuid.equals(uuid)))
        .join([
      leftOuterJoin(
          goalTable, goalTable.id.equalsExp(taskTable.goal)),
    ]).getSingleOrNull();
    return result != null
        ? TaskDBMapper.fromJoinMap(result.rawData.data)
        : null;
  }

  @override
  Future<List<Task>> findAllDeSync() async {
    final result = await (select(taskTable)
      ..where((tbl) => tbl.sync.equals(0)))
        .join([
      leftOuterJoin(
          goalTable, goalTable.id.equalsExp(taskTable.goal)),
    ]).get();
    return result.map((e) => TaskDBMapper.fromJoinMap(e.rawData.data)).toList();
  }

  @override
  Future<Task> save(Task entity) async {
    final result = await into(taskTable).insert(
      TaskDBMapper.toData(entity),
      mode: InsertMode.insertOrReplace,
    );
    return entity;
  }

  @override
  Future<void> deleteAll() async {
    await delete(taskTable).go();
  }

  @override
  Future<void> markAsSynced(Task entity) async {
    await (update(taskTable)
      ..where((tbl) => tbl.uuid.equals(entity.uuid)))
        .write(TaskDBMapper.toData(entity));
  }
}
