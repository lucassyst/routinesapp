import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/domain/entities/return_data.dart';
import 'package:routines_app/app/domain/queries/habit_query.dart';
import 'package:routines_app/app/services/database/implementations/drift/daos/habit/habit.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/http/http_error.dart';
import 'package:routines_app/app/services/http/http_service.dart';

class HabitService implements IHabitService {

  final IDatabaseProvider databaseProvider;

  HabitService({
    required this.databaseProvider,
  });

  @override
  Future<bool> save(Habit habit) async {
    try {
      await databaseProvider.getDAO<HabitDAO>().save(habit);
      return true;
    } catch(e) {
      return false;
    }
  }

  @override
  Future<bool> update(Habit habit) async {
    try {
      await databaseProvider.getDAO<HabitDAO>().updateHabit(habit);
      return true;
    } catch(e) {
      return false;
    }
  }

  @override
  Future<Habit?> findByUuid(String uuid) async {
    try {
      final result = await databaseProvider.getDAO<HabitDAO>().findByUuid(uuid);
      return result;
    } catch(e) {
      return null;
    }
  }

  @override
  Future<List<Habit>> findAllLocal() async {
    try {
      final result = await databaseProvider.getDAO<HabitDAO>().findAll();
      return result;
    } catch(e) {
      return [];
    }
  }

  @override
  Future<List<Habit>> findAllDeSync() async {
    try {
      final result = await databaseProvider.getDAO<HabitDAO>().findAllDeSync();
      return result;
    } catch(e) {
      return [];
    }
  }

  @override
  Future<bool> deleteAllLocal() async {
    try {
      await databaseProvider.getDAO<HabitDAO>().deleteAll();
      return true;
    } catch(e) {
      return false;
    }
  }

  Future<void> markAsSynced(List<Habit> data) async {
    for (final item in data) {
      await databaseProvider.getDAO<HabitDAO>().updateHabit(item);
    }
  }

  @override
  Future<ReturnData> saveAll(List<Habit> habits) async {
    try {
      final response = await HttpService.instance
          .graphQL(data: habitSaveAll(habits.map((habit) => habit.toGraph()).toList()));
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
      final response = await HttpService.instance.graphQL(data: habitFindAll());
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
      List<Habit> updatedResult = [];
      for (var habitMap in response.data['data']['listAllHabits']) {
        updatedResult.add(Habit.fromMap(habitMap));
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
  Future<ReturnData> sync(List<Habit> habits) async {
    try {
      final response = await HttpService.instance
          .graphQL(data: habitSync(habits.map((habit) => habit.toGraph()).toList()));
      habits = [];
      for (var habitMap in response.data['data']['syncHabit']) {
        habits.add(Habit.fromMap(habitMap));
      }
      markAsSynced(habits);
      return ReturnData(
        data: habits,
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
