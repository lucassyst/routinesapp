import 'package:routines_app/app/di/service_locator.dart';
import 'package:routines_app/app/pages/splash/controller/splash_controller.dart';

import '../pages/login/controller/login_controller.dart';

class Injection {
  static Future<void> setupLocator() async {
    ServiceLocator()
        .registerLazySingleton<LoginController>(() => LoginController());
    ServiceLocator().registerLazySingleton<SplashController>(
        () => const SplashController());
  }
}
