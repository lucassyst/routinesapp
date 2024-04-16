import 'dart:convert';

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

  Task({
    this.id,
    required this.time,
    required this.creationDate,
    required this.beginTaskDate,
    this.endTaskDate,
    this.description,
    required this.name,
    required this.isDone,
    this.goal,
    this.isSync = false,
    uuid,
  }) : uuid = uuid ?? UuidUtils.generate();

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
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      time: map['time'],
      creationDate: DateTime.fromMillisecondsSinceEpoch(map['creationDate']),
      beginTaskDate: DateTime.fromMillisecondsSinceEpoch(map['beginTaskDate']),
      endTaskDate: map['endTaskDate'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['endTaskDate'])
          : null,
      description: map['description'],
      name: map['name'],
      isDone: map['isDone'],
      goal: map['goal'] != null ? Goal.fromMap(map['goal']) : null,
      uuid: map['uuid'],
      isSync: map['isSync'],
    );
  }

  String toJson() => json.encode(toMap());

  String toGraph() =>
      '{id: $id, time: $time, creationDate: "${creationDate.toIso8601String()}", beginTaskDate: "${beginTaskDate.toIso8601String()}", endTaskDate: $endTaskDate, description: "$description", name: "$name", isDone: $isDone , goal: ${goal?.toGraph()}, uuid: "$uuid", isSync: $isSync}}';

  factory Task.fromJson(String source) => Task.fromMap(json.decode(source));
}
