import 'dart:convert';

import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/domain/utils/uuid.dart';

class Habit {
  final String uuid;
  int? id;
  DateTime beginDate;
  String description;
  String name;
  String hour;
  bool isSync;
  FrequencyEnum frequency;
  String cue;
  String action;
  String reward;
  bool isActive;
  bool isDone;
  int sequence;
  IconModel? icon;

  Habit({
    this.id,
    required this.beginDate,
    required this.description,
    required this.name,
    required this.hour,
    required this.frequency,
    required this.cue,
    required this.action,
    required this.reward,
    required this.sequence,
    required this.isActive,
    required this.isDone,
    required this.uuid,
    this.icon,
    this.isSync = false,
  });

  Habit.zero()
      : id = 0,
        beginDate = DateTime.now(),
        description = '',
        name = '',
        hour = '',
        frequency = FrequencyEnum.daily,
        cue = '',
        action = '',
        reward = '',
        sequence = 0,
        isSync = false,
        isActive = true,
        isDone = false,
        icon = IconModel.zero(),
        uuid = UuidUtils.generate();


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'beginDate': beginDate.millisecondsSinceEpoch,
      'description': description,
      'name': name,
      'hour': hour,
      'frequency': frequency.index,
      'cue': cue,
      'action': action,
      'reward': reward,
      'sequence': sequence,
      'isSync': isSync,
      'isActive': isActive,
      'isDone': isDone,
      'uuid': uuid,
      'icon': icon?.toMap(),
    };
  }

  factory Habit.fromMap(Map<String, dynamic> map) {
    return Habit(
      id: map['id'],
      beginDate: DateTime.parse(map['beginDate']),
      description: map['description'],
      name: map['name'],
      hour: map['hour'],
      frequency: FrequencyEnum.fromString(map['frequency']),
      cue: map['cue'],
      action: map['action'],
      reward: map['reward'],
      sequence: map['sequence'],
      isSync: map['isSync'],
      isActive: map['isActive'],
      isDone: map['isDone'],
      uuid: map['uuid'],
      icon: IconModel.fromMap(map['icon']),
    );
  }

  String toJson() => json.encode(toMap());

  String toGraph() =>
      '{id: $id, beginDate: "${beginDate.toIso8601String()}", description: "$description", name: "$name", hour: "$hour", frequency: "${frequency.toString()}", cue: "$cue", action: "$action", reward: "$reward", sequence: $sequence, isSync: $isSync, isActive: $isActive, isDone: $isDone, uuid: "$uuid", icon: ${icon?.toGraph()}}';

  factory Habit.fromJson(String source) => Habit.fromMap(json.decode(source));
}
