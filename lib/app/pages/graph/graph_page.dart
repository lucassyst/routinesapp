import 'package:badges/badges.dart';
import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:routines_app/app/pages/graph/controller/graph_controller.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:routines_app/app/pages/home/controller/GlobalController.dart';

class GraphPage extends StatefulWidget {
  final GraphController controller;

  const GraphPage({super.key, required this.controller});

  @override
  State<GraphPage> createState() => _GraphPageState();
}

class _GraphPageState extends State<GraphPage> with TickerProviderStateMixin {
  GraphController get controller => widget.controller;
  final gController = Get.put(GlobalController());

  int index = 0;
  double totalTask = 0;

  @override
  void initState() {
    super.initState();
    controller.init(TabController(length: 2, vsync: this, initialIndex: 0));
    controller.tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    controller.updateEnabled(controller.tabController.index == 0);
  }

  @override
  void dispose() {
    controller.tabController.dispose();
    super.dispose();
  }

  Widget _tabBar(bool color) {
    return TabBar(
      labelColor: Colors.black,
      indicatorColor: color
          ? Color.fromRGBO(255, 193, 68, 0.8)
          : Color.fromRGBO(255, 93, 125, 0.8),
      indicatorSize: TabBarIndicatorSize.tab,
      controller: controller.tabController,
      tabs: [
        Tab(
          icon: Badge(
            showBadge: false,
            child: const Text('Hábitos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          ),
          height: 66.0,
        ),
        Tab(
          icon: Badge(
            showBadge: false,
            child: const Text('Tarefas',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          ),
          height: 66.0,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return TripleBuilder<GraphController, GraphState>(
        store: controller,
        builder: (context, triple) {
          return Scaffold(
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.background,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.primary,
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 10.0, left: 8.0, right: 8.0, bottom: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 231,
                            child: triple.state.enabled
                                ? loadHabitProgress(triple.state)
                                : loadTaskProgress(triple.state),
                          ),
                          Material(
                            color: Theme.of(context).colorScheme.background,
                            child: Container(
                              constraints:
                                  BoxConstraints.expand(height: kToolbarHeight),
                              child: _tabBar(triple.state.enabled),
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: 14.0, left: 12.0),
                            child: Text(
                              'Metas',
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Container(
                            height: MediaQuery.of(context).size.height - 520,
                            child: triple.state.goals.isNotEmpty
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      ...triple.state.goals.map((goal) =>
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                top: 10.0),
                                            child: LinearPercentIndicator(
                                              animation: true,
                                              lineHeight: 70,
                                              animationDuration: 1500,
                                              percent: goal.totalTasks > 0
                                                  ? goal.totalTasksDone /
                                                      goal.totalTasks
                                                  : 0,
                                              barRadius: Radius.circular(17),
                                              progressColor: Theme.of(context)
                                                  .colorScheme
                                                  .secondary,
                                              center: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 20,
                                                                right: 10),
                                                        child: Stack(
                                                          alignment:
                                                              Alignment.center,
                                                          children: [
                                                            Container(
                                                              width: 40,
                                                              height: 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                color: Theme.of(
                                                                        context)
                                                                    .colorScheme
                                                                    .background,
                                                              ),
                                                            ),
                                                            Icon(
                                                                goal.icon
                                                                        ?.toIconData() ??
                                                                    Icons
                                                                        .ac_unit,
                                                                size: 25),
                                                          ],
                                                        ),
                                                      ),
                                                      Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width *
                                                                0.53,
                                                            child: Text(
                                                              goal.name,
                                                              style: TextStyle(
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                          ),
                                                          Text(
                                                            goal.description ??
                                                                '',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right: 20),
                                                    child: Text(
                                                      '${goal.totalTasksDone.toString()}/${goal.totalTasks.toString()}',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ))
                                    ],
                                  )
                                : triple.state.isLoading
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : const Center(
                                        child: Text('Nenhuma meta cadastrada'),
                                      ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  loadTaskProgress(GraphState state) {
    return !state.isLoading ? Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Concluídas',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onBackground),
                  ),
                  Text(
                    state.finishedTask.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Atrasadas',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  Text(
                    state.lateTask.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Na fila',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  Text(
                    state.pendingTask.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Duração',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  Text(
                    state.durationTask,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
            ]),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hoje',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.todayTask.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Esta semana',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.weeklyTask.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Este mês',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.monthlyTask.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.totalTask.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
          ],
        ),
        Column(
          children: [
            CircularPercentIndicator(
                animation: true,
                animationDuration: 1500,
                radius: 60,
                lineWidth: 12,
                percent: state.taskPercentage,
                progressColor: Color.fromRGBO(255, 93, 125, 1.0),
                backgroundColor: Color.fromRGBO(255, 93, 125, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.taskPercentageStr,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onBackground,
                      ),
                    ),
                    Text(
                      'Hoje',
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).colorScheme.onBackground,
                      ),
                    ),
                  ],
                )),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                'Semanal',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
            ),
            CircularPercentIndicator(
              radius: 34,
              lineWidth: 8,
              percent: state.weeklyGoalPercentage,
              progressColor: Theme.of(context).colorScheme.secondary,
              backgroundColor: Color.fromRGBO(68, 153, 255, 0.6),
              circularStrokeCap: CircularStrokeCap.round,
              center: CircularPercentIndicator(
                radius: 24,
                lineWidth: 8,
                percent: state.weeklyHabitPercentage,
                progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: CircularPercentIndicator(
                  radius: 15,
                  lineWidth: 8,
                  percent: state.weeklyTaskPercentage,
                  progressColor: Color.fromRGBO(255, 93, 125, 1.0),
                  backgroundColor: Color.fromRGBO(255, 93, 125, 0.6),
                  circularStrokeCap: CircularStrokeCap.round,
                ),
              ),
            ),
          ],
        ),
      ],
    ) : const Center(
        child: CircularProgressIndicator());
  }

  loadHabitProgress(GraphState state) {
    return !state.isLoading ? Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Praticados',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  Text(
                    state.practiceHabit.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Atrasados',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  Text(
                    state.lateHabit.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Na fila',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  Text(
                    state.pendingHabit.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Duração',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  Text(
                    state.durationHabit,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
            ]),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.totalHabit.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Em conjunto',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.jointSequence.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Seq. atual',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.currentSequence.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Maior seq.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                Text(
                  state.bestSequence.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
          ],
        ),
        Column(
          children: [
            DescribedFeatureOverlay(
              featureId: gController.feature1,
              //enablePulsingAnimation: false,
              tapTarget: CircularPercentIndicator(
                  radius: 44,
                  lineWidth: 12,
                  percent: state.habitPercentage,
                  progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                  backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                  circularStrokeCap: CircularStrokeCap.round,
                  center: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.habitPercentageStr,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                      ),
                      Text(
                        'Hoje',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                      ),
                    ],
                  )),
              title: const Text('Progresso diário de hábitos'),
              description: const Text(
                  'Acompanhe seu progresso diário e evolução. Clique no componente para prosseguir.'),
              child: CircularPercentIndicator(
                  animation: true,
                  animationDuration: 1500,
                  radius: 60,
                  lineWidth: 12,
                  percent: state.habitPercentage,
                  progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                  backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                  circularStrokeCap: CircularStrokeCap.round,
                  center: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.habitPercentageStr,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                      ),
                      Text(
                        'Hoje',
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                      ),
                    ],
                  )),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                'Semanal',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
            ),
            DescribedFeatureOverlay(
              featureId: gController.feature2,
              //enablePulsingAnimation: false,
              tapTarget: CircularPercentIndicator(
                radius: 34,
                lineWidth: 8,
                percent: state.weeklyGoalPercentage,
                progressColor: Color.fromRGBO(68, 153, 255, 1.0),
                backgroundColor: Color.fromRGBO(68, 153, 255, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: CircularPercentIndicator(
                  radius: 24,
                  lineWidth: 8,
                  percent: state.weeklyHabitPercentage,
                  progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                  backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                  circularStrokeCap: CircularStrokeCap.round,
                  center: CircularPercentIndicator(
                    radius: 15,
                    lineWidth: 8,
                    percent: state.weeklyTaskPercentage,
                    progressColor: Color.fromRGBO(255, 93, 125, 1.0),
                    backgroundColor: Color.fromRGBO(255, 93, 125, 0.6),
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                ),
              ),
              title: const Text('Acompanhe o progresso semanal geral'),
              description: const Text(
                  'Acompanhe o progresso semanal de Hábitos(Amarelo), Tarefas(Azul) e Metas(Rosa). Clique no componente para prosseguir.'),
              child: CircularPercentIndicator(
                radius: 34,
                lineWidth: 8,
                percent: state.weeklyGoalPercentage,
                progressColor: Color.fromRGBO(68, 153, 255, 1.0),
                backgroundColor: Color.fromRGBO(68, 153, 255, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: CircularPercentIndicator(
                  radius: 24,
                  lineWidth: 8,
                  percent: state.weeklyHabitPercentage,
                  progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                  backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                  circularStrokeCap: CircularStrokeCap.round,
                  center: CircularPercentIndicator(
                    radius: 15,
                    lineWidth: 8,
                    percent: state.weeklyTaskPercentage,
                    progressColor: Color.fromRGBO(255, 93, 125, 1.0),
                    backgroundColor: Color.fromRGBO(255, 93, 125, 0.6),
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ) : const Center(
    child: CircularProgressIndicator());
  }
}
