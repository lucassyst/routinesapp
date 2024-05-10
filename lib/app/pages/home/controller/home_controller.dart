import 'package:flutter/cupertino.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/pages/goal/controller/goal_controller.dart';
import 'package:routines_app/app/pages/graph/controller/graph_controller.dart';
import 'package:routines_app/app/pages/habit/controller/habit_controller.dart';
import 'package:routines_app/app/pages/routine/controller/routine_controller.dart';
import 'package:routines_app/app/pages/task/controller/task_controller.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

import '../../../domain/services/records_to_upload/i_records_to_upload.dart';

class HomeState {
  List<Task> tasks;
  int index;
  String title;

  HomeState({
    this.tasks = const [],
    this.index = 2,
    this.title = 'Olá Lucas',
  });
}

class HomeController extends Store<HomeState> {
  //final ILocalStorage localStorage;
  //final IAuthUseCase authnUseCase;
  final ITaskService taskService;
  final IRecordsToUploadService recordsToUploadService;
  final pageController = PageController(initialPage: 2);
  final TaskController taskController;
  final GoalController goalController;
  final HabitController habitController;
  final GraphController graphController;
  final RoutineController routineController;

  HomeController({
    //required this.localStorage,
    //required this.authnUseCase,
    required this.taskService,
    required this.taskController,
    required this.goalController,
    required this.habitController,
    required this.graphController,
    required this.routineController,
    required this.recordsToUploadService,
  }) : super(HomeState());

  void init() async {
    checkIfUserIsLogged();
    loadTasks();
  }

  void checkIfUserIsLogged() async {
    try {
      //final useOfflineMode = await localStorage.getUseOfflineMode();
      //final synced = await hasSync();
      //if (!synced) {
      //Navigation.pushReplacement('/data');
      //AppNavigation.pushReplacement(AppRoutes.data);
      //return;
      //}
      recordsToUploadService.startJob();
      //AppNavigation.pushReplacement(AppRoutes.menu);
    } catch (e) {
      redirectToLogin();
    }
  }

  loadTasks() async {
    final tasks = await taskController.taskService.findAllLocal();
    state.tasks = tasks;
    update(state, force: true);
  }

  updateIndex(int index) {
    state.index = index;
    state.title = getTitle(index);
    update(state, force: true);
  }

  String getTitle(index) {
    switch (index) {
      case 0:
        return 'Tarefas';
      case 1:
        return 'Metas';
      case 2:
        return 'Smart Routines';
      case 3:
        return 'Hábitos';
      case 4:
        return 'Rotina';
      default:
        return 'Não encontrado';
    }
  }

  void redirectToLogin() {
    Navigation.pushReplacement("/login");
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
