import 'package:drift/drift.dart';
import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/icon_model.dart';
import 'package:routines_app/app/services/database/implementations/drift/tables/icon_model/icon_model.dart';

import '../../database.dart';

part 'icon_model.g.dart';

@DriftAccessor(tables: [
  IconTable,
])
class IconDAO extends DatabaseAccessor<DatabaseProvider>
    with _$IconDAOMixin
    implements DatabaseDAO<IconModel> {
  IconDAO(DatabaseProvider databaseProvider) : super(databaseProvider);

  @override
  Future<List<IconModel>> findAll() async {
    final result = await select(iconTable).get();
    return result.map((data) => IconDBMapper.fromData(data)).toList();
  }

  Future<IconModel?> findById(int id) async {
    final data = await (select(iconTable)..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return data != null ? IconDBMapper.fromData(data) : null;
  }

  Future<IconModel?> findByCodePoint(int codePoint) async {
    final result = await (select(iconTable)
          ..where((tbl) => tbl.codePoint.equals(codePoint)))
        .getSingleOrNull();
    return result != null ? IconDBMapper.fromData(result) : null;
  }

  @override
  Future<IconModel> save(IconModel entity) async {
    await into(iconTable).insert(
      IconDBMapper.toData(entity),
      mode: InsertMode.insertOrReplace,
    );
    return entity;
  }
}
