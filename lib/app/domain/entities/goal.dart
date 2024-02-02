import 'dart:convert';

import 'package:routines_app/app/domain/utils/uuid.dart';

class Goal {
  final String uuid;
  final int? id;
  final DateTime deadline;
  final String? description;
  final String name;
  bool isSync;

  Goal({
    this.id,
    required this.deadline,
    this.description,
    required this.name,
    uuid,
    this.isSync = false,
  }) : uuid = uuid ?? UuidUtils.generate();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'deadline': deadline.millisecondsSinceEpoch,
      'description': description,
      'name': name,
      'isSync': isSync,
    };
  }

  factory Goal.fromMap(Map<String, dynamic> map) {
    return Goal(
      id: map['id'],
      deadline: DateTime.fromMillisecondsSinceEpoch(map['deadline']),
      description: map['description'],
      name: map['name'],
      isSync: map['isSync'],
    );
  }

  String toJson() => json.encode(toMap());

  String toGraph() =>
      '{id: $id, deadline: "${deadline.toIso8601String()}", description: "$description", name: "$name, isSync: $isSync"}';

  factory Goal.fromJson(String source) => Goal.fromMap(json.decode(source));

}
