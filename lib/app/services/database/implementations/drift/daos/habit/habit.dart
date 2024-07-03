import 'package:drift/drift.dart';
import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/habit.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/habit/habit.dart';

import '../../database.dart';

part 'habit.g.dart';

@DriftAccessor(tables: [
  HabitTable,
])
class HabitDAO extends DatabaseAccessor<DatabaseProvider>
    with _$HabitDAOMixin
    implements DatabaseDAO<Habit> {
  HabitDAO(DatabaseProvider databaseProvider) : super(databaseProvider);

  @override
  Future<List<Habit>> findAll() async {
    final query = await select(habitTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(habitTable.iconUuid)),
    ])
      ..where(habitTable.isActive.equals(true));
    final result = await query.get();
    return result
        .map((e) => HabitDBMapper.fromJoinMap(e.rawData.data))
        .toList();
  }

  Future<Habit?> findById(int id) async {
    final data = await (select(habitTable)
      ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return data != null
        ? HabitDBMapper.fromData(data)
        : null;
  }

  Future<Habit?> findByUuid(String uuid) async {
    final result = await (select(habitTable)
      ..where((tbl) => tbl.uuid.equals(uuid)))
        .getSingleOrNull();
    return result != null
        ? HabitDBMapper.fromData(result)
        : null;
  }

  Future<List<Habit>> findAllDeSync() async {
    final query = await select(habitTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(habitTable.iconUuid)),
    ])
      ..where(habitTable.sync.equals(0));
    final result = await query.get();
    return result
        .map((e) => HabitDBMapper.fromJoinMap(e.rawData.data))
        .toList();
  }

  @override
  Future<Habit> save(Habit entity) async {
    await into(habitTable).insert(
      HabitDBMapper.toData(entity),
      mode: InsertMode.insertOrReplace,
    );
    return entity;
  }

  Future<void> deleteAll() async {
    await delete(habitTable).go();
  }

  Future<void> updateHabit(Habit entity) async {
    await (update(habitTable)
      ..where((tbl) => tbl.uuid.equals(entity.uuid)))
        .write(HabitDBMapper.toData(entity));
  }

  Future<List<Habit>> activeHabits() async {
    final query = await select(habitTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(habitTable.iconUuid)),
    ])
      ..where(habitTable.isActive.equals(true));
    final result = await query.get();
    return result
        .map((e) => HabitDBMapper.fromJoinMap(e.rawData.data))
        .toList();
  }

  Future<List<Habit>> doneAndActiveHabits() async {
    final query = await select(habitTable).join([
      leftOuterJoin(iconTable, iconTable.uuid.equalsExp(habitTable.iconUuid)),
    ])
      ..where(habitTable.isActive.equals(true) & habitTable.isDone.equals(true));
    final result = await query.get();
    return result
        .map((e) => HabitDBMapper.fromJoinMap(e.rawData.data))
        .toList();
  }

}
