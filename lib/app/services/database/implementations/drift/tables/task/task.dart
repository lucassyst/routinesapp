import 'package:drift/drift.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/goal/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/icon_model/icon_model.dart';

class TaskTable extends Table {
  @override
  String get tableName => 'TASK';

  TextColumn get uuid => text().named('UUID').unique()();

  IntColumn get id => integer().named('ID')();

  IntColumn get time => integer().named('TIME')();

  TextColumn get creationDate => text().named('CREATION_DATE')();

  TextColumn get beginTaskDate => text().named('BEGIN_DATE')();

  TextColumn get endTaskDate => text().named('END_DATE')();

  TextColumn get description => text().named('DESCRIPTION')();

  BoolColumn get isDone => boolean().named('DONE')();

  TextColumn get name => text().named('NAME')();

  IntColumn get sync =>
      integer().named('SYNCHRONIZED').withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().named('IS_ACTIVE')();

  TextColumn get goalUuid =>
      text().named('GOAL_UUID').references(GoalTable, #uuid).nullable()();

  TextColumn get iconUuid => text().named('ICON_UUID').references(IconTable, #uuid).nullable()();

}