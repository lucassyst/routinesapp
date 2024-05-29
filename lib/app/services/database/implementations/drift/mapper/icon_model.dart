import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';

class IconDBMapper {
  static IconModel fromJoinMap(Map<String, dynamic> map) {
    return IconModel(
      id: map['ICON.ID'],
      codePoint: map['ICON.CODE_POINT'],
      fontFamily: map['ICON.FONT_FAMILY'],
      uuid: map['ICON.UUID'],
    );
  }

  static IconTableData toData(IconModel entity) {
    return IconTableData(
      id: entity.id,
      codePoint: entity.codePoint,
      fontFamily: entity.fontFamily,
      uuid: entity.uuid,
    );
  }

  static IconModel fromMap(Map<String, dynamic> data) {
    return IconModel(
      id: data['ICON.ID'],
      codePoint: data['ICON.CODE_POINT'],
      fontFamily: data['ICON.FONT_FAMILY'],
      uuid: data['ICON.UUID'],
    );
  }

  static IconModel fromData(IconTableData data) {
    return IconModel(
      id: data.id,
      codePoint: data.codePoint,
      fontFamily: data.fontFamily,
      uuid: data.uuid,
    );
  }
}