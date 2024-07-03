import 'dart:async';
import 'dart:developer';

import 'package:routines_app/app/domain/entities/return_data.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/queries/task_query.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/goal/goal.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/task/task.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/http/http_error.dart';
import 'package:routines_app/app/services/http/http_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class TaskService implements ITaskService {
  final IDatabaseProvider databaseProvider;

  TaskService({
    required this.databaseProvider,
  });

  @override
  Future<bool> save(Task task) async {
    try {
      await databaseProvider.getDAO<TaskDAO>().save(task);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<Task?> findByUuid(String uuid) async {
    try {
      final result = await databaseProvider.getDAO<TaskDAO>().findByUuid(uuid);
      return result;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Task>> findAllLocal() async {
    try {
      final result = await databaseProvider.getDAO<TaskDAO>().findAll();
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<Task>> findAllDeSync() async {
    try {
      final result = await databaseProvider.getDAO<TaskDAO>().findAllDeSync();
      for (var task in result) {
        if (task.goal != null) {
          task.goal = await databaseProvider.getDAO<GoalDAO>().findByUuid(task.goal!.uuid);
        }
      }
      return result;
    } catch (e) {
      log("error:" + e.toString());
      return [];
    }
  }

  @override
  Future<List<Task>> findAllDone() async {
    try {
      final result = await databaseProvider.getDAO<TaskDAO>().findAllDone();
      return result;
    } catch (e) {
      log("error:" + e.toString());
      return [];
    }
  }

  @override
  Future<List<Task>> findAllNotDone() async {
    try {
      final result = await databaseProvider.getDAO<TaskDAO>().findAllNotDone();
      return result;
    } catch (e) {
      log("error:" + e.toString());
      return [];
    }
  }

  @override
  Future<List<Task>> findAllByGoalUuid(String goalUuid) async {
    try {
      final result =
          await databaseProvider.getDAO<TaskDAO>().findAllByGoalUuid(goalUuid);
      return result;
    } catch (e) {
      log("error:" + e.toString());
      return [];
    }
  }

  @override
  Future<bool> deleteAllLocal() async {
    try {
      await databaseProvider.getDAO<TaskDAO>().deleteAll();
      return true;
    } catch (e) {
      return false;
    }
  }

  //@override
  Future<void> markAsSynced(List<Task> data) async {
    for (final item in data) {
      await databaseProvider.getDAO<TaskDAO>().updateTask(item);
    }
  }

  @override
  Future<bool> update(Task task) async {
    try {
      await databaseProvider.getDAO<TaskDAO>().updateTask(task);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<int> finishedTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().doneAndActiveTasks();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return tasks.where((task) {
      DateTime taskDate = task.beginTaskDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay == today;
    }).length;
  }

  @override
  Future<int> lateTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().activeTasks();

    return tasks.where((task) {
      DateTime taskDate = task.beginTaskDate.add(Duration(minutes: task.time));
      return taskDate.isBefore(DateTime.now()) && !task.isDone;
    }).length;
  }

  @override
  Future<int> pendingTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().activeTasks();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return tasks.where((task) {
      DateTime taskDate = task.beginTaskDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay == today && !task.isDone;
    }).length;
  }

  @override
  Future<int> durationTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().activeTasks();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final filteredTasks = tasks.where((task) {
      DateTime taskDate = task.beginTaskDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay == today;
    }).toList();

    if (filteredTasks.isEmpty) {
      return 0;
    }

    return filteredTasks.map((task) => task.time).reduce((sum, duration) => sum + duration);
  }

  @override
  Future<int> todayTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().activeTasks();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return tasks.where((task) {
      DateTime taskDate = task.beginTaskDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay == today;
    }).length;
  }

  @override
  Future<int> weeklyTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().activeTasks();

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
    final endOfWeek = startOfWeek.add(Duration(days: 6));

    return tasks.where((task) {
      DateTime taskDate = task.beginTaskDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay.isAfter(startOfWeek.subtract(Duration(days: 1))) && taskDay.isBefore(endOfWeek.add(Duration(days: 1)));
    }).length;
  }

  @override
  Future<int> finishedWeeklyTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().doneAndActiveTasks();

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
    final endOfWeek = startOfWeek.add(Duration(days: 6));

    return tasks.where((task) {
      DateTime taskDate = task.beginTaskDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay.isAfter(startOfWeek.subtract(Duration(days: 1))) && taskDay.isBefore(endOfWeek.add(Duration(days: 1)));
    }).length;
  }

  @override
  Future<int> monthlyTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().activeTasks();

    final now = DateTime.now();

    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 1).subtract(Duration(days: 1));

    return tasks.where((task) {
      DateTime taskDate = task.beginTaskDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay.isAfter(startOfMonth.subtract(Duration(days: 1))) && taskDay.isBefore(endOfMonth.add(Duration(days: 1)));
    }).length;
  }

  @override
  Future<int> totalTasks() async {
    List<Task> tasks = await databaseProvider.getDAO<TaskDAO>().activeTasks();
    return tasks.length;
  }

  @override
  Future<ReturnData> saveAll(List<Task> tasks) async {
    try {
      final response = await HttpService.instance.graphQL(
          data: taskSaveAll(tasks.map((task) => task.toGraph()).toList()));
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
      final response = await HttpService.instance.graphQL(data: taskFindAll());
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
      List<Task> updatedResult = [];
      for (var taskMap in response.data['data']['listAllTasks']) {
        updatedResult.add(Task.fromMap(taskMap));
      }
      if (updatedResult.isNotEmpty) {
        final deSync = await findAllDeSync();
        await deleteAllLocal();
        if (deSync.isNotEmpty) {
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
  Future<ReturnData> sync(List<Task> tasks) async {
    try {
      final response = await HttpService.instance.graphQL(
          data: taskSync(tasks.map((task) => task.toGraph()).toList()));
      tasks = [];
      for (var taskMap in response.data['data']['syncTask']) {
        tasks.add(Task.fromMap(taskMap));
      }
      markAsSynced(tasks);
      return ReturnData(
        data: tasks,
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
