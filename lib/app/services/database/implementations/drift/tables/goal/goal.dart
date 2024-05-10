import 'package:drift/drift.dart';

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

}