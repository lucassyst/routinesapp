import 'package:routines_app/app/di/service_locator.dart';
import 'package:routines_app/app/pages/goal/controller/goal_controller.dart';
import 'package:routines_app/app/pages/splash/controller/splash_controller.dart';
import 'package:routines_app/app/pages/task/controller/task_controller.dart';
import 'package:routines_app/app/services/database/implementations/drift/connection.dart';
import 'package:routines_app/app/services/database/implementations/drift/database.dart';
import 'package:routines_app/app/services/database/implementations/drift/i_database.dart';
import 'package:routines_app/app/services/goal/goal_service.dart';
import 'package:routines_app/app/services/task/task_service.dart';

import '../pages/login/controller/login_controller.dart';

class Injection {
  static Future<void> setupLocator() async {
    ServiceLocator()
        .registerLazySingleton<LoginController>(() => LoginController());
    ServiceLocator().registerLazySingleton<IDatabaseProvider>(() {
      return DatabaseProvider(
          databaseInfo:
              const DatabaseInfo(dbName: 'routines.db', logStatements: true));
    });
    ServiceLocator().registerLazySingleton<TaskService>(() => TaskService(
          databaseProvider: ServiceLocator().get<IDatabaseProvider>(),
        ));
    ServiceLocator().registerLazySingleton<GoalService>(() => GoalService(
          databaseProvider: ServiceLocator().get<IDatabaseProvider>(),
        ));
    ServiceLocator().registerLazySingleton<SplashController>(
        () => const SplashController());
    ServiceLocator().registerLazySingleton<TaskController>(
        () => TaskController(taskService: ServiceLocator().get<TaskService>()));
    ServiceLocator().registerLazySingleton<GoalController>(
        () => GoalController(goalService: ServiceLocator().get<GoalService>()));
  }
}
