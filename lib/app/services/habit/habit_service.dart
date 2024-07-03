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
  Future<int> finishedHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().doneAndActiveHabits();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return habits.where((habit) {
      DateTime habitDate = habit.beginDate;
      final habitDay = DateTime(habitDate.year, habitDate.month, habitDate.day);
      return habitDay == today;
    }).length;
  }

  @override
  Future<int> todayHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return habits.where((habit) {
      DateTime habitDate = habit.beginDate;
      final habitDay = DateTime(habitDate.year, habitDate.month, habitDate.day);
      return habitDay == today;
    }).length;
  }

  @override
  Future<int> totalHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();
    return habits.length;
  }

  @override
  Future<int> lateHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();

    return habits.where((habit) {
      DateTime habitDate = habit.beginDate.add(Duration(minutes: 60)); //habit.time
      return habitDate.isBefore(DateTime.now()) && !habit.isDone;
    }).length;
  }

  @override
  Future<int> pendingHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();
    return habits.where((habit) => !habit.isDone).length;
  }

  @override
  Future<int> durationHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final filteredHabits = habits.where((habit) {
      DateTime taskDate = habit.beginDate;
      final taskDay = DateTime(taskDate.year, taskDate.month, taskDate.day);
      return taskDay == today;
    }).toList();

    if (filteredHabits.isEmpty) {
      return 0;
    }

    return filteredHabits.map((habit) => 60).reduce((sum, duration) => sum + duration);
  }

  @override
  Future<int> jointSequenceHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();
    return habits.where((habit) => habit.sequence > 0).length;
  }

  @override
  Future<int> actualSequenceHabit() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();

    final habitsWithSequence = habits.where((habit) => habit.sequence > 0).toList();
    if (habitsWithSequence.isEmpty) {
      return 0;
    }
    int maxSequence = habitsWithSequence.map((habit) => habit.sequence).reduce((max, sequence) => max > sequence ? max : sequence);
    return maxSequence;
  }

  @override
  Future<int> weeklyHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().activeHabits();

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
    final endOfWeek = startOfWeek.add(Duration(days: 6));

    return habits.where((habit) {
      DateTime habitDate = habit.beginDate;
      final habitDay = DateTime(habitDate.year, habitDate.month, habitDate.day);
      return habitDay.isAfter(startOfWeek.subtract(Duration(days: 1))) && habitDay.isBefore(endOfWeek.add(Duration(days: 1)));
    }).length;
  }

  @override
  Future<int> finishedWeeklyHabits() async {
    List<Habit> habits = await databaseProvider.getDAO<HabitDAO>().doneAndActiveHabits();

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
    final endOfWeek = startOfWeek.add(Duration(days: 6));

    return habits.where((habit) {
      DateTime habitDate = habit.beginDate;
      final habitDay = DateTime(habitDate.year, habitDate.month, habitDate.day);
      return habitDay.isAfter(startOfWeek.subtract(Duration(days: 1))) && habitDay.isBefore(endOfWeek.add(Duration(days: 1)));
    }).length;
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
