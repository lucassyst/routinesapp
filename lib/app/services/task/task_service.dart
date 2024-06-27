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
