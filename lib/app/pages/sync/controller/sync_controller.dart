import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/sync_observable.dart.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/localization/localization.dart';
import 'package:routines_app/app/services/connectivity/implementations/connectivity_plus.dart';
import 'package:routines_app/app/services/goal/goal_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/services/task/task_service.dart';
import 'package:routines_app/app/widgets/snackbar_manager/snackbar_manager_widget.dart';

import '../../../domain/errors/network_error.dart';

class SyncState {
  String description = '';
  List<Task> tasks;
  List<Goal> goals;
  bool isSyncing;

  SyncState({
    this.tasks = const [],
    this.goals = const [],
    this.isSyncing = false,
  });
}

class SyncController extends Store<SyncState> {
  final SyncAvailabilityObservable syncAvailabilityObservable;
  final ConnectivityPlusService connectivityService;
  final GoalService goalService;
  final TaskService taskService;
  //final IAuthUseCase authUseCase;

  SyncController({
    required this.syncAvailabilityObservable,
    required this.connectivityService,
    required this.goalService,
    required this.taskService,
    //required this.authUseCase,
  }) : super(SyncState());

  get hasRecords => state.tasks.isNotEmpty && state.goals.isNotEmpty;

  Future<bool> checkStatus() async {
    bool isOnline = await connectivityService.isOnline();
    if (!isOnline) {
      setError(NoConnectionError(), force: true);
      return false;
    }
    //final isValidToken = await authUseCase.refreshToken();
    //if (!isValidToken) {
      final result = await Navigation.pushNamed('/login');
     // if (result != true) {
     //   setError(UnauthenticatedError(), force: true);
     //   return false;
     // }
    //}
    return true;
  }

  void init() async {
    await loadTaskToSync();
    await loadGoalToSync();
    syncAvailabilityObservable.subscribe(SyncParamObservable(
        uuid: 'key_sync_store', callback: checkAppointmentsToSync
    ));
  }

  void checkAppointmentsToSync(SyncValue value) {
    if (value.tasks > state.tasks.length) {
      loadTaskToSync();
    }
    if (value.goals > state.goals.length) {
      loadGoalToSync();
    }
  }

  Future<void> loadTaskToSync() async {
    final result = await taskService.findAllDeSync();
    state.tasks = result;
  }

  Future<void> loadGoalToSync() async {
    final result = await goalService.findAllDeSync();
    state.goals = result;
  }

  void sync() async {
    final isValid = await checkStatus();
    if (!isValid) {
      return;
    }
    if (state.isSyncing) {
      return;
    }
    syncGoals();
    syncTasks();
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
            message: 'alerts.records_already_pointed'.translate(),
            type: SnackbarManagerType.error));
      } else {
        setError(SnackbarManagerMessage(
            message: 'success-messages.sync'.translate(),
            type: SnackbarManagerType.success));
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
      loadTaskToSync();
      if (state.goals.isNotEmpty) {
        setError(SnackbarManagerMessage(
            message: 'alerts.records_already_pointed'.translate(),
            type: SnackbarManagerType.error));
      } else {
        setError(SnackbarManagerMessage(
            message: 'success-messages.sync'.translate(),
            type: SnackbarManagerType.success));
      }
      Navigation.pop();
    }
    update(state..isSyncing = false, force: true);
  }

}
