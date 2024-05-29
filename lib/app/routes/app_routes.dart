import 'package:flutter/material.dart';
import 'package:routines_app/app/di/service_locator.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/pages/data/controller/data_controller.dart';
import 'package:routines_app/app/pages/data/data_page.dart';
import 'package:routines_app/app/pages/goal/controller/goal_controller.dart';
import 'package:routines_app/app/pages/goal/goal_page.dart';
import 'package:routines_app/app/pages/habit/controller/habit_controller.dart';
import 'package:routines_app/app/pages/habit/habit_page.dart';
import 'package:routines_app/app/pages/login/controller/login_controller.dart';
import 'package:routines_app/app/pages/login/login_page.dart';
import 'package:routines_app/app/pages/login/signup_page.dart';
import 'package:routines_app/app/pages/sync/controller/sync_controller.dart';
import 'package:routines_app/app/pages/sync/sync_page.dart';
import 'package:routines_app/app/pages/task/controller/task_controller.dart';
import 'package:routines_app/app/pages/task/task_page.dart';

import '../pages/home/home_page.dart';
import '../pages/splash/controller/splash_controller.dart';
import '../pages/splash/splash_page.dart';

class AppRoutes {
  static final routes = {
    '/': (context) => SplashPage(
      controller: ServiceLocator().get<SplashController>(),
    ),
    '/login': (context) =>
        LoginPage(controller: ServiceLocator().get<LoginController>()),
    '/home': (context) => HomePage(),
    '/signup': (context) =>
        SignupPage(controller: ServiceLocator().get<LoginController>()),
    '/task': (context) {
      final Task task = ModalRoute.of(context)!.settings.arguments as Task;
      return TaskPage(
        controller: ServiceLocator().get<TaskController>(),
        task: task,
      );
    },
    '/goal': (context) {
      final Goal goal = ModalRoute.of(context)!.settings.arguments as Goal;
      return GoalPage(
        controller: ServiceLocator().get<GoalController>(),
        goal: goal,
      );
    },
    '/habit': (context) {
      final Habit habit = ModalRoute.of(context)!.settings.arguments as Habit;
      return HabitPage(
        controller: ServiceLocator().get<HabitController>(),
        habit: habit,
      );
    },
    '/sync': (context) =>
        SyncPage(controller: ServiceLocator().get<SyncController>()),
    '/data': (context) => DataPage(
      store: ServiceLocator().get<DataController>(),
    ),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final builder = routes[settings.name];
    if (builder != null) {
      return MaterialPageRoute(
        builder: builder,
        settings: settings,
      );
    }
    return MaterialPageRoute(
        builder: (context) =>
        const Scaffold(body: Center(child: Text('NotFound'))));
  }
}