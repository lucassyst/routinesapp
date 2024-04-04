import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:routines_app/app/services/login/login_service.dart';

import '../../services/navigation/navigation.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    Map<String, double> dataMap = {
      'Flutter': 5,
      'React': 3,
      'Angular': 2,
      'Vue': 2,
    };

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              LoginService.instance.logout();
              Navigation.pushReplacement('/');
            },
            icon: const Icon(Icons.logout),
          ),
        ],
        title: const Text('Rotinas'),
      ),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            PieChart(
            dataMap: dataMap,
            chartType: ChartType.disc,
            animationDuration: Duration(milliseconds: 800),
            chartRadius: MediaQuery
                .of(context)
                .size
                .width / 2,
            colorList: [Colors.blue, Colors.green, Colors.red, Colors.yellow],
          );
          ElevatedButton(
          onPressed: () {
    Navigation.pushNamed('/task');
    },
      child: Text('Tarefa'),
    ),
    ElevatedButton(
    onPressed: () {
    Navigation.pushNamed('/goal');
    },
    child: Text('Meta'),
    ),
    ],
    ),
    ),
    );
  }
}
