import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class GraphState {

  List<Task> tasks;

  GraphState({
    this.tasks = const [],
  });
}

class GraphController extends Store<GraphState> {
  //final ILocalStorage localStorage;
  //final IAuthUseCase authnUseCase;
  final ITaskService taskService;

  GraphController({
    //required this.localStorage,
    //required this.authnUseCase,
    required this.taskService,
  }) : super(GraphState());


  void init() async {
    loadTasks();
  }

  loadTasks() async {
    final tasks = await taskService.findAllLocal();
    state.tasks = tasks;
    update(state, force: true);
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
