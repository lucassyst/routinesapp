import 'package:routines_app/app/services/local_storage/local_storage_service.dart';

import '../../../domain/mixins/controller.dart';
import '../../../services/navigation/navigation.dart';

class SplashController with Controller {
  const SplashController();

  @override
  void init() async {
    final token = await LocalStorageService.instance.getToken();
    if (token == null) {
      navigateToLogin();
      return;
    }
    navigateToHome();

  }

  @override
  void dispose() {}

  void navigateToLogin() {
    Navigation.pushReplacement('/login');
  }

  void navigateToHome() {
    Navigation.pushReplacement('/home');
  }
}
