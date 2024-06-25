import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/theme/app_theme.dart';
import 'package:routines_app/app/pages/home/home_page.dart';
import 'package:routines_app/app/routes/app_routes.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FeatureDiscovery(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: AppRoutes.onGenerateRoute,
        navigatorKey: Navigation.navigatorKey,
        theme: AppTheme.light(),
        themeMode: ThemeMode.system,
        home: FeatureDiscovery.withProvider(
          persistenceProvider: const NoPersistenceProvider(),
          child: HomePage(),
        ),
      ),
    );
  }
}
