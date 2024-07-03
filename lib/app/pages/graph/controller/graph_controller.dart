import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class GraphState {

  List<Task> tasks;
  List<Goal> goals;
  bool enabled = true;
  bool isLoading;
  int practiceHabit = 0;
  int finishedTask = 0;
  int lateHabit = 0;
  int lateTask = 0;
  int pendingTask = 0;
  String durationTask = '0h0m';
  int todayTask = 0;
  int weeklyTask = 0;
  int finishedWeeklyTask = 0;
  int pendingHabit = 0;
  String durationHabit = '0h0m';
  int todayHabit = 0;
  int weeklyHabit = 0;
  int finishedWeeklyHabit = 0;
  int monthlyTask = 0;
  int totalHabit = 0;
  int totalTask = 0;
  int currentSequence = 0;
  int bestSequence = 0;
  int jointSequence = 0;
  int weeklyGoal = 0;
  int finishedWeeklyGoal = 0;
  String taskPercentageStr = '0%';
  String habitPercentageStr = '0%';
  double taskPercentage = 0.0;
  double habitPercentage = 0.0;
  double weeklyTaskPercentage = 0.0;
  double weeklyHabitPercentage = 0.0;
  double weeklyGoalPercentage = 0.0;


  GraphState({
    this.isLoading = false,
    this.tasks = const [],
    this.goals = const [],
  });
}

class GraphController extends Store<GraphState> {
  //final ILocalStorage localStorage;
  //final IAuthUseCase authnUseCase;
  late TabController tabController;
  final ITaskService taskService;
  final IGoalService goalService;
  final IHabitService habitService;

  GraphController({
    //required this.localStorage,
    //required this.authnUseCase,
    required this.goalService,
    required this.taskService,
    required this.habitService,
  }) : super(GraphState());


  void init(TabController tabController) async {
    this.tabController = tabController;
    state.isLoading = true;
    loadTasks();
    await dealMetrics();
    await loadGoals();
    state.isLoading = false;
    update(state, force: true);
  }

  void updateEnabled(bool enabled) {
    state.enabled = enabled;
    update(state, force: true);
  }

  loadTasks() async {
    final tasks = await taskService.findAllLocal();
    state.tasks = tasks;
    update(state, force: true);
  }

  Future<void> loadGoals() async {
    state.isLoading = true;
    final data = await goalService.findAllLocal();

    for (var goal in data) {
      List<Task> tasks = await taskService.findAllByGoalUuid(goal.uuid);
      tasks.forEach((task) {
        goal.totalTasks++;
        if (task.isDone) {
          goal.totalTasksDone++;
        }
      });
    }
    state.goals = data;
    state.isLoading = false;
    update(state, force: true);
  }

  Future<void> dealMetrics() async {
    state.isLoading = true;
    update(state, force: true);
    state.practiceHabit = await habitService.finishedHabits();
    state.finishedTask = await taskService.finishedTasks();
    state.lateHabit = await habitService.lateHabits();
    state.lateTask = await taskService.lateTasks();
    state.pendingTask = await taskService.pendingTasks();
    state.durationTask = calculateDuration(await taskService.durationTasks());
    state.todayTask = await taskService.todayTasks();
    state.weeklyTask = await taskService.weeklyTasks();
    state.finishedWeeklyTask = await taskService.finishedWeeklyTasks();
    state.pendingHabit = await habitService.pendingHabits();
    state.durationHabit = calculateDuration(await habitService.durationHabits());
    state.todayHabit = await habitService.todayHabits();
    state.weeklyHabit = await habitService.weeklyHabits();
    state.finishedWeeklyHabit = await habitService.finishedWeeklyHabits();
    state.monthlyTask = await taskService.monthlyTasks();
    state.totalHabit = await habitService.totalHabits();
    state.totalTask = await taskService.totalTasks();
    state.currentSequence = await habitService.actualSequenceHabit();
    state.bestSequence = await habitService.actualSequenceHabit();
    state.jointSequence = await habitService.jointSequenceHabits();
    state.weeklyGoal = await goalService.weeklyGoals();
    state.finishedWeeklyGoal = await goalService.finishedWeeklyGoals();
    state.taskPercentage = calculatePercentage(state.totalTask, state.finishedTask);
    state.habitPercentage = calculatePercentage(state.totalHabit, state.practiceHabit);
    state.weeklyTaskPercentage = calculatePercentage(state.weeklyTask, state.finishedWeeklyTask);
    state.weeklyHabitPercentage = calculatePercentage(state.weeklyHabit, state.finishedWeeklyHabit);
    state.weeklyGoalPercentage = calculatePercentage(state.weeklyGoal, state.finishedWeeklyGoal);
    if (state.taskPercentage > 0) {
      state.taskPercentageStr =
      '${(state.taskPercentage * 100).toInt()}%';
    }
    if (state.habitPercentage > 0) {
      state.habitPercentageStr =
      '${(state.habitPercentage * 100).toInt()}%';
    }
    state.isLoading = false;
    update(state, force: true);
  }

  String calculateDuration(int minutes) {
    int hours = minutes ~/ 60;
    int minutesLeft = minutes % 60;
    return '$hours:$minutesLeft';
  }

  double calculatePercentage(int total, int value) {
    return total > 0
        ? (value.toDouble() / total) : 0.0;
  }

/*
  Future<bool> hasSync() async {
    DateTime? lastSync = await getLastSync();
    if (lastSync == null) {
      return false;
    }
    return true;
  }

  Future<DateTime?> getLastSync() async {
    String? lastSync =
    await localStorage.get(AppConstants.LOCAL_STORAGE_LAST_SYNC_KEY);
    if (lastSync == null) {
      return null;
    }
    return DateTime.parse(lastSync);
  }
*/
}
