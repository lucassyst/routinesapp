import 'package:badges/badges.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/pages/habit/controller/habit_controller.dart';
import 'package:flutter/material.dart' hide Badge;

class HabitListPage extends StatefulWidget {
  final HabitController controller;

  const HabitListPage({super.key, required this.controller});

  @override
  State<HabitListPage> createState() => _HabitListPageState();
}

class _HabitListPageState extends State<HabitListPage>
    with TickerProviderStateMixin {
  HabitController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    controller.init(showSnackBar, null, TabController(length: 2, vsync: this, initialIndex: 0));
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
                controller.state.currentHabits.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.currentHabits.isNotEmpty,
              child: const Text('Em andamento'),
            ),
            height: 66.0,
          ),
          Tab(
            icon: Badge(
              position: BadgePosition.topEnd(top: -16, end: -20),
              badgeContent: Text(
                controller.state.endHabits.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.endHabits.isNotEmpty,
              child: const Text('Finalizados'),
            ),
            height: 66.0,
          ),
        ],
      );

  Widget build(BuildContext context) {
    return ScopedBuilder<HabitController, HabitState>.transition(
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
                    controller.loadHabits();
                  },
                  child: TabBarView(
                    controller: controller.tabController,
                    children: [
                      listHabits(state.habits),
                    ],
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              controller.addHabit();
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  Widget listHabits(List<Habit> Habits) {
    return ListView(
      children: Habits.map((habit) {
        return GestureDetector(
          onTap: () {
            controller.selectedHabit(
                habit);
          },
          child: Card(
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 100,
                  decoration: BoxDecoration(
                    color: controller.getColor(habit),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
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
                              child: Text(habit.name,
                                  style: const TextStyle(fontSize: 20)),
                            ),
                            Text(habit.beginDate.toString()),
                          ],
                        ),
                      ),
                      /*Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.access_time_outlined),
                              iconSize: 25,
                              color: Colors.green),
                          if (habit.totalTasks != 0)
                            Row(
                              children: [
                                Text(
                                  '${habit.totalTasksDone}',
                                  style: const TextStyle(
                                      fontSize: 22, fontWeight: FontWeight.bold),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Text(
                                    '/${habit.totalTasks}',
                                    style: const TextStyle(
                                        fontSize: 28, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      )*/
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
