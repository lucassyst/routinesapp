import 'dart:async';
import 'dart:developer';

import 'package:routines_app/app/domain/entities/sync_observable.dart.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';
import 'package:routines_app/app/services/task/task_service.dart';

import 'i_records_to_upload.dart';

class RecordsToUploadService implements IRecordsToUploadService {
  static late RecordsToUploadService _instance;

  final ITaskService taskService;
  final SyncAvailabilityObservable syncAvailabilityObservable;

  RecordsToUploadService({
    required TaskService taskService,
    required SyncAvailabilityObservable syncAvailabilityObservable,
  }) : this._internal(taskService, syncAvailabilityObservable);

  RecordsToUploadService._internal(this.taskService, this.syncAvailabilityObservable);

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
    if (tasks.isEmpty) {
      log('Erro ao buscar registros para envio');
    } else {
      syncAvailabilityObservable.notify(valueParam: tasks.length);
    }
    log('====> FIM JOB CHECA QUANTIDADE DE REGISTRO PARA SINCRONIZAR <====');
  }
}
