import 'package:drift/drift.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/services/database/implementations/drift/connection.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/goal/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/habit/habit.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/icon_model/icon_model.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/task/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/goal/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/habit/habit.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/icon_model/icon_model.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/task/task.dart';

part 'database.g.dart';

@DriftDatabase(tables: [
  TaskTable,
  GoalTable,
  HabitTable,
  IconTable,
], daos: [
  TaskDAO,
  GoalDAO,
  HabitDAO,
  IconDAO,
], views: [])
class DatabaseProvider extends _$DatabaseProvider implements IDatabaseProvider {
  DatabaseInfo databaseInfo;

  DatabaseProvider({
    required this.databaseInfo,
  }) : super(ConnectionDatabase.open(databaseInfo));

  @override
  int get schemaVersion => 1;

  @override
  T getTable<T extends DatabaseTable>() {
    final tableType = T;
    final tableInstance = tableType.runtimeType;
    return tableInstance as T;
  }

  String getLowercaseWord(String word) {
    if (word.isEmpty) {
      return '';
    }

    return word[0].toLowerCase() + word.substring(1);
  }

  @override
  T getDAO<T extends DatabaseDAO>() {
    final daoName = T.toString().split('DAO')[0];
    final daoInstance = getLowercaseWord(daoName);
    switch (daoInstance) {
      case 'task':
        return TaskDAO(this) as T;
      case 'goal':
        return GoalDAO(this) as T;
      case 'habit':
        return HabitDAO(this) as T;
      case 'icon':
        return IconDAO(this) as T;
      default:
        throw Exception('${T.toString()} not implemented');
    }
  }

  @override
  MigrationStrategy get migration =>
      MigrationStrategy(onUpgrade: (migrator, from, to) async {
        // if (from == 1) {
        //   await migrator.createTable(shiftTable);
        //   await migrator.createTable(positionTable);
        // }
        // if (from == 2) {
        //   await migrator.deleteTable('REFUGO');
        //   await migrator.createTable(scrapTable);
        // }
      });

  @override
  Future<void> clearDatabase() async {
    // for (var table in allTables) {
    //   if (!(table is TechnicalListTable ||
    //       table is TechnicalListItemTable ||
    //       table is ShiftTable)) {
    //     await delete(table).go();
    //   }
    // }
  }

  @override
  Future<void> getTransaction(Function() action) async {
    // await transaction(() async {
    //   await action();
    // });
  }

  @override
  Future<String> getDatabasePath() async {
    return await ConnectionDatabase.getDatabasePath(databaseInfo);
  }
}
