import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:get/get.dart';
import 'package:routines_app/app/di/injection.dart';
import 'package:routines_app/app/domain/widgets/scaffold/scaffold_widget.dart';
import 'package:routines_app/app/pages/goal/goal_list_page.dart';
import 'package:routines_app/app/pages/graph/graph_page.dart';
import 'package:routines_app/app/pages/habit/habit_list_page.dart';
import 'package:routines_app/app/pages/home/controller/GlobalController.dart';
import 'package:routines_app/app/pages/home/controller/home_controller.dart';
import 'package:routines_app/app/pages/routine/routine_page.dart';
import 'package:routines_app/app/pages/task/task_list_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late HomeController controller;
  late PageController pageController;
  final gController = Get.put(GlobalController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FeatureDiscovery.discoverFeatures(
        context,
        <String>{
          gController.feature1,
          gController.feature2,
          gController.feature3,
          gController.feature4,
        },
      );
    });
    super.initState();

    pageController = PageController(initialPage: 2);
    controller = locator<HomeController>();
    controller.pageController = pageController;
    controller.init();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TripleBuilder<HomeController, HomeState>(
      store: controller,
      builder: (context, triple) {
        return ScaffoldWidget(
          title: controller.state.title,
          withDrawer: true,
          body: PageView(
            controller: pageController,
            onPageChanged: (int index) {
              controller.updateIndex(index);
              if (index == 2) {
                controller.updateGoals();
                controller.graphController.dealMetrics();
              }
            },
            children: [
              TaskListPage(controller: controller.taskController),
              GoalListPage(controller: controller.goalController),
              GraphPage(controller: controller.graphController),
              HabitListPage(controller: controller.habitController),
              RoutinePage(controller: controller.routineController),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              elevation: 10,
              currentIndex: controller.state.index,
              iconSize: 35,
              items: const <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Icon(Icons.domain_verification),
                  label: 'Tarefas',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.trending_up),
                  label: 'Metas',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Início',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.published_with_changes),
                  label: 'Hábitos',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.calendar_month),
                  label: 'Rotina',
                ),
              ],
              selectedItemColor: Theme.of(context).colorScheme.onSecondary,
              backgroundColor: Theme.of(context).colorScheme.surface,
              onTap: (index) {
                controller.updateIndex(index);
                pageController.animateToPage(
                  index,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.ease,
                );
              },
            ),
        );
      },
    );
  }
}
