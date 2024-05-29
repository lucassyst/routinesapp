import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/icon_model.dart';

class TaskDBMapper {
  static Task fromJoinMap(Map<String, dynamic> map) {
    return Task(
      uuid: map['TASK.UUID'],
      id: map['TASK.ID'],
      time: map['TASK.TIME'],
      creationDate: DateTime.parse(map['TASK.CREATION_DATE']),
      beginTaskDate: DateTime.parse(map['TASK.BEGIN_DATE']),
      endTaskDate: map['TASK.END_DATE'] != null && map['TASK.END_DATE'] != ''
          ? DateTime.parse(map['TASK.END_DATE'])
          : null,
      description: map['TASK.DESCRIPTION'],
      name: map['TASK.NAME'],
      isDone: map['TASK.DONE'] == 1,
      goal: map['GOAL.UUID'] != null ? GoalDBMapper.fromMap(map) : null,
      isSync: map['TASK.SYNC'] == 1,
      isActive: map['TASK.IS_ACTIVE'] == 1,
      icon: map['ICON.UUID'] != null ? IconDBMapper.fromMap(map) : null,
    );
  }

  static TaskTableData toData(Task entity) {
    return TaskTableData(
      uuid: entity.uuid,
      id: entity.id ?? 0,
      time: entity.time,
      creationDate: entity.creationDate.toIso8601String(),
      beginTaskDate: entity.beginTaskDate.toIso8601String(),
      endTaskDate: entity.endTaskDate?.toIso8601String() ?? '',
      description: entity.description ?? '',
      name: entity.name,
      isDone: entity.isDone,
      goalUuid: entity.goal?.uuid ?? '',
      sync: entity.isSync ? 1 : 0,
      isActive: entity.isActive,
      iconUuid: entity.icon?.uuid ?? '',
    );
  }

  static Task fromMap(Map<String, dynamic> data) {
    return Task(
      uuid: data['TASK.UUID'],
      id: data['TASK.ID'],
      time: data['TASK.TIME'],
      creationDate: DateTime.parse(data['TASK.CREATION_DATE']),
      beginTaskDate: DateTime.parse(data['TASK.BEGIN_DATE']),
      endTaskDate: data['TASK.END_DATE'] != null
          ? DateTime.parse(data['TASK.END_DATE'])
          : null,
      description: data['TASK.DESCRIPTION'],
      name: data['TASK.NAME'],
      isDone: data['TASK.DONE'] == 1,
      goal: data['TASK.GOAL'] != null ? GoalDBMapper.fromMap(data) : null,
      isSync: data['TASK.SYNC'] == 1,
      isActive: data['TASK.IS_ACTIVE'] == 1,
      icon: data['TASK.ICON'] != null ? IconDBMapper.fromMap(data) : null,
    );
  }

  static Task fromData(TaskTableData data) {
    return Task(
      uuid: data.uuid,
      id: data.id,
      time: data.time,
      creationDate: DateTime.parse(data.creationDate),
      beginTaskDate: DateTime.parse(data.beginTaskDate),
      endTaskDate:
          data.endTaskDate != '' ? DateTime.parse(data.endTaskDate) : null,
      description: data.description,
      name: data.name,
      isDone: data.isDone == 1,
      goal: data.goalUuid != null && data.goalUuid != ''
          ? GoalDBMapper.fromData(data as GoalTableData)
          : null,
      isSync: data.sync == 1,
      isActive: data.isActive == 1,
      icon: data.iconUuid != null && data.iconUuid != ''
          ? IconDBMapper.fromData(data as IconTableData)
          : null,
    );
  }
}
