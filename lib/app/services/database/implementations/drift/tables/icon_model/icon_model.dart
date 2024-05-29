import 'package:drift/drift.dart';

class IconTable extends Table {
  @override
  String get tableName => 'ICON';

  TextColumn get uuid => text().named('UUID').unique()();

  IntColumn get id => integer().named('ID')();

  IntColumn get codePoint => integer().named('CODE_POINT')();

  TextColumn get fontFamily => text().named('FONT_FAMILY')();

}