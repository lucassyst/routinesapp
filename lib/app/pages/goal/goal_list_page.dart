import 'package:badges/badges.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/widgets/blurredDialog/blurred_dialog_widget.dart';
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
  late BuildContext dialogContext;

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
        indicatorColor: Theme.of(context).colorScheme.onSecondary,
        indicatorSize: TabBarIndicatorSize.tab,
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
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: TabBarView(
                      controller: controller.tabController,
                      children: [
                        listGoals(state.currentGoals),
                        listGoals(state.endGoals),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              controller.addGoal();
            },
            backgroundColor: Theme.of(context).colorScheme.primary,
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28.0),
            ),
            child: Icon(Icons.add,
                size: 30, color: Theme.of(context).colorScheme.onPrimary),
          ),
        );
      },
    );
  }

  Widget listGoals(List<Goal> Goals) {
    return ListView(
      children: Goals.map((goal) {
        return GestureDetector(
          onTap: () {
            controller.selectedGoal(goal);
          },
          onLongPress: () {
            showConfirmDeleteModal(goal);
          },
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 90,
                  decoration: BoxDecoration(
                    color: controller.getColor(goal),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Padding(
                              padding:
                                  const EdgeInsets.only(left: 5.0, right: 5.0),
                              child: Icon(
                                  goal.icon?.toIconData() ?? Icons.ac_unit,
                                  size: 25)),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.50,
                            child: Text(
                              goal.name,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 35.0),
                        child: Text(
                            DateFormat('dd/MM/yyyy').format(goal.deadline!)),
                      ),
                    ],
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (goal.totalTasks != 0)
                      Column(
                        children: [
                          Text('Tarefas'),
                          Row(
                            children: [
                              Text(
                                '${goal.totalTasksDone}',
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '/${goal.totalTasks}',
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IconButton(
                          onPressed: () {
                            controller.taskController.addTask(goal);
                          },
                          icon: Icon(Icons.add_task_outlined),
                          iconSize: 40,
                          color: controller.getColor(goal)),
                    ),
                  ],
                )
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

  showConfirmDeleteModal(Goal goal) {
    blurredDialogWidget(
        contentPadding: const EdgeInsets.all(0),
        child: SizedBox(
          height: 120,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: Colors.orange, size: 32),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      'Deseja remover este item?',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
            },
            child: Text(
              'NÃO',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              controller.deleteGoal(goal);
            },
            child: Text(
              'SIM',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        context: context,
        getDialogContext: (c) => dialogContext = c);
  }
}
