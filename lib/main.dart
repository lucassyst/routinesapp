import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/app.dart';
import 'app/configuration/run/development_configuration.dart';
import 'app/configuration/run/production_configuration.dart';
import 'app/configuration/run/stage_configuration.dart';
import 'app/di/injection.dart';

//Future<void> appInit() async {
//  AppHelper(connectivityService: ConnectivityPlusService());
//}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  await Injection.setupLocator();
  //await appInit();
  const appEnv = String.fromEnvironment('APP_ENV', defaultValue: 'dev');
  log('APP_ENV: $appEnv');
  switch (appEnv) {
    case 'stage':
      StageConfiguration();
      break;
    case 'dev':
      DevelopmentConfiguration();
      break;
    default:
      ProductionConfiguration();
  }
  runApp(const App());
}
