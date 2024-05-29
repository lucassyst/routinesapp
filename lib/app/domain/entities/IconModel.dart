import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/utils/uuid.dart';

class IconModel {
  int id;
  int codePoint;
  String fontFamily;
  String uuid;

  IconModel({required this.id, required this.codePoint, required this.fontFamily, required this.uuid});

  IconModel.zero()
      : id = 0,
        codePoint = Icons.ac_unit.codePoint,
        fontFamily = Icons.ac_unit.fontFamily!,
        uuid = UuidUtils.generate()
  ;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'codePoint': codePoint,
      'fontFamily': fontFamily,
      'uuid': uuid,
    };
  }

  factory IconModel.fromMap(Map<String, dynamic> map) {
    return IconModel(
      id: map['id'],
      codePoint: map['codePoint'],
      fontFamily: map['fontFamily'],
      uuid: map['uuid'],
    );
  }

  IconData toIconData() {
    return IconData(codePoint, fontFamily: fontFamily);
  }

  String toGraph() => '{id: $id, codePoint: $codePoint, fontFamily: "$fontFamily", uuid: "$uuid"}';
}