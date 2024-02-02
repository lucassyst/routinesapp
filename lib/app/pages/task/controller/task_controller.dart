import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:routines_app/app/domain/entities/return_data.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';
import 'package:routines_app/app/services/task/task_service.dart';

class TaskState {
  final bool isLoading;

  const TaskState({
    this.isLoading = false,
  });

  TaskState copyWith({required bool isLoading}) {
    return TaskState(
      isLoading: isLoading,
    );
  }
}

class TaskController extends ValueNotifier<TaskState> {
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  late Function(String message) showSnackBar;
  final ITaskService taskService;

  TaskController({required this.taskService}) : super(const TaskState());

  void init(Function(String message) showSnackBar) {
    this.showSnackBar = showSnackBar;
    findAll();
  }

  void findAll() async {
    final data = await taskService.findAllLocal();
    final d = await taskService.findByUuid('407eb5a8-7734-49ad-9da0-e62c51c91df1');
    print(data);
  }

  void saveTask() async {
    value = value.copyWith(isLoading: true);
    final data = await taskService.save(createTask());
    if (data) {
      resetFields();
      showSnackBar('salvou');
      value = value.copyWith(isLoading: false);
      Navigation.pop();
      return;
    }
    showSnackBar('nao salvou');
    value = value.copyWith(isLoading: false);
  }

  Task createTask() {
    return Task(
      name: nameController.text,
      description: descriptionController.text,
      time: int.parse(timeController.text),
      beginTaskDate: dateController.text != '' ? DateFormat('dd/MM/yyyy HH:mm:ss').parse(dateController.text) : DateTime.now(),
      creationDate: DateTime.now(),
      isDone: false,
    );
  }

  void resetFields() {
    descriptionController.clear();
    timeController.clear();
    dateController.clear();
    nameController.clear();
  }
}
