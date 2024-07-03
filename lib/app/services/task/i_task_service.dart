import 'package:routines_app/app/domain/entities/task.dart';

import '../../domain/entities/return_data.dart';

abstract class ITaskService {
  Future<ReturnData> findAllRemote();
  Future<List<Task>> findAllLocal();
  Future<Task?> findByUuid(String uuid);
  Future<bool> save(Task task);
  Future<ReturnData> saveAll(List<Task> tasks);
  Future<List<Task>> findAllDeSync();
  Future<List<Task>> findAllDone();
  Future<List<Task>> findAllNotDone();
  Future<List<Task>> findAllByGoalUuid(String goalUuid);
  Future<ReturnData> syncDataFromOnlineToOffline();
  Future<bool> deleteAllLocal();
  Future<bool> update(Task task);
  Future<ReturnData> sync(List<Task> tasks);
  Future<int> finishedTasks();
  Future<int> lateTasks();
  Future<int> pendingTasks();
  Future<int> durationTasks();
  Future<int> todayTasks();
  Future<int> weeklyTasks();
  Future<int> finishedWeeklyTasks();
  Future<int> monthlyTasks();
  Future<int> totalTasks();
}
