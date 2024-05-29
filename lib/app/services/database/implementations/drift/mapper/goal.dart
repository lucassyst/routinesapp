import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/icon_model.dart';

class GoalDBMapper {
  static Goal fromJoinMap(Map<String, dynamic> map) {
    return Goal(
      uuid: map['GOAL.UUID'],
      id: map['GOAL.ID'],
      name: map['GOAL.NAME'],
      description: map['GOAL.DESCRIPTION'],
      deadline: map['GOAL.DEADLINE'] != null
          ? DateTime.parse(map['GOAL.DEADLINE'])
          : null,
      isSync: map['GOAL.SYNC'] == 1,
      isActive: map['GOAL.IS_ACTIVE'] == 1,
      icon: map['ICON.UUID'] != null ? IconDBMapper.fromMap(map) : null,
    );
  }

  static GoalTableData toData(Goal entity) {
    return GoalTableData(
      uuid: entity.uuid,
      id: entity.id ?? 0,
      name: entity.name,
      description: entity.description ?? '',
      deadline: entity.deadline?.toIso8601String() ?? '',
      sync: entity.isSync ? 1 : 0,
      isActive: entity.isActive,
      iconUuid: entity.icon?.uuid ?? '',
    );
  }

  static Goal fromMap(Map<String, dynamic> data) {
    return Goal(
      uuid: data['GOAL.UUID'],
      id: data['GOAL.ID'],
      name: data['GOAL.NAME'],
      description: data['GOAL.DESCRIPTION'],
      deadline: data['GOAL.DEADLINE'] != null
          ? DateTime.parse(data['GOAL.DEADLINE'])
          : null,
      isSync: data['GOAL.SYNC'] == 1,
      isActive: data['GOAL.IS_ACTIVE'] == 1,
      icon: data['GOAL.ICON'] != null ? IconDBMapper.fromMap(data) : null,
    );
  }

  static Goal fromData(GoalTableData data) {
    return Goal(
      uuid: data.uuid,
      id: data.id,
      name: data.name,
      description: data.description,
      deadline: data.deadline != '' ? DateTime.parse(data.deadline) : null,
      isSync: data.sync == 1,
      isActive: data.isActive,
      icon: data.iconUuid != null && data.iconUuid != ''
          ? IconDBMapper.fromData(data as IconTableData)
          : null,
    );
  }
}
