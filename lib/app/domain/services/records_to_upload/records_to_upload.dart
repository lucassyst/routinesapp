import 'dart:async';
import 'dart:developer';

import 'package:routines_app/app/domain/entities/sync_observable.dart.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';
import 'i_records_to_upload.dart';

class RecordsToUploadService implements IRecordsToUploadService {
  static late RecordsToUploadService _instance;

  final ITaskService taskService;
  final IGoalService goalService;
  final IHabitService habitService;
  final SyncAvailabilityObservable syncAvailabilityObservable;

  RecordsToUploadService({
    required ITaskService taskService,
    required IGoalService goalService,
    required IHabitService habitService,
    required SyncAvailabilityObservable syncAvailabilityObservable,
  }) : this._internal(taskService, goalService, habitService, syncAvailabilityObservable);

  RecordsToUploadService._internal(this.taskService, this.goalService, this.habitService, this.syncAvailabilityObservable);

  factory RecordsToUploadService.instance() {
    return _instance;
  }

  @override
  void startJob() {
    _execute();
    Timer.periodic(const Duration(seconds: 5), (timer) {
      _execute();
    });
  }

  void _execute() async {
    log('====> INICIO JOB CHECA QUANTIDADE DE REGISTRO PARA SINCRONIZAR <====');
    final tasks =
        await taskService.findAllDeSync();
    final goals =
        await goalService.findAllDeSync();
    final habits =
        await habitService.findAllDeSync();
    if (tasks.isEmpty && goals.isEmpty && habits.isEmpty) {
      log('Erro ao buscar registros para envio');
    } else {
      syncAvailabilityObservable.notify(taskValue: tasks.length, goalValue: goals.length, habitValue: habits.length);
    }
    log('====> FIM JOB CHECA QUANTIDADE DE REGISTRO PARA SINCRONIZAR <====');
  }
}
