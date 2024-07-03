import 'package:badges/badges.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/widgets/blurredDialog/blurred_dialog_widget.dart';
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
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: TabBarView(
                      controller: controller.tabController,
                      children: [
                        listTasks(state.currentTasks),
                        listTasks(state.endTasks),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              controller.addTask(null);
              //controller.notify();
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

  Widget listTasks(List<Task> tasks) {
    return ListView(
      children: tasks.map((task) {
        return GestureDetector(
          onTap: () {
            controller.selectedTask(task);
          },
          onLongPress: () {
            showConfirmDeleteModal(task);
          },
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: controller.getColor(task),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  width: 20,
                  height: 90,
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
                                  task.icon?.toIconData() ?? Icons.ac_unit,
                                  size: 25)),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.50,
                            child: Text(
                              task.name,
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
                        child: Text(DateFormat('dd/MM/yyyy HH:mm:ss')
                            .format(task.beginTaskDate)),
                      ),
                    ],
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text('Duração'),
                        Text(
                          '${task.time}min',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IconButton(
                        onPressed: () {
                          controller.isDone(task);
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        iconSize: 40,
                        color: controller.getColor(task),
                      ),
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

  showConfirmDeleteModal(Task task) {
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
              controller.deleteTask(task);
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

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }
}
