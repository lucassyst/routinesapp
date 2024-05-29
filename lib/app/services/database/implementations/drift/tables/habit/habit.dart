import 'package:drift/drift.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/icon_model/icon_model.dart';

class HabitTable extends Table {
  @override
  String get tableName => 'HABIT';

  TextColumn get uuid => text().named('UUID').unique()();

  IntColumn get id => integer().named('ID')();

  TextColumn get name => text().named('NAME')();

  TextColumn get description => text().named('DESCRIPTION')();

  TextColumn get hour => text().named('HOUR')();

  IntColumn get frequency => intEnum<FrequencyEnum>().named('FREQUENCY')();

  TextColumn get beginDate => text().named('BEGIN_DATE')();

  TextColumn get cue => text().named('CUE')();

  TextColumn get action => text().named('ACTION')();

  TextColumn get reward => text().named('REWARD')();

  IntColumn get sequence => integer().named('SEQUENCE')();

  IntColumn get sync =>
      integer().named('SYNCHRONIZED').withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().named('IS_ACTIVE')();

  BoolColumn get isDone => boolean().named('IS_DONE')();

  TextColumn get iconUuid => text().named('ICON_UUID').references(IconTable, #uuid).nullable()();

}