import 'package:routines_app/app/services/generalService/i_general_service.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';

class GeneralService implements IGeneralService {

  final ITaskService taskService;
  final IGoalService goalService;
  final IHabitService habitService;

  GeneralService({
    required this.taskService,
    required this.goalService,
    required this.habitService,
  });

  @override
  Future<bool> deleteLocalData() async {
    try {
      await taskService.deleteAllLocal();
      await goalService.deleteAllLocal();
      await habitService.deleteAllLocal();
      return true;
    } catch (e) {
      return false;
    }
  }
}