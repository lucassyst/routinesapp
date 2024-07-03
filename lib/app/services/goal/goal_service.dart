import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/return_data.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/queries/goal_query.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/goal/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/task/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/http/http_error.dart';
import 'package:routines_app/app/services/http/http_service.dart';

class GoalService implements IGoalService {

  final IDatabaseProvider databaseProvider;

  GoalService({
    required this.databaseProvider,
  });

  @override
  Future<bool> save(Goal goal) async {
    try {
      await databaseProvider.getDAO<GoalDAO>().save(goal);
      return true;
    } catch(e) {
      return false;
    }
  }

  @override
  Future<bool> update(Goal goal) async {
    try {
      await databaseProvider.getDAO<GoalDAO>().updateGoal(goal);
      return true;
    } catch(e) {
      return false;
    }
  }

  @override
  Future<Goal?> findByUuid(String uuid) async {
    try {
      final result = await databaseProvider.getDAO<GoalDAO>().findByUuid(uuid);
      return result;
    } catch(e) {
      return null;
    }
  }

  @override
  Future<List<Goal>> findAllLocal() async {
    try {
      final result = await databaseProvider.getDAO<GoalDAO>().findAll();
      return result;
    } catch(e) {
      return [];
    }
  }

  @override
  Future<List<Goal>> findAllDeSync() async {
    try {
      final result = await databaseProvider.getDAO<GoalDAO>().findAllDeSync();
      return result;
    } catch(e) {
      return [];
    }
  }

  @override
  Future<bool> deleteAllLocal() async {
    try {
      await databaseProvider.getDAO<GoalDAO>().deleteAll();
      return true;
    } catch(e) {
      return false;
    }
  }

  Future<void> markAsSynced(List<Goal> data) async {
    for (final item in data) {
      await databaseProvider.getDAO<GoalDAO>().updateGoal(item);
    }
  }

  @override
  Future<int> weeklyGoals() async {
    List<Goal> goals = await databaseProvider.getDAO<GoalDAO>().activeGoals();

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
    final endOfWeek = startOfWeek.add(Duration(days: 6));

    return goals.where((goal) {
      DateTime goalDate = goal.deadline!;
      final goalDay = DateTime(goalDate.year, goalDate.month, goalDate.day);
      return goalDay.isAfter(startOfWeek.subtract(Duration(days: 1))) && goalDay.isBefore(endOfWeek.add(Duration(days: 1)));
    }).length;
  }

  @override
  Future<int> finishedWeeklyGoals() async {
    List<Goal> goals = await doneAndActiveGoals();

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
    final endOfWeek = startOfWeek.add(Duration(days: 6));

    return goals.where((goal) {
      DateTime goalDate = goal.deadline!;
      final goalDay = DateTime(goalDate.year, goalDate.month, goalDate.day);
      return goalDay.isAfter(startOfWeek.subtract(Duration(days: 1))) && goalDay.isBefore(endOfWeek.add(Duration(days: 1)));
    }).length;
  }

  Future<List<Goal>> doneAndActiveGoals() async {
    List<Goal> goals = await databaseProvider.getDAO<GoalDAO>().activeGoals();
    goals.forEach((goal) async {
      List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().findAllByGoalUuid(goal.uuid);
      goal.totalTasks = tasks.length;
      goal.totalTasksDone = tasks.where((task) => task.isDone).length;
    });
    return goals.where((goal) => goal.totalTasks > 0 && goal.totalTasks == goal.totalTasksDone).toList();
  }

  @override
  Future<ReturnData> saveAll(List<Goal> goals) async {
    try {
      final response = await HttpService.instance
          .graphQL(data: goalSaveAll(goals.map((goal) => goal.toGraph()).toList()));
      return ReturnData(
        data: response.data,
        statusCode: 200,
      );
    } on HttpError catch (error) {
      return ReturnData(
        message: error.message,
        statusCode: error.statusCode,
      );
    }
  }

  @override
  Future<ReturnData> findAllRemote() async {
    try {
      final response = await HttpService.instance.graphQL(data: goalFindAll());
      return ReturnData(
        data: response.data,
        statusCode: 200,
      );
    } on HttpError catch (error) {
      return ReturnData(
        message: error.message,
        statusCode: error.statusCode,
      );
    }
  }

  @override
  Future<ReturnData> syncDataFromOnlineToOffline() async {
    try {
      var response = await findAllRemote();
      List<Goal> updatedResult = [];
      for (var goalMap in response.data['data']['listAllGoals']) {
        updatedResult.add(Goal.fromMap(goalMap));
      }
      if (updatedResult.isNotEmpty) {
        final deSync = await findAllDeSync();
        await deleteAllLocal();
        if(deSync.isNotEmpty){
          for (var element2 in deSync) {
            for (int i = 0; i < updatedResult.length; i++) {
              if (updatedResult[i].id == element2.id) {
                updatedResult[i] = element2;
              }
            }
          }
        }
        for (var element in updatedResult) {
          await save(element);
        }
      }
      return ReturnData(
        data: true,
        statusCode: 200,
      );
    } on HttpError catch (error) {
      return ReturnData(
        message: error.message,
        statusCode: error.statusCode,
      );
    }
  }

  @override
  Future<ReturnData> sync(List<Goal> goals) async {
    try {
      final response = await HttpService.instance
          .graphQL(data: goalSync(goals.map((goal) => goal.toGraph()).toList()));
      goals = [];
      for (var goalMap in response.data['data']['syncGoal']) {
        goals.add(Goal.fromMap(goalMap));
      }
      markAsSynced(goals);
      return ReturnData(
        data: goals,
        statusCode: 200,
      );
    } on HttpError catch (error) {
      return ReturnData(
        message: error.message,
        statusCode: error.statusCode,
      );
    }
  }
}
