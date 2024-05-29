import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class RoutineState {

  List<TimeRegion> taskRegions;
  List<TimeRegion> habitRegions;

  RoutineState({
    required this.taskRegions,
    required this.habitRegions,
  });
}

class RoutineController extends Store<RoutineState> {
  final ITaskService taskService;
  final IGoalService goalService;
  final IHabitService habitService;

  RoutineController({
    required this.taskService,
    required this.goalService,
    required this.habitService,
  }) : super(RoutineState(taskRegions: <TimeRegion>[], habitRegions: <TimeRegion>[]));


  void init() {
  }

  loadTasks() async {
    final tasks = await taskService.findAllLocal();
    for (var element in tasks) {
      state.taskRegions.add(TimeRegion(
          startTime: element.beginTaskDate,
          endTime: element.beginTaskDate.add(Duration(minutes: element.time)),
          enablePointerInteraction: false,
          textStyle: const TextStyle(color: Colors.black45, fontSize: 15),
          color: getRandomLightColor(),
          text: element.name)
      );
    }
    update(state, force: true);
  }

  loadHabits() async {
    final habits = await habitService.findAllLocal();
    for (var element in habits) {
      final DateTime date = element.beginDate;
      bool biweekly = element.frequency == FrequencyEnum.biweekly;
      String rule = '';
      switch (element.frequency) {
        case FrequencyEnum.daily:
          rule = 'FREQ=DAILY;INTERVAL=1';
          break;
        case FrequencyEnum.weekly:
          String weekDay = getByDay(date.weekday);
          rule = 'FREQ=WEEKLY;BYDAY=$weekDay;INTERVAL=1';
          break;
        case FrequencyEnum.biweekly:
        case FrequencyEnum.monthly:
          rule = 'FREQ=MONTHLY;BYMONTHDAY=${date.day};INTERVAL=1';
          break;
      }
      state.habitRegions.add(TimeRegion(
          startTime: date,
          endTime: date.add(Duration(hours: 1)),
          enablePointerInteraction: false,
          textStyle: const TextStyle(color: Colors.black45, fontSize: 15),
          recurrenceRule: rule,
          color: getRandomLightColor(),
          iconData: Icons.check_circle_outline,
          text: element.name)
      );
      if (biweekly) {
        DateTime newDate = date.add(Duration(days: 14));
        rule = 'FREQ=MONTHLY;BYMONTHDAY=${newDate.day};INTERVAL=1';
        state.habitRegions.add(TimeRegion(
            startTime: newDate,
            endTime: newDate.add(Duration(hours: 1)),
            enablePointerInteraction: false,
            textStyle: const TextStyle(color: Colors.black45, fontSize: 15),
            recurrenceRule: rule,
            color: getRandomLightColor(),
            text: element.name)
        );
      }
    }
    update(state, force: true);
  }

  String getByDay(int day) {
    switch (day) {
      case 1:
        return 'MO';
      case 2:
        return 'TU';
      case 3:
        return 'WE';
      case 4:
        return 'TH';
      case 5:
        return 'FR';
      case 6:
        return 'SA';
      case 7:
        return 'SU';
      default:
        return '';
    }
  }

  Color getRandomLightColor() {
    Random random = Random();
    int red = 128 + random.nextInt(128);
    int green = 128 + random.nextInt(128);
    int blue = 128 + random.nextInt(128);
    return Color.fromARGB(255, red, green, blue);
  }
}
