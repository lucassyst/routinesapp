import 'package:badges/badges.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:routines_app/app/pages/graph/controller/graph_controller.dart';
import 'package:flutter/material.dart' hide Badge;

class GraphPage extends StatefulWidget {
  final GraphController controller;

  const GraphPage({super.key, required this.controller});

  @override
  State<GraphPage> createState() => _GraphPageState();
}

class _GraphPageState extends State<GraphPage> with TickerProviderStateMixin {
  GraphController get controller => widget.controller;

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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .background,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Theme
                            .of(context)
                            .colorScheme
                            .primary,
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
                                ? loadHabitProgress()
                                : loadTaskProgress(),
                          ),
                          Material(
                            color: Theme
                                .of(context)
                                .colorScheme
                                .background,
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
                            height: MediaQuery
                                .of(context)
                                .size
                                .height - 520,
                            child: triple.state.goals.isNotEmpty ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                ...triple.state.goals.map((goal) =>
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10.0),
                                      child: LinearPercentIndicator(
                                        animation: true,
                                        lineHeight: 70,
                                        animationDuration: 2500,
                                        percent: (goal.totalTasksDone *
                                            goal.totalTasks) / 100,
                                        barRadius: Radius.circular(17),
                                        progressColor:
                                        Theme
                                            .of(context)
                                            .colorScheme
                                            .secondary,
                                        center: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .only(
                                                      left: 20, right: 10),
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      Container(
                                                        width: 40,
                                                        height: 40,
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape
                                                              .circle,
                                                          color: Theme
                                                              .of(context)
                                                              .colorScheme
                                                              .background,
                                                        ),
                                                      ),
                                                      Icon(Icons.ac_unit),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment
                                                      .start,
                                                  children: [
                                                    Container(
                                                      width: MediaQuery
                                                          .of(context)
                                                          .size
                                                          .width * 0.53,
                                                      child: Text(
                                                        goal.name,
                                                        style: TextStyle(
                                                            overflow: TextOverflow
                                                                .ellipsis,
                                                            fontSize: 12,
                                                            fontWeight:
                                                            FontWeight.bold),
                                                      ),
                                                    ),
                                                    Text(
                                                      goal.description ?? '',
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
                                              const EdgeInsets.only(right: 20),
                                              child: Text(
                                                '${goal.totalTasksDone
                                                    .toString()}/${goal
                                                    .totalTasks.toString()}',
                                                style: TextStyle(
                                                    fontWeight: FontWeight
                                                        .bold),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ))
                              ],
                            ) : triple.state.isLoading ? const Center(
                              child: CircularProgressIndicator(),
                            ) : const Center(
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

  loadTaskProgress() {
    return Row(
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
                        color: Theme
                            .of(context)
                            .colorScheme
                            .onBackground),
                  ),
                  Text(
                    '10',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
                    ),
                  ),
                  Text(
                    '2',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
                    ),
                  ),
                  Text(
                    '5',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
                    ),
                  ),
                  Text(
                    '2h35m',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '23',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '54',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '113',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '230',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                animationDuration: 2000,
                radius: 60,
                lineWidth: 12,
                percent: 0.8,
                progressColor: Color.fromRGBO(255, 93, 125, 1.0),
                backgroundColor: Color.fromRGBO(255, 93, 125, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '80%',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme
                            .of(context)
                            .colorScheme
                            .onBackground,
                      ),
                    ),
                    Text(
                      'Hoje',
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme
                            .of(context)
                            .colorScheme
                            .onBackground,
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
                  color: Theme
                      .of(context)
                      .colorScheme
                      .onBackground,
                ),
              ),
            ),
            CircularPercentIndicator(
              radius: 34,
              lineWidth: 8,
              percent: 0.8,
              progressColor: Theme
                  .of(context)
                  .colorScheme
                  .secondary,
              backgroundColor: Color.fromRGBO(68, 153, 255, 0.6),
              circularStrokeCap: CircularStrokeCap.round,
              center: CircularPercentIndicator(
                radius: 24,
                lineWidth: 8,
                percent: 0.8,
                progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: CircularPercentIndicator(
                  radius: 15,
                  lineWidth: 8,
                  percent: 0.8,
                  progressColor: Color.fromRGBO(255, 93, 125, 1.0),
                  backgroundColor: Color.fromRGBO(255, 93, 125, 0.6),
                  circularStrokeCap: CircularStrokeCap.round,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  loadHabitProgress() {
    return Row(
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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
                    ),
                  ),
                  Text(
                    '10',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
                    ),
                  ),
                  Text(
                    '2',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
                    ),
                  ),
                  Text(
                    '5',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
                    ),
                  ),
                  Text(
                    '2h35m',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '19',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '7',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '11',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
                  ),
                ),
                Text(
                  '54',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme
                        .of(context)
                        .colorScheme
                        .onBackground,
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
                animationDuration: 2000,
                radius: 60,
                lineWidth: 12,
                percent: 0.68,
                progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '68%',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme
                            .of(context)
                            .colorScheme
                            .onBackground,
                      ),
                    ),
                    Text(
                      'Hoje',
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme
                            .of(context)
                            .colorScheme
                            .onBackground,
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
                  color: Theme
                      .of(context)
                      .colorScheme
                      .onBackground,
                ),
              ),
            ),
            CircularPercentIndicator(
              radius: 34,
              lineWidth: 8,
              percent: 0.8,
              progressColor: Color.fromRGBO(68, 153, 255, 1.0),
              backgroundColor: Color.fromRGBO(68, 153, 255, 0.6),
              circularStrokeCap: CircularStrokeCap.round,
              center: CircularPercentIndicator(
                radius: 24,
                lineWidth: 8,
                percent: 0.8,
                progressColor: Color.fromRGBO(255, 193, 68, 1.0),
                backgroundColor: Color.fromRGBO(255, 193, 68, 0.6),
                circularStrokeCap: CircularStrokeCap.round,
                center: CircularPercentIndicator(
                  radius: 15,
                  lineWidth: 8,
                  percent: 0.8,
                  progressColor: Color.fromRGBO(255, 93, 125, 1.0),
                  backgroundColor: Color.fromRGBO(255, 93, 125, 0.6),
                  circularStrokeCap: CircularStrokeCap.round,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
