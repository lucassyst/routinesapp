import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:intl/intl.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/utils/uuid.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/icon_model/i_icon_model_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/services/notification/local_notification_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class TaskState {
  bool isLoading;
  List<Task> currentTasks;
  List<Task> endTasks;
  Task? task;
  List<Goal> goalList;

  TaskState({
    this.isLoading = false,
    this.currentTasks = const [],
    this.endTasks = const [],
    this.task,
    this.goalList = const [],
  });
}

class TaskController extends Store<TaskState> {
  final ITaskService taskService;
  final IGoalService goalService;
  final IIconModelService iconService;
  late TabController tabController;
  TextEditingController descriptionController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController quantityController = TextEditingController(text:'1');
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late Function(String message) showSnackBar;
  late final LocalNotificationService service;

  TaskController({required this.taskService, required this.goalService, required this.iconService}) : super(TaskState()) {
    service = LocalNotificationService();
  }

  void init(Function(String message) showSnackBar, Task? task, TabController tabController) async {
    this.tabController = tabController;
    this.showSnackBar = showSnackBar;
    await service.initialize();
    await loadGoals();
    state.task = task;
    update(state, force: true);
    loadTasks();
    tabController.index = 0;
  }

  void loadTasks() {
    loadCurrentTasks();
    loadEndTasks();
  }

  void loadCurrentTasks() async {
    final data = await taskService.findAllNotDone();
    state.currentTasks = data;
    update(state, force: true);
  }

  void loadEndTasks() async {
    final data = await taskService.findAllDone();
    state.endTasks = data;
    update(state, force: true);
  }

  Future<void> loadGoals() async {
    final data = await goalService.findAllLocal();
    state.goalList = data;
    update(state, force: true);
  }

  updateGoal(Goal? goal) {
    state.task!.goal = goal;
    update(state, force: true);
  }

  loadByTab() async {
    if (tabController.index == 0) {
      loadCurrentTasks();
      return;
    }
    if (tabController.index == 1) {
      loadEndTasks();
      return;
    }
  }

  void saveTask(Task task) async {
    state.isLoading = true;
    task.name = nameController.text.substring(0, 1).toUpperCase() + nameController.text.substring(1);
    task.description = descriptionController.text;
    task.time = int.parse(timeController.text);
    task.beginTaskDate = dateController.text != ''
    ? DateFormat('dd/MM/yyyy HH:mm:ss').parse(dateController.text)
        : DateTime.now();
    task.isSync = false;
    await iconService.save(task.icon!);
    var data = false;
    for (int i = 0; i < int.parse(quantityController.text); i++) {
      data = await taskService.save(task);
      task.uuid = UuidUtils.generate();
    }
    if (data) {
      resetFields();
      loadTasks();
      showSnackBar('Tarefa salva');
      state.isLoading = false;
      Navigation.pop();
      return;
    }
    showSnackBar('Não foi possível salvar');
    state.isLoading = false;
  }

  void deleteTask(Task task) async {
    state.isLoading = true;
    task.isActive = false;
    task.isSync = false;
    await updateTask('Tarefa removida', 'Tarefa não pode ser removida', task);
    state.isLoading = false;
  }

  void isDone(Task task) async {
    state.isLoading = true;
    task.isDone = true;
    task.isSync = false;
    task.endTaskDate = DateTime.now();
    await updateTask('Tarefa atribuída', 'Tarefa não pode ser atribuída', task);
    state.isLoading = false;
  }

  Future<void> updateTask(String sucess, String error, Task task) async {
    final data = await taskService.update(task);
    if (data) {
      loadTasks();
      showSnackBar(sucess);
      return;
    }
    showSnackBar(error);
  }

  Future<void> notify() async {
    await service.showNotification(
      id: 0,
      title: 'Tarefa',
      body: 'Tarefa',
      payload: 'Tarefa',
    );
  }

  selectedTask(Task task) {
    descriptionController = TextEditingController(text: task.description);
    timeController = TextEditingController(text: task.time.toString());
    dateController = TextEditingController(
        text: DateFormat('dd/MM/yyyy HH:mm:ss').format(task.beginTaskDate));
    nameController = TextEditingController(text: task.name);
    Navigation.pushNamed('/task', arguments: task);
  }

  void addTask(Goal? goal) {
    state.task = Task.zero();
    descriptionController = TextEditingController(text: '');
    timeController = TextEditingController(text: '');
    dateController = TextEditingController(text: '');
    nameController = TextEditingController(text: '');
    if (goal != null) {
      state.task!.goal = goal;
    }
    Navigation.pushNamed('/task', arguments: state.task);
  }

  Color getColor(Task task) {
    int minutes = task.beginTaskDate.add(Duration(minutes: task.time)).difference(DateTime.now()).inMinutes;
    if (minutes < 0) {
      return Colors.red;
    }
    if (minutes <= task.time) {
      return Colors.yellow;
    }
    return Colors.green;
  }

  void resetFields() {
    descriptionController.clear();
    timeController.clear();
    dateController.clear();
    nameController.clear();
    quantityController.clear();
  }
}
