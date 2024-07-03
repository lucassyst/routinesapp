import 'package:drift/drift.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/goal/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/task/task.dart';

import '../../database.dart';

part 'task.g.dart';

@DriftAccessor(tables: [
  TaskTable,
  GoalTable,
])
class TaskDAO extends DatabaseAccessor<DatabaseProvider>
    with _$TaskDAOMixin
    implements DatabaseDAO<Task> {
  TaskDAO(DatabaseProvider databaseProvider) : super(databaseProvider);

  @override
  Future<List<Task>> findAll() async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
    ..where(taskTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) =>
        TaskDBMapper.fromJoinMap(e.rawData.data)
    ).toList();
  }

  Future<Task?> findByUuid(String uuid) async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
          ..where(taskTable.uuid.equals(uuid));
    final result = await query.getSingleOrNull();
    return result != null
        ? TaskDBMapper.fromJoinMap(result.rawData.data)
        : null;
  }

  Future<List<Task>> findAllDeSync() async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
      ..where(taskTable.sync.equals(0));
    final result = await query.get();
    return result.map((e) =>
        TaskDBMapper.fromJoinMap(e.rawData.data)
    ).toList();
  }

  Future<List<Task>> findAllDone() async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
      ..where(taskTable.isDone.equals(true) & taskTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) =>
        TaskDBMapper.fromJoinMap(e.rawData.data)
    ).toList();
  }

  Future<List<Task>> findAllNotDone() async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
      ..where(taskTable.isDone.equals(false) & taskTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) =>
        TaskDBMapper.fromJoinMap(e.rawData.data)
    ).toList();
  }

  Future<List<Task>> findAllByGoalUuid(String goalUuid) async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
      ..where(taskTable.goalUuid.equals(goalUuid) & taskTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) =>
        TaskDBMapper.fromJoinMap(e.rawData.data)
    ).toList();
  }

  @override
  Future<Task> save(Task entity) async {
    await into(taskTable).insert(
      TaskDBMapper.toData(entity),
      mode: InsertMode.insertOrReplace,
    );
    return entity;
  }

  Future<void> deleteAll() async {
    await delete(taskTable).go();
  }

  Future<void> updateTask(Task entity) async {
    await (update(taskTable)
      ..where((tbl) => tbl.uuid.equals(entity.uuid)))
        .write(TaskDBMapper.toData(entity));
  }

  Future<List<Task>> doneAndActiveTasks() async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
      ..where(taskTable.isDone.equals(true) & taskTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) =>
        TaskDBMapper.fromJoinMap(e.rawData.data)
    ).toList();
  }

  Future<List<Task>> activeTasks() async {
    final query = select(taskTable).join([
      leftOuterJoin(goalTable, goalTable.uuid.equalsExp(taskTable.goalUuid)),
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(taskTable.iconUuid)),
    ])
      ..where(taskTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) =>
        TaskDBMapper.fromJoinMap(e.rawData.data)
    ).toList();
  }
}
