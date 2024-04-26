import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';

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
    );
  }
}
