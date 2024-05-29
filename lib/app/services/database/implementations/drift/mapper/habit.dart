import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';
import 'package:routines_app/app/services/database/implementations/drift/mapper/icon_model.dart';

class HabitDBMapper {
  static Habit fromJoinMap(Map<String, dynamic> map) {
    return Habit(
      id: map['HABIT.ID'] as int,
      beginDate: DateTime.parse(map['HABIT.BEGIN_DATE'] as String),
      description: map['HABIT.DESCRIPTION'] as String,
      name: map['HABIT.NAME'] as String,
      hour: map['HABIT.HOUR'] as String,
      frequency: map['HABIT.FREQUENCY'] as FrequencyEnum,
      cue: map['HABIT.CUE'] as String,
      action: map['HABIT.ACTION'] as String,
      reward: map['HABIT.REWARD'] as String,
      sequence: map['HABIT.SEQUENCE'] as int,
      isSync: map['HABIT.SYNC'] as bool,
      isDone: map['HABIT.IS_DONE'] as bool,
      isActive: map['HABIT.IS_ACTIVE'] as bool,
      icon: map['ICON.UUID'] != null ? IconDBMapper.fromMap(map) : null,
      uuid: map['HABIT.UUID'] as String,
    );
  }

  static HabitTableData toData(Habit entity) {
    return HabitTableData(
      id: entity.id ?? 0,
      beginDate: entity.beginDate.toIso8601String(),
      description: entity.description,
      name: entity.name,
      hour: entity.hour,
      frequency: entity.frequency,
      cue: entity.cue,
      action: entity.action,
      reward: entity.reward,
      sequence: entity.sequence,
      sync: entity.isSync ? 1 : 0,
      uuid: entity.uuid,
      isActive: entity.isActive,
      isDone: entity.isDone,
      iconUuid: entity.icon?.uuid,
    );
  }

  static Habit fromMap(Map<String, dynamic> data) {
    return Habit(
      id: data['HABIT.ID'],
      beginDate: DateTime.fromMillisecondsSinceEpoch(data['HABIT.BEGIN_DATE']),
      description: data['HABIT.DESCRIPTION'],
      name: data['HABIT.NAME'],
      hour: data['HABIT.HOUR'],
      frequency:  FrequencyEnum.values[data['HABIT.FREQUENCY']],
      cue: data['HABIT.CUE'],
      action: data['HABIT.ACTION'],
      reward: data['HABIT.REWARD'],
      sequence: data['HABIT.SEQUENCE'],
      isSync: data['HABIT.SYNC'] == 1,
      uuid: data['HABIT.UUID'],
      isActive: data['HABIT.IS_ACTIVE'] == 1,
      isDone: data['HABIT.IS_DONE'] == 1,
      icon: data['HABIT.ICON'] != null ? IconDBMapper.fromMap(data) : null,
    );
  }

  static Habit fromData(HabitTableData data) {
    return Habit(
      id: data.id,
      beginDate: DateTime.parse(data.beginDate),
      description: data.description,
      name: data.name,
      hour: data.hour,
      frequency: data.frequency,
      cue: data.cue,
      action: data.action,
      reward: data.reward,
      sequence: data.sequence,
      isSync: data.sync == 1,
      uuid: data.uuid,
      isActive: data.isActive,
      isDone: data.isDone,
      icon: data.iconUuid != null && data.iconUuid != '' ? IconDBMapper.fromData(data as IconTableData) : null,
    );
  }
}
