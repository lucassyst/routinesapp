import 'package:flutter/material.dart';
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
