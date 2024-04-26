import 'package:badges/badges.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/pages/task/controller/task_controller.dart';
import 'package:flutter/material.dart' hide Badge;

class TaskListPage extends StatefulWidget {
  final TaskController controller;

  const TaskListPage({super.key, required this.controller});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage>
    with TickerProviderStateMixin {
  TaskController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    controller.init(showSnackBar, null,
        TabController(length: 2, vsync: this, initialIndex: 0));
    controller.tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    controller.loadByTab();
  }

  @override
  void dispose() {
    controller.tabController.dispose();
    super.dispose();
  }

  TabBar get _tabBar => TabBar(
        labelColor: Colors.white,
        indicatorColor: Theme.of(context).colorScheme.secondary,
        controller: controller.tabController,
        tabs: [
          Tab(
            icon: Badge(
              position: BadgePosition.topEnd(top: -16, end: -20),
              badgeContent: Text(
                controller.state.currentTasks.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.currentTasks.isNotEmpty,
              child: const Text('Em andamento'),
            ),
            height: 66.0,
          ),
          Tab(
            icon: Badge(
              position: BadgePosition.topEnd(top: -16, end: -20),
              badgeContent: Text(
                controller.state.endTasks.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.endTasks.isNotEmpty,
              child: const Text('Finalizadas'),
            ),
            height: 66.0,
          ),
        ],
      );

  Widget build(BuildContext context) {
    return ScopedBuilder<TaskController, TaskState>.transition(
      store: controller,
      onState: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              Material(
                color: Theme.of(context).colorScheme.primary,
                child: Container(
                  constraints: BoxConstraints.expand(height: kToolbarHeight),
                  child: _tabBar,
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    controller.loadByTab();
                  },
                  child: TabBarView(
                    controller: controller.tabController,
                    children: [
                      listTasks(state.currentTasks),
                      listTasks(state.endTasks),
                    ],
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              controller.addTask();
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  /*
  @override
  Widget build(BuildContext context) {
    return ScopedBuilder<TaskController, TaskState>.transition(
        store: controller,
        onState: (context, state) {
          return Scaffold(
            appBar: AppBar(

              bottom: PreferredSize(
                preferredSize: _tabBar.preferredSize,
                child: Material(
                  color: Theme.of(context).colorScheme.primary,
                  child: _tabBar,
                ),
              ),
            ),
            body: RefreshIndicator(
              onRefresh: () async {
                controller.loadByTab();
              },
              child: TabBarView(
                controller: controller.tabController,
                children: [
                  currentTasks(state.currentTasks),
                  currentTasks(state.endTasks),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                controller.addTask();
              },
              child: const Icon(Icons.add),
            ),
          );
        });
  }
*/
  Widget listTasks(List<Task> tasks) {
    return ListView(
      children: tasks.map((task) {
        return GestureDetector(
          onTap: () {
            controller.selectedTask(
                task); // Chamada da função dentro de uma função anônima
          },
          child: Card(
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 100,
                  color: controller.getColor(task),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: Text(task.name, style: const TextStyle(fontSize: 20)),
                            ),
                            Text(task.beginTaskDate.toString()),
                          ],
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(onPressed: () {}, icon: Icon(Icons.access_time_outlined), iconSize: 25, color: Colors.green),
                          IconButton(onPressed: () {controller.isDone(task);}, icon: Icon(Icons.check_circle_outline), iconSize: 40, color: Colors.green),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }
}
