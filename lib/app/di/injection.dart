import 'package:get_it/get_it.dart';
import 'package:routines_app/app/domain/entities/sync_observable.dart.dart';
import 'package:routines_app/app/domain/services/records_to_upload/i_records_to_upload.dart';
import 'package:routines_app/app/domain/services/records_to_upload/records_to_upload.dart';
import 'package:routines_app/app/pages/data/controller/data_controller.dart';
import 'package:routines_app/app/pages/goal/controller/goal_controller.dart';
import 'package:routines_app/app/pages/graph/controller/graph_controller.dart';
import 'package:routines_app/app/pages/habit/controller/habit_controller.dart';
import 'package:routines_app/app/pages/home/controller/home_controller.dart';
import 'package:routines_app/app/pages/routine/controller/routine_controller.dart';
import 'package:routines_app/app/pages/splash/controller/splash_controller.dart';
import 'package:routines_app/app/pages/sync/controller/sync_controller.dart';
import 'package:routines_app/app/pages/task/controller/task_controller.dart';
import 'package:routines_app/app/services/connectivity/i_connectivity.dart';
import 'package:routines_app/app/services/connectivity/implementations/connectivity_plus.dart';
import 'package:routines_app/app/services/database/implementations/drift/connection.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/generalService/general_service.dart';
import 'package:routines_app/app/services/generalService/i_general_service.dart';
import 'package:routines_app/app/services/goal/goal_service.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/habit_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/icon_model/i_icon_model_service.dart';
import 'package:routines_app/app/services/icon_model/icon_model_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';
import 'package:routines_app/app/services/task/task_service.dart';
import '../pages/login/controller/login_controller.dart';

final GetIt locator = GetIt.instance;

class Injection {
  static Future<void> setupLocator() async {
    locator.registerLazySingleton<LoginController>(() => LoginController());

    locator.registerLazySingleton<IDatabaseProvider>(() {
      return DatabaseProvider(
        databaseInfo:
            const DatabaseInfo(dbName: 'routines7.db', logStatements: true),
      );
    });

    locator.registerLazySingleton<ITaskService>(() => TaskService(
          databaseProvider: locator<IDatabaseProvider>(),
        ));

    locator.registerLazySingleton<IGoalService>(() => GoalService(
          databaseProvider: locator<IDatabaseProvider>(),
        ));

    locator.registerLazySingleton<SplashController>(
        () => const SplashController());

    locator.registerLazySingleton<IIconModelService>(
        () => IconModelService(databaseProvider: locator<IDatabaseProvider>()));

    locator.registerLazySingleton<TaskController>(() => TaskController(
          taskService: locator<ITaskService>(),
          goalService: locator<IGoalService>(),
          iconService: locator<IIconModelService>(),
        ));

    locator.registerLazySingleton<GoalController>(() => GoalController(
          goalService: locator<IGoalService>(),
          taskService: locator<ITaskService>(),
          iconService: locator<IIconModelService>(),
          taskController: locator<TaskController>(),
        ));

    locator.registerLazySingleton<IHabitService>(() => HabitService(
          databaseProvider: locator<IDatabaseProvider>(),
        ));

    locator.registerLazySingleton<HabitController>(() => HabitController(
          habitService: locator<IHabitService>(),
          iconService: locator<IIconModelService>(),
        ));

    locator.registerLazySingleton<GraphController>(() => GraphController(
          goalService: locator<IGoalService>(),
          taskService: locator<ITaskService>(),
          habitService: locator<IHabitService>(),
        ));

    locator.registerLazySingleton<RoutineController>(() => RoutineController(
          taskService: locator<ITaskService>(),
          goalService: locator<IGoalService>(),
          habitService: locator<IHabitService>(),
        ));

    locator.registerLazySingleton<IConnectivityService>(
        () => ConnectivityPlusService());

    locator.registerLazySingleton<SyncAvailabilityObservable>(
        () => SyncAvailabilityObservable());

    locator.registerLazySingleton<IRecordsToUploadService>(
        () => RecordsToUploadService(
              taskService: locator<ITaskService>(),
              goalService: locator<IGoalService>(),
              habitService: locator<IHabitService>(),
              syncAvailabilityObservable: locator<SyncAvailabilityObservable>(),
            ));

    locator.registerLazySingleton<SyncController>(() => SyncController(
          syncAvailabilityObservable: locator<SyncAvailabilityObservable>(),
          connectivityService: locator<IConnectivityService>(),
          goalService: locator<IGoalService>(),
          taskService: locator<ITaskService>(),
          habitService: locator<IHabitService>(),
        ));

    locator.registerLazySingleton<HomeController>(() => HomeController(
          recordsToUploadService: locator<IRecordsToUploadService>(),
          taskService: locator<ITaskService>(),
          taskController: locator<TaskController>(),
          goalController: locator<GoalController>(),
          habitController: locator<HabitController>(),
          graphController: locator<GraphController>(),
          routineController: locator<RoutineController>(),
        ));

    locator.registerLazySingleton<DataController>(() => DataController(
          taskService: locator<ITaskService>(),
          goalService: locator<IGoalService>(),
          habitService: locator<IHabitService>(),
          connectivityService: locator<IConnectivityService>(),
        ));

    locator.registerLazySingleton<IGeneralService>(() => GeneralService(
          taskService: locator<ITaskService>(),
          goalService: locator<IGoalService>(),
          habitService: locator<IHabitService>(),
        ));
  }
}
