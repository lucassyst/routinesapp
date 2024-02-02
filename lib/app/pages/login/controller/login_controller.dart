import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/entities/user.dart';
import 'package:routines_app/app/domain/entities/credential.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';

import '../../../services/login/login_service.dart';

class LoginState {
  final bool isLoading;

  const LoginState({
    this.isLoading = false,
  });

  LoginState copyWith({required bool isLoading}) {
    return LoginState(
      isLoading: isLoading,
    );
  }
}

class LoginController extends ValueNotifier<LoginState> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController loginController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();
  final TextEditingController mailController = TextEditingController();
  late Function(String message) showSnackBar;

  LoginController() : super(const LoginState());

  void init(Function(String message) showSnackBar) {
    this.showSnackBar = showSnackBar;
  }

  void login() async {
    value = value.copyWith(isLoading: true);
    final data = await LoginService.instance.login(Credential(
        login: loginController.text, password: passwordController.text));
    value = value.copyWith(isLoading: false);
    if (!data.hasError) {
      resetFields();
      Navigation.pushReplacement('/home');
      return;
    }
    showSnackBar('Login ou senha inválidos');
  }

  void signup() async {
    value = value.copyWith(isLoading: true);
    final data = await LoginService.instance.signup(User(name: nameController.text, email: mailController.text, birthDate: DateTime.timestamp(), login: loginController.text, password: passwordController.text));
    value = value.copyWith(isLoading: false);
    if (!data.hasError) {
      resetFields();
      Navigation.pushReplacement('/login');
      return;
    }
    showSnackBar('Login ou senha inválidos');
  }

  void resetFields() {
    loginController.clear();
    passwordController.clear();
  }
}
