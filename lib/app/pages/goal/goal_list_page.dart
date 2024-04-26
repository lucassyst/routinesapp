import 'package:badges/badges.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/pages/goal/controller/goal_controller.dart';
import 'package:flutter/material.dart' hide Badge;

class GoalListPage extends StatefulWidget {
  final GoalController controller;

  const GoalListPage({super.key, required this.controller});

  @override
  State<GoalListPage> createState() => _GoalListPageState();
}

class _GoalListPageState extends State<GoalListPage>
    with TickerProviderStateMixin {
  GoalController get controller => widget.controller;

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
                controller.state.currentGoals.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.currentGoals.isNotEmpty,
              child: const Text('Em andamento'),
            ),
            height: 66.0,
          ),
          Tab(
            icon: Badge(
              position: BadgePosition.topEnd(top: -16, end: -20),
              badgeContent: Text(
                controller.state.endGoals.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.endGoals.isNotEmpty,
              child: const Text('Finalizadas'),
            ),
            height: 66.0,
          ),
        ],
      );

  Widget build(BuildContext context) {
    return ScopedBuilder<GoalController, GoalState>.transition(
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
                      listGoals(state.currentGoals),
                      listGoals(state.endGoals),
                    ],
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              controller.addGoal();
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
  Widget listGoals(List<Goal> Goals) {
    return ListView(
      children: Goals.map((goal) {
        return GestureDetector(
          onTap: () {
            controller.selectedGoal(
                goal); // Chamada da função dentro de uma função anônima
          },
          child: Card(
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 100,
                  color: controller.getColor(goal),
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
                              child: Text(goal.name,
                                  style: const TextStyle(fontSize: 20)),
                            ),
                            Text(goal.deadline.toString()),
                          ],
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.access_time_outlined),
                              iconSize: 25,
                              color: Colors.green),
                          if (goal.totalTasks != 0)
                            Row(
                              children: [
                                Text(
                                  '${goal.totalTasksDone}',
                                  style: const TextStyle(
                                      fontSize: 22, fontWeight: FontWeight.bold),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Text(
                                    '/${goal.totalTasks}',
                                    style: const TextStyle(
                                        fontSize: 28, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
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
