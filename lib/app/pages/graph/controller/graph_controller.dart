import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class GraphState {

  List<Task> tasks;
  List<Goal> goals;
  bool enabled = true;
  bool isLoading;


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

  GraphController({
    //required this.localStorage,
    //required this.authnUseCase,
    required this.goalService,
    required this.taskService,
  }) : super(GraphState());


  void init(TabController tabController) async {
    this.tabController = tabController;
    loadTasks();
    await loadGoals();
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
      print('teste');
      tasks.forEach((task) {
        goal.totalTasks++;
        if (task.isDone) {
          goal.totalTasksDone++;
        }
      });
    }
    state.goals = data;
    update(state, force: true);
    state.isLoading = false;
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
