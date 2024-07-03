import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/domain/entities/sync_observable.dart.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/localization/localization.dart';
import 'package:routines_app/app/services/connectivity/i_connectivity.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/services/notification/local_notification_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';
import 'package:routines_app/app/widgets/snackbar_manager/snackbar_manager_widget.dart';

import '../../../domain/errors/network_error.dart';

class SyncState {
  String description = '';
  List<Task> tasks;
  List<Goal> goals;
  List<Habit> habits;
  bool isSyncing;

  SyncState({
    this.tasks = const [],
    this.goals = const [],
    this.habits = const [],
    this.isSyncing = false,
  });
}

class SyncController extends Store<SyncState> {
  final SyncAvailabilityObservable syncAvailabilityObservable;
  final IConnectivityService connectivityService;
  late TabController tabController;
  final IGoalService goalService;
  final ITaskService taskService;
  final IHabitService habitService;
  late final LocalNotificationService service;
  //final IAuthUseCase authUseCase;

  SyncController({
    required this.syncAvailabilityObservable,
    required this.connectivityService,
    required this.goalService,
    required this.taskService,
    required this.habitService,
    //required this.authUseCase,
  }) : super(SyncState()) {
    service = LocalNotificationService();
  }

  get hasRecords => state.tasks.isNotEmpty || state.goals.isNotEmpty || state.habits.isNotEmpty;

  Future<bool> checkStatus() async {
    bool isOnline = await connectivityService.isOnline();
    if (!isOnline) {
      setError(NoConnectionError(), force: true);
      return false;
    }
    //final isValidToken = await authUseCase.refreshToken();
    //if (!isValidToken) {
      //final result =
      //await Navigation.pushNamed('/login');
     // if (result != true) {
     //   setError(UnauthenticatedError(), force: true);
     //   return false;
     // }
    //}
    return true;
  }

  void init(TabController tabController) async {
    this.tabController = tabController;
    await service.initialize();
    await loadTaskToSync();
    await loadGoalToSync();
    await loadHabitToSync();
    syncAvailabilityObservable.subscribe(SyncParamObservable(
        uuid: 'key_sync_store', callback: checkAppointmentsToSync
    ));
  }

  int get initialIndex {
    if (state.tasks.isNotEmpty) {
      return 0;
    }
    if (state.goals.isNotEmpty) {
      return 1;
    }
    if (state.habits.isNotEmpty) {
      return 2;
    }
    return 0;
  }

  void checkAppointmentsToSync(SyncValue value) {
    if (value.tasks > state.tasks.length) {
      loadTaskToSync();
    }
    if (value.goals > state.goals.length) {
      loadGoalToSync();
    }
    if (value.goals > state.habits.length) {
      loadHabitToSync();
    }
  }

  Future<void> loadTaskToSync() async {
    final result = await taskService.findAllDeSync();
    state.tasks = result;
    update(state, force: true);
  }

  Future<void> loadGoalToSync() async {
    final result = await goalService.findAllDeSync();
    state.goals = result;
    update(state, force: true);
  }

  Future<void> loadHabitToSync() async {
    final result = await habitService.findAllDeSync();
    state.habits = result;
    update(state, force: true);
  }

  void sync() async {
    final isValid = await checkStatus();
    if (!isValid) {
      return;
    }
    if (state.isSyncing) {
      return;
    }
    if (tabController.index == 0) {
      syncTasks();
    }
    if (tabController.index == 1) {
      syncGoals();
    }
    if (tabController.index == 2) {
      syncHabits();
    }
    notify();
  }

  Future<void> notify() async {
    await service.showNotification(
      id: 0,
      title: 'Dados Sincronizados',
      body: 'Os dados foram sincronizados com sucesso.',
      payload: 'teste',
    );
  }


  void syncTasks() async {
    update(state..isSyncing = true, force: true);
    final result = await taskService.sync(state.tasks);
    if (result.data != null) {
      state.tasks = result.data!;
    }
    if(result.message != null) {
      setError(SnackbarManagerMessage(message: result.message!));
    } else {
      state.isSyncing = false;
      loadTaskToSync();
      if (state.tasks.isNotEmpty) {
        setError(SnackbarManagerMessage(
            message: 'A sincronização foi realizada com sucesso.',
            type: SnackbarManagerType.success));
      } else {
        setError(SnackbarManagerMessage(
            message: 'A sincronização falhou.',
            type: SnackbarManagerType.error));
      }
      Navigation.pop();
    }
    update(state..isSyncing = false, force: true);
  }

  void syncGoals() async {
    update(state..isSyncing = true, force: true);
    final result = await goalService.sync(state.goals);
    if (result.data != null) {
      state.goals = result.data!;
    }
    if(result.message != null) {
      setError(SnackbarManagerMessage(message: result.message!));
    } else {
      state.isSyncing = false;
      loadGoalToSync();
      if (state.goals.isNotEmpty) {
        setError(SnackbarManagerMessage(
            message: 'A sincronização foi realizada com sucesso.',
            type: SnackbarManagerType.success));
      } else {
        setError(SnackbarManagerMessage(
            message: 'A sincronização falhou.',
            type: SnackbarManagerType.error));
      }
      Navigation.pop();
    }
    update(state..isSyncing = false, force: true);
  }

  void syncHabits() async {
    update(state..isSyncing = true, force: true);
    final result = await habitService.sync(state.habits);
    if (result.data != null) {
      state.habits = result.data!;
    }
    if(result.message != null) {
      setError(SnackbarManagerMessage(message: result.message!));
    } else {
      state.isSyncing = false;
      loadHabitToSync();
      if (state.habits.isNotEmpty) {
        setError(SnackbarManagerMessage(
            message: 'A sincronização foi realizada com sucesso.',
            type: SnackbarManagerType.success));
      } else {
        setError(SnackbarManagerMessage(
            message: 'A sincronização falhou.',
            type: SnackbarManagerType.error));
      }
      Navigation.pop();
    }
    update(state..isSyncing = false, force: true);
  }

}
