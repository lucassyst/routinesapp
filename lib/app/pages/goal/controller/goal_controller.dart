import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:intl/intl.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class GoalState {
  bool isLoading;
  List<Goal> currentGoals;
  List<Goal> endGoals;
  List<Goal> goals;
  Goal? goal;

  GoalState({
    this.isLoading = false,
    this.currentGoals = const [],
    this.endGoals = const [],
    this.goals = const [],
    this.goal,
  });
}

class GoalController extends Store<GoalState> {
  final IGoalService goalService;
  final ITaskService taskService;
  late TabController tabController;
  TextEditingController descriptionController = TextEditingController();
  TextEditingController deadlineController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late Function(String message) showSnackBar;

  GoalController({required this.goalService, required this.taskService}) : super(GoalState());

  void init(Function(String message) showSnackBar, Goal? goal, TabController tabController) async {
    this.tabController = tabController;
    this.showSnackBar = showSnackBar;
    state.goal = goal;
    update(state, force: true);
    await findGoals();
    loadGoals();
    tabController.index = 0;
  }

  void loadGoals() {
    loadCurrentGoals();
    loadEndGoals();
  }

  Future<void> findGoals() async {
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
  }

  void loadCurrentGoals() {
    state.currentGoals = state.goals.where((element) => element.totalTasksDone < element.totalTasks).toList();
    state.currentGoals.addAll(state.goals.where((element) => element.totalTasks == 0).toList());
    update(state, force: true);
  }

  void loadEndGoals() {
    state.endGoals = state.goals.where((element) => element.totalTasksDone == element.totalTasks && element.totalTasks != 0).toList();
    update(state, force: true);
  }

  loadByTab() async {
    if (tabController.index == 0) {
      loadCurrentGoals();
      return;
    }
    if (tabController.index == 1) {
      loadEndGoals();
      return;
    }
  }

  void saveGoal(Goal goal) async {
    state.isLoading = true;
    goal.description = descriptionController.text;
    goal.name = nameController.text;
    goal.deadline = deadlineController.text != ''
        ? DateFormat('dd/MM/yyyy HH:mm:ss').parse(deadlineController.text)
        : DateTime.now();
    goal.isSync = false;
    final data = await goalService.save(goal);
    if (data) {
      resetFields();
      await findGoals();
      loadGoals();
      showSnackBar('salvou');
      state.isLoading = false;
      Navigation.pop();
      //loadGoals();
      return;
    }
    showSnackBar('nao salvou');
    state.isLoading = false;
  }

  selectedGoal(Goal goal) {
    descriptionController = TextEditingController(text: goal.description);
    deadlineController = TextEditingController(
        text: goal.deadline != null ? DateFormat('dd/MM/yyyy HH:mm:ss').format(goal.deadline!) : '');
    nameController = TextEditingController(text: goal.name);
    Navigation.pushNamed('/goal', arguments: goal);
  }

  void addGoal() {
    state.goal = Goal.zero();
    descriptionController = TextEditingController(text: '');
    deadlineController = TextEditingController(text: '');
    nameController = TextEditingController(text: '');
    Navigation.pushNamed('/goal', arguments: state.goal);
  }

  Color getColor(Goal goal) {
    int minutes = goal.deadline != null ? goal.deadline!.difference(DateTime.now()).inMinutes : 0;
    if (minutes < 0) {
      return Colors.red;
    }
    if (minutes <= 1440) {
      return Colors.yellow;
    }
    return Colors.green;
  }

  void resetFields() {
    descriptionController.clear();
    deadlineController.clear();
    nameController.clear();
  }
}