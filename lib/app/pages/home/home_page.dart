import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/widgets/scaffold/scaffold_widget.dart';
import 'package:routines_app/app/pages/goal/goal_list_page.dart';
import 'package:routines_app/app/pages/graph/graph_page.dart';
import 'package:routines_app/app/pages/habit/habit_list_page.dart';
import 'package:routines_app/app/pages/home/controller/home_controller.dart';
import 'package:routines_app/app/pages/routine/routine_page.dart';
import 'package:routines_app/app/pages/task/task_list_page.dart';

class HomePage extends StatefulWidget {
  final HomeController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  HomeController get controller => widget.controller;


  double totalTask = 0;

  @override
  void initState() {
    controller.init();
    super.initState();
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
                controller: controller.pageController,
                onPageChanged: (int index) {
                  controller.updateIndex(index);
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
                selectedItemColor: Colors.amber[800],
                onTap: (index) {
                  controller.updateIndex(index);
                  controller.pageController.animateToPage(controller.state.index, duration: Duration(milliseconds: 300), curve: Curves.ease);
                },
              ));
        });
  }

}
