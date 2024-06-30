import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/data.dart';
import 'package:routines_app/app/domain/errors/network_error.dart';
import 'package:routines_app/app/services/connectivity/i_connectivity.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class DataState {
  List<DataEntity> data;

  DataState({required this.data});
}

class DataController extends Store<DataState> {
  final ITaskService taskService;
  final IGoalService goalService;
  final IHabitService habitService;

  //final ILocalStorage localStorage;
  final IConnectivityService connectivityService;
  late DateTime lastSync;

  DataController({
    required this.taskService,
    required this.goalService,
    required this.habitService,
    required this.connectivityService,
    //required this.localStorage,
  }) : super(
          DataState(data: []),
        );

  get completeLoadData => state.data.every((element) => element.completed);

  get errorLoadData => state.data.any((element) => element.error != null);

  void init() async {
    lastSync = DateTime.now();
    state.data.addAll([
      DataEntity(
        label: 'Tarefas',
        load: loadTask,
        completed: false,
      ),
      DataEntity(
        label: 'Metas',
        load: loadGoal,
        completed: false,
      ),
      DataEntity(
        label: 'Hábitos',
        load: loadHabit,
        completed: false,
      ),
    ]);
    tryLoadData();
  }

  void loadEmpty() {}

  void tryLoadData() async {
    bool isOnline = await connectivityService.isOnline();
    if (!isOnline) {
      setError(NoConnectionError(), force: true);
      //return;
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
    load();
  }

  void tryAgain() {
    update(state, force: true);
    tryLoadData();
  }

  void load() {
    for (var element in state.data) {
      element.load();
    }
  }

  void loadTask() async {
    final result = await taskService.syncDataFromOnlineToOffline();
    if (result.statusCode != 200) {
      state.data[0] = state.data[0].copyWith(error: error.message);
    } else {
      state.data[0] = state.data[0].copyWith(completed: true);
    }
    update(state, force: true);
  }

  void loadGoal() async {
    final result = await goalService.syncDataFromOnlineToOffline();
    if (result.statusCode != 200) {
      state.data[1] = state.data[1].copyWith(error: error.message);
    } else {
      state.data[1] = state.data[1].copyWith(completed: true);
    }
    update(state, force: true);
  }

  void loadHabit() async {
    final result = await habitService.syncDataFromOnlineToOffline();
    if (result.statusCode != 200) {
      state.data[2] = state.data[2].copyWith(error: error.message);
    } else {
      state.data[2] = state.data[2].copyWith(completed: true);
    }
    update(state, force: true);
  }

  void loadSpecificData(DataEntity e) {
    final dataCopied = e.copyWith(completed: false, error: null);
    state.data[state.data.indexOf(e)] = dataCopied;
    update(state, force: true);
    dataCopied.load();
  }

  void tryOnlyErrorData() {
    final data = state.data.where((element) => element.error != null).toList();
    for (var element in data) {
      loadSpecificData(element);
    }
  }

  void handleClose() async {
    //await localStorage.save(AppConstants.LOCAL_STORAGE_LAST_SYNC_KEY, lastSync);
    Navigation.pushReplacement('/home');
  }
}
