import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:routines_app/app/domain/widgets/scaffold/scaffold_widget.dart';
import 'package:routines_app/app/services/login/login_service.dart';

import '../../services/navigation/navigation.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      title: 'Routines',
      withDrawer: true,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            pie(context),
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
