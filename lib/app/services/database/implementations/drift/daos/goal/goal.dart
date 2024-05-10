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
    final result = await select(goalTable).get();
    return result
        .map((data) => GoalDBMapper.fromData(data))
        .toList();
  }

  Future<Goal?> findById(int id) async {
    final data = await (select(goalTable)
      ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return data != null
        ? GoalDBMapper.fromData(data)
        : null;
  }

  Future<Goal?> findByUuid(String uuid) async {
    final result = await (select(goalTable)
      ..where((tbl) => tbl.uuid.equals(uuid)))
        .getSingleOrNull();
    return result != null
        ? GoalDBMapper.fromData(result)
        : null;
  }

  Future<List<Goal>> findAllDeSync() async {
    final result = await (select(goalTable)
      ..where((tbl) => tbl.sync.equals(0)))
        .get();
    return result.map((e) => GoalDBMapper.fromData(e)).toList();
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

  Future<void> markAsSynced(Goal entity) async {
    await (update(goalTable)
      ..where((tbl) => tbl.uuid.equals(entity.uuid)))
        .write(GoalDBMapper.toData(entity));
  }

}
