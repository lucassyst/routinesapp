import 'package:routines_app/app/domain/entities/habit.dart';

import '../../domain/entities/return_data.dart';

abstract class IHabitService {
  Future<ReturnData> findAllRemote();
  Future<List<Habit>> findAllLocal();
  Future<Habit?> findByUuid(String uuid);
  Future<bool> save(Habit habit);
  Future<bool> update(Habit habit);
  Future<ReturnData> saveAll(List<Habit> habits);
  Future<List<Habit>> findAllDeSync();
  Future<ReturnData> syncDataFromOnlineToOffline();
  Future<bool> deleteAllLocal();
  Future<ReturnData> sync(List<Habit> habits);
}
