import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/goal.dart';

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
      isDone: entity.isDone == 1,
      goal: entity.goal?.id ?? 0,
    );
  }

  static Task fromMap(Map<String, dynamic> data) {
    return Task(
      uuid: data['TASK.UUID'],
      id: data['TASK.ID'],
      time: data['TASK.TIME'],
      creationDate: DateTime.fromMillisecondsSinceEpoch(data['TASK.CREATION_DATE']),
      beginTaskDate: DateTime.fromMillisecondsSinceEpoch(data['TASK.BEGIN_DATE']),
      endTaskDate: data['TASK.END_DATE'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['TASK.END_DATE'])
          : null,
      description: data['TASK.DESCRIPTION'],
      name: data['TASK.NAME'],
      isDone: data['TASK.DONE'] == 1,
      goal: data['TASK.GOAL'] != null
          ? GoalDBMapper.fromMap(data)
          : null,
    );
  }

  static Task fromData(TaskTableData data) {
    return Task(
      uuid: data.uuid,
      id: data.id ?? 0,
      time: data.time,
      creationDate: DateTime.fromMillisecondsSinceEpoch(data.creationDate as int),
      beginTaskDate: DateTime.fromMillisecondsSinceEpoch(data.beginTaskDate as int),
      endTaskDate: data.endTaskDate != null
          ? DateTime.fromMillisecondsSinceEpoch(data.endTaskDate as int)
          : null,
      description: data.description ?? '',
      name: data.name,
      isDone: data.isDone == 1,
      goal: data.goal != null
          ? GoalDBMapper.fromData(data as GoalTableData)
          : null,
    );
  }
}
