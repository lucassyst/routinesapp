import 'package:routines_app/app/di/service_locator.dart';
import 'package:routines_app/app/domain/entities/sync_observable.dart.dart';
import 'package:routines_app/app/domain/services/records_to_upload/i_records_to_upload.dart';
import 'package:routines_app/app/domain/services/records_to_upload/records_to_upload.dart';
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
import 'package:routines_app/app/services/goal/goal_service.dart';
import 'package:routines_app/app/services/goal/i_goal_service.dart';
import 'package:routines_app/app/services/habit/habit_service.dart';
import 'package:routines_app/app/services/habit/i_habit_service.dart';
import 'package:routines_app/app/services/task/i_task_service.dart';
import 'package:routines_app/app/services/task/task_service.dart';

import '../pages/login/controller/login_controller.dart';

class Injection {
  static Future<void> setupLocator() async {
    ServiceLocator()
        .registerLazySingleton<LoginController>(() => LoginController());
    ServiceLocator().registerLazySingleton<IDatabaseProvider>(() {
      return DatabaseProvider(
          databaseInfo:
              const DatabaseInfo(dbName: 'routines5.db', logStatements: true));
    });
    ServiceLocator().registerLazySingleton<ITaskService>(() => TaskService(
          databaseProvider: ServiceLocator().get<IDatabaseProvider>(),
        ));
    ServiceLocator().registerLazySingleton<IGoalService>(() => GoalService(
          databaseProvider: ServiceLocator().get<IDatabaseProvider>(),
        ));
    ServiceLocator().registerLazySingleton<SplashController>(
        () => const SplashController());
    ServiceLocator().registerLazySingleton<TaskController>(() => TaskController(
          taskService: ServiceLocator().get<ITaskService>(),
          goalService: ServiceLocator().get<IGoalService>(),
        ));
    ServiceLocator().registerLazySingleton<GoalController>(() => GoalController(
        goalService: ServiceLocator().get<IGoalService>(),
        taskService: ServiceLocator().get<ITaskService>()));
    ServiceLocator().registerLazySingleton<IHabitService>(() => HabitService(
          databaseProvider: ServiceLocator().get<IDatabaseProvider>(),
        ));
    ServiceLocator()
        .registerLazySingleton<HabitController>(() => HabitController(
              habitService: ServiceLocator().get<IHabitService>(),
            ));
    ServiceLocator()
        .registerLazySingleton<GraphController>(() => GraphController(
              taskService: ServiceLocator().get<ITaskService>(),
            ));
    ServiceLocator().registerLazySingleton(() => RoutineController(
          taskService: ServiceLocator().get<ITaskService>(),
          goalService: ServiceLocator().get<IGoalService>(),
          habitService: ServiceLocator().get<IHabitService>(),
        ));
    ServiceLocator().registerLazySingleton<IConnectivityService>(
      () => ConnectivityPlusService(),
    );
    ServiceLocator().registerLazySingleton<SyncAvailabilityObservable>(
        () => SyncAvailabilityObservable());
    ServiceLocator().registerLazySingleton<IRecordsToUploadService>(
        () => RecordsToUploadService(
              taskService: ServiceLocator().get<ITaskService>(),
              goalService: ServiceLocator().get<IGoalService>(),
              habitService: ServiceLocator().get<IHabitService>(),
              syncAvailabilityObservable:
                  ServiceLocator().get<SyncAvailabilityObservable>(),
            ));
    ServiceLocator().registerLazySingleton<SyncController>(
      () => SyncController(
        syncAvailabilityObservable:
            ServiceLocator().get<SyncAvailabilityObservable>(),
        connectivityService: ServiceLocator().get<IConnectivityService>(),
        goalService: ServiceLocator().get<IGoalService>(),
        taskService: ServiceLocator().get<ITaskService>(),
        habitService: ServiceLocator().get<IHabitService>(),
      ),
    );
    ServiceLocator().registerLazySingleton<HomeController>(
      () => HomeController(
        recordsToUploadService: ServiceLocator().get<IRecordsToUploadService>(),
        taskService: ServiceLocator().get<ITaskService>(),
        taskController: ServiceLocator().get<TaskController>(),
        goalController: ServiceLocator().get<GoalController>(),
        habitController: ServiceLocator().get<HabitController>(),
        graphController: ServiceLocator().get<GraphController>(),
        routineController: ServiceLocator().get<RoutineController>(),
      ),
    );
  }
}
