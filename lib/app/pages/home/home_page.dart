import 'package:flutter/material.dart';
import 'package:routines_app/app/services/login/login_service.dart';

import '../../services/navigation/navigation.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: const Center(
        child: Text('Home Page'),
      ),
    );
  }
}
