import 'package:routines_app/app/domain/entities/goal.dart';

import '../../domain/entities/return_data.dart';

abstract class IGoalService {
  Future<ReturnData> findAllRemote();
  Future<List<Goal>> findAllLocal();
  Future<Goal?> findByUuid(String uuid);
  Future<bool> save(Goal goal);
  Future<bool> update(Goal goal);
  Future<ReturnData> saveAll(List<Goal> goals);
  Future<List<Goal>> findAllDeSync();
  Future<ReturnData> syncDataFromOnlineToOffline();
  Future<bool> deleteAllLocal();
  Future<ReturnData> sync(List<Goal> goals);
  Future<int> finishedWeeklyGoals();
  Future<int> weeklyGoals();
}
