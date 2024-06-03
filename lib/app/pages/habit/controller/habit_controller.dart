import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/icon_model/i_icon_model_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';

class HabitState {
  bool isLoading;
  List<Habit> currentHabits;
  List<Habit> endHabits;
  List<Habit> habits;
  Habit? habit;
  IconData? icon;

  HabitState({
    this.isLoading = false,
    this.currentHabits = const [],
    this.endHabits = const [],
    this.habits = const [],
    this.habit,
  });
}

class HabitController extends Store<HabitState> {
  final IHabitService habitService;
  final IIconModelService iconService;
  late TabController tabController;
  TextEditingController descriptionController = TextEditingController();
  TextEditingController hourController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController cueController = TextEditingController();
  TextEditingController actionController = TextEditingController();
  TextEditingController rewardController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late Function(String message) showSnackBar;

  HabitController({required this.habitService, required this.iconService}) : super(HabitState());

  void init(Function(String message) showSnackBar, Habit? habit) async {
    this.showSnackBar = showSnackBar;
    state.habit = habit;
    update(state, force: true);
    await loadHabits();
  }

  Future<void> loadHabits() async {
    final data = await habitService.findAllLocal();
    state.habits = data;
    update(state, force: true);
  }

  void saveHabit(Habit habit) async {
    state.isLoading = true;
    habit.description = descriptionController.text;
    habit.name = nameController.text.substring(0, 1).toUpperCase() + nameController.text.substring(1);
    habit.hour = hourController.text;
    habit.cue = cueController.text;
    habit.action = actionController.text;
    habit.reward = rewardController.text;
    habit.isSync = false;
    await iconService.save(habit.icon!);
    final data = await habitService.save(habit);
    if (data) {
      resetFields();
      await loadHabits();
      showSnackBar('salvou');
      state.isLoading = false;
      Navigation.pop();
      return;
    }
    showSnackBar('nao salvou');
    state.isLoading = false;
  }

  selectedHabit(Habit habit) {
    descriptionController = TextEditingController(text: habit.description);
    hourController = TextEditingController(text: habit.hour);
    nameController = TextEditingController(text: habit.name);
    cueController = TextEditingController(text: habit.cue);
    actionController = TextEditingController(text: habit.action);
    rewardController = TextEditingController(text: habit.reward);
    Navigation.pushNamed('/habit', arguments: habit);
  }

  void addHabit() {
    state.habit = Habit.zero();
    descriptionController = TextEditingController(text: '');
    nameController = TextEditingController(text: '');
    hourController = TextEditingController(text: '');
    cueController = TextEditingController(text: '');
    actionController = TextEditingController(text: '');
    rewardController = TextEditingController(text: '');
    Navigation.pushNamed('/habit', arguments: state.habit);
  }

  void deleteHabit(Habit habit) async {
    state.isLoading = true;
    habit.isActive = false;
    habit.isSync = false;
    final data = await habitService.update(habit);
    if (data) {
      loadHabits();
      showSnackBar('deletou');
      state.isLoading = false;
      return;
    }
    showSnackBar('nao deletou');
    state.isLoading = false;
  }

  void isDone(Habit habit) async {
    habit.isDone = true;
    habit.isSync = false;
    final data = await habitService.update(habit);
    if (data) {
      showSnackBar('salvou');
        loadHabits();
      return;
    }
    showSnackBar('nao salvou');
  }

  void updateFrequency(FrequencyEnum? frequencyEnum) {
    if (state.habit == null) return;
    state.habit!.frequency = frequencyEnum!;
    update(state, force: true);
  }

  Color getColor(Habit habit) {
    int minutes = habit.beginDate.difference(DateTime.now()).inMinutes;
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
    hourController.clear();
    nameController.clear();
    cueController.clear();
    actionController.clear();
    rewardController.clear();
  }
}