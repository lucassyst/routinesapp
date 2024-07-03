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
  Future<int> finishedHabits();
  Future<int> totalHabits();
  Future<int> lateHabits();
  Future<int> pendingHabits();
  Future<int> durationHabits();
  Future<int> jointSequenceHabits();
  Future<int> actualSequenceHabit();
  Future<int> weeklyHabits();
  Future<int> finishedWeeklyHabits();
  Future<int> todayHabits();
}
