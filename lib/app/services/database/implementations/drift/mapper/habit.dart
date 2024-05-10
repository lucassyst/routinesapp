import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';

class HabitDBMapper {
  static Habit fromJoinMap(Map<String, dynamic> map) {
    return Habit(
      id: map['ID'] as int,
      beginDate: DateTime.parse(map['BEGIN_DATE'] as String),
      description: map['DESCRIPTION'] as String,
      name: map['NAME'] as String,
      hour: map['HOUR'] as String,
      frequency: map['FREQUENCY'] as FrequencyEnum,
      cue: map['CUE'] as String,
      action: map['ACTION'] as String,
      reward: map['REWARD'] as String,
      sequence: map['SEQUENCE'] as int,
      isSync: map['SYNC'] as bool,
      uuid: map['UUID'] as String,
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
    );
  }

  static Habit fromMap(Map<String, dynamic> data) {
    return Habit(
      id: data['id'] as int,
      beginDate: DateTime.fromMillisecondsSinceEpoch(data['beginDate'] as int),
      description: data['description'] as String,
      name: data['name'] as String,
      hour: data['hour'] as String,
      frequency: FrequencyEnum.values[data['frequency'] as int],
      cue: data['cue'] as String,
      action: data['action'] as String,
      reward: data['reward'] as String,
      sequence: data['sequence'] as int,
      isSync: data['sync'] as bool,
      uuid: data['uuid'] as String,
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
    );
  }
}
