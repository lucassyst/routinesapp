import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/pages/graph/controller/graph_controller.dart';

class GraphPage extends StatefulWidget {
  final GraphController controller;

  const GraphPage({super.key, required this.controller});

  @override
  State<GraphPage> createState() => _GraphPageState();
}

class _GraphPageState extends State<GraphPage> {
  GraphController get controller => widget.controller;

  int index = 0;
  double totalTask = 0;

  @override
  void initState() {
    controller.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TripleBuilder<GraphController, GraphState>(
        store: controller,
        builder: (context, triple) {
          return Scaffold(
            body: Column(
              children: [
                SizedBox(
                  height: 180.0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Esta Semana',
                            style: TextStyle(
                                fontSize: 20.0, fontWeight: FontWeight.bold)),
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            totalCard("Tarefas", totalTask.toInt()),
                            totalCard("Hábitos", totalTask.toInt()),
                            totalCard("Metas", totalTask.toInt()),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 180.0,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        loadTaskChart(triple.state.tasks),
                        loadTaskChart(triple.state.tasks),
                        loadTaskChart(triple.state.tasks),
                        loadTaskChart(triple.state.tasks),
                        loadTaskChart(triple.state.tasks),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  Widget totalCard(String title, int value) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Container(
        width: 130.0,
        height: 130.0,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(6.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                  color: Colors.amber,
                  fontSize: 18.0,),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Text(
                value.toString(),
                style: TextStyle(
                    color: Colors.amber,
                    fontSize: 28.0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  loadTaskChart(List<Task> tasks) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Text("teste"),
        AspectRatio(
          aspectRatio: 0.9,
          child: PieChart(
            PieChartData(
              sectionsSpace: 0,
              centerSpaceRadius: 35,
              pieTouchData: PieTouchData(touchCallback: (pieTouchResponse) {
                setState(() {});
              }),
              sections: tasks.map((e) {
                totalTask += e.time;
                return PieChartSectionData(
                  value: e.time.ceilToDouble(),
                  color: Color.fromRGBO(
                    Random().nextInt(256), // red component
                    Random().nextInt(256), // green component
                    Random().nextInt(256), // blue component
                    1.0, // opacity
                  ),
                  title: e.time.toString(),
                  radius: 35,
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
/*
Widget pie(BuildContext context) {
  Map<String, double> dataMap = {
    'Flutter': 5,
    'React': 3,
    'Angular': 2,
    'Vue': 2,
  };

  return PieChart(
    dataMap: dataMap,
    chartType: ChartType.disc,
    animationDuration: Duration(milliseconds: 800),
    chartRadius: MediaQuery.of(context).size.width / 2,
    colorList: [Colors.blue, Colors.green, Colors.red, Colors.yellow],
  );
}
*/
