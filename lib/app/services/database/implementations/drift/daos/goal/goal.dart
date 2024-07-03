import 'package:drift/drift.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/goal/goal.dart';

import '../../database.dart';

part 'goal.g.dart';

@DriftAccessor(tables: [
  GoalTable,
])
class GoalDAO extends DatabaseAccessor<DatabaseProvider>
    with _$GoalDAOMixin
    implements DatabaseDAO<Goal> {
  GoalDAO(DatabaseProvider databaseProvider) : super(databaseProvider);

  @override
  Future<List<Goal>> findAll() async {
    final query = await select(goalTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(goalTable.iconUuid)),
    ])
      ..where(goalTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) => GoalDBMapper.fromJoinMap(e.rawData.data)).toList();
  }

  Future<Goal?> findById(int id) async {
    final data = await (select(goalTable)..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return data != null ? GoalDBMapper.fromData(data) : null;
  }

  Future<Goal?> findByUuid(String uuid) async {
    final query = await select(goalTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(goalTable.iconUuid)),
    ])
      ..where(goalTable.uuid.equals(uuid));
    final result = await query.getSingleOrNull();
    return result != null ? GoalDBMapper.fromJoinMap(result.rawData.data) : null;
  }

  Future<List<Goal>> findAllDeSync() async {
    final query = await select(goalTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(goalTable.iconUuid)),
    ])
      ..where(goalTable.sync.equals(0));
    final result = await query.get();
    return result.map((e) => GoalDBMapper.fromJoinMap(e.rawData.data)).toList();
  }

  @override
  Future<Goal> save(Goal entity) async {
    await into(goalTable).insert(
      GoalDBMapper.toData(entity),
      mode: InsertMode.insertOrReplace,
    );
    return entity;
  }

  Future<void> deleteAll() async {
    await delete(goalTable).go();
  }

  Future<void> updateGoal(Goal entity) async {
    await (update(goalTable)..where((tbl) => tbl.uuid.equals(entity.uuid)))
        .write(GoalDBMapper.toData(entity));
  }

  Future<List<Goal>> activeGoals() async {
    final query = await select(goalTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(goalTable.iconUuid)),
    ])
      ..where(goalTable.isActive.equals(true));
    final result = await query.get();
    return result.map((e) => GoalDBMapper.fromJoinMap(e.rawData.data)).toList();
  }
}
