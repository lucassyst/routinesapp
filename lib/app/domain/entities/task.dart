import 'dart:convert';

import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/utils/uuid.dart';

class Task {
  final String uuid;
  final int? id;
  int time;
  final DateTime creationDate;
  DateTime beginTaskDate;
  DateTime? endTaskDate;
  String? description;
  String name;
  bool isDone;
  Goal? goal;
  bool isSync;
  bool isActive;
  IconModel? icon;


  Task({
    this.id,
    required this.time,
    required this.creationDate,
    required this.beginTaskDate,
    this.endTaskDate,
    this.description,
    required this.name,
    required this.isDone,
    required this.isActive,
    this.goal,
    this.isSync = false,
    required this.uuid,
    this.icon,
  });

  Task.zero()
      : id = 0,
        time = 0,
        creationDate = DateTime.now(),
        beginTaskDate = DateTime.now(),
        endTaskDate = null,
        description = '',
        name = '',
        isDone = false,
        goal = null,
        isSync = false,
        isActive = true,
        icon = IconModel.zero(),
        uuid = UuidUtils.generate();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'time': time,
      'creationDate': creationDate.millisecondsSinceEpoch,
      'beginTaskDate': beginTaskDate.millisecondsSinceEpoch,
      'endTaskDate': endTaskDate?.millisecondsSinceEpoch,
      'description': description,
      'name': name,
      'isDone': isDone,
      'isSync': isSync,
      'goal': goal?.toMap(),
      'uuid': uuid,
      'isActive': isActive,
      'icon': icon?.toMap() ?? '',
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      time: map['time'],
      creationDate: DateTime.parse(map['creationDate']),
      beginTaskDate: DateTime.parse(map['beginTaskDate']),
      endTaskDate: map['endTaskDate'] != null && map['endTaskDate'] != '' && map['endTaskDate'] != 'null'
          ? DateTime.parse(map['endTaskDate'])
          : null,
      description: map['description'],
      name: map['name'],
      isDone: map['isDone'],
      goal: map['goal'] != null ? Goal.fromMap(map['goal']) : null,
      uuid: map['uuid'],
      isSync: map['isSync'],
      isActive: map['isActive'],
      icon: map['icon'] != '' ? IconModel.fromMap(map['icon']) : null,
    );
  }

  String toJson() => json.encode(toMap());

  String toGraph() =>
      '{id: $id, time: $time, creationDate: "${creationDate.toIso8601String()}", beginTaskDate: "${beginTaskDate.toIso8601String()}", endTaskDate: "$endTaskDate", description: "$description", name: "$name", isDone: $isDone , goal: ${goal?.toGraph()}, uuid: "$uuid", isSync: $isSync, isActive: $isActive, icon: ${icon?.toGraph()}}';

  factory Task.fromJson(String source) => Task.fromMap(json.decode(source));
}
