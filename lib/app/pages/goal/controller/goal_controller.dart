import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';

class GoalState {
  final bool isLoading;

  const GoalState({
    this.isLoading = false,
  });

  GoalState copyWith({required bool isLoading}) {
    return GoalState(
      isLoading: isLoading,
    );
  }
}

class GoalController extends ValueNotifier<GoalState> {
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController deadlineController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  late Function(String message) showSnackBar;
  final IGoalService goalService;

  GoalController({required this.goalService}) : super(const GoalState());

  void init(Function(String message) showSnackBar) {
    this.showSnackBar = showSnackBar;
  }

  void saveGoal() async {
    value = value.copyWith(isLoading: true);
    final data = await goalService.save(createGoal());
    value = value.copyWith(isLoading: false);
    if (data) {
      resetFields();
      showSnackBar('salvou');
      Navigation.pushReplacement('/home');
      return;
    }
    showSnackBar('nao salvou');
    Navigation.pushNamed('/login');
  }

  Goal createGoal() {
    return Goal(
      name: nameController.text,
      description: descriptionController.text,
      deadline: deadlineController.text != '' ? DateFormat('dd/MM/yyyy HH:mm:ss').parse(deadlineController.text) : DateTime.now(),
    );
  }

  void resetFields() {
    descriptionController.clear();
    deadlineController.clear();
    nameController.clear();
  }
}
