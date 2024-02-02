import 'package:drift/drift.dart';

class GoalTable extends Table {
  @override
  String get tableName => 'GOAL';

  TextColumn get uuid => text().named('UUID').unique()();

  IntColumn get id => integer().named('ID').unique()();

  TextColumn get name => text().named('NAME')();

  TextColumn get description => text().named('DESCRIPTION')();

  TextColumn get deadline => text().named('DEADLINE')();

  IntColumn get sync =>
      integer().named('SINCRONIZADO').withDefault(const Constant(0))();

}