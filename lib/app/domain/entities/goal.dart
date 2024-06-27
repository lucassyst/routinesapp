import 'dart:convert';

import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/domain/utils/uuid.dart';

class Goal {
  final String uuid;
  int? id;
  DateTime? deadline;
  String? description;
  String name;
  bool isSync;
  int totalTasks;
  int totalTasksDone;
  IconModel? icon;
  bool isActive;


  Goal({
    this.id,
    required this.deadline,
    this.description,
    required this.name,
    required this.uuid,
    this.isSync = false,
    this.totalTasks = 0,
    this.totalTasksDone = 0,
    this.icon,
    required this.isActive,
  });

  Goal.zero()
      : id = 0,
        deadline = null,
        description = '',
        name = '',
        isSync = false,
        totalTasks = 0,
        totalTasksDone = 0,
        uuid = UuidUtils.generate(),
        isActive = true,
        icon = IconModel.zero();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'deadline': deadline?.millisecondsSinceEpoch,
      'description': description,
      'name': name,
      'isSync': isSync,
      'uuid': uuid,
      'isActive': isActive,
      'icon': icon?.toMap(),
    };
  }

  factory Goal.fromMap(Map<String, dynamic> map) {
    return Goal(
      id: map['id'],
      deadline: map['deadline'] != null
          ? DateTime.parse(map['deadline'])
          : null,
      description: map['description'],
      name: map['name'],
      isSync: map['isSync'],
      uuid: map['uuid'],
      isActive: map['isActive'],
      icon: map['icon'] != null ? IconModel.fromMap(map['icon']) : null,
    );
  }

  String toJson() => json.encode(toMap());

  String toGraph() =>
      '{id: $id, deadline: "${deadline!.toIso8601String()}", description: "$description", name: "$name", isSync: $isSync, uuid: "$uuid", isActive: $isActive, icon: ${icon?.toGraph()}}';

  factory Goal.fromJson(String source) => Goal.fromMap(json.decode(source));

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Goal &&
        other.uuid == uuid &&
        other.deadline == deadline &&
        other.description == description &&
        other.name == name &&
        other.isSync == isSync;
  }

  @override
  // TODO: implement hashCode
  int get hashCode => super.hashCode;

}
