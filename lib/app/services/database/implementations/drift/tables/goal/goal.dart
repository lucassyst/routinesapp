import 'package:drift/drift.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/icon_model/icon_model.dart';

class GoalTable extends Table {
  @override
  String get tableName => 'GOAL';

  TextColumn get uuid => text().named('UUID').unique()();

  IntColumn get id => integer().named('ID')();

  TextColumn get name => text().named('NAME')();

  TextColumn get description => text().named('DESCRIPTION')();

  TextColumn get deadline => text().named('DEADLINE')();

  IntColumn get sync =>
      integer().named('SYNCHRONIZED').withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().named('IS_ACTIVE')();

  TextColumn get iconUuid => text().named('ICON_UUID').references(IconTable, #uuid).nullable()();

}