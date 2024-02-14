import 'dart:convert';

import 'package:routines_app/app/domain/entities/User.dart' as UserInfo;
import 'package:routines_app/app/domain/entities/user.dart';
import 'package:routines_app/app/services/local_storage/local_storage_service.dart';

import '../../domain/entities/credential.dart';
import '../../domain/entities/return_data.dart';
import '../../domain/queries/user_query.dart';
import '../http/http_error.dart';
import '../http/http_service.dart';
import 'i_login_service.dart';

class LoginService implements ILoginService {
  static final LoginService _instance = LoginService._();

  static LoginService get instance => _instance;

  LoginService._();

  @override
  Future<ReturnData> login(Credential credential) async {
    try {
      final response = await HttpService.instance.postWithParams('/login',
          params: {
            'login': credential.login,
            'password': credential.password,
          },
          data: credential.toJson());
      await LocalStorageService.instance.saveToken(response.data['token']);
      final user = await HttpService.instance.graphQL(data: infoUser(response.data['token']));
      await LocalStorageService.instance.saveUser(UserInfo.User.fromMapNoSensitive(user.data['data']['info']));
      return ReturnData(
        data: response.data,
        statusCode: 200,
      );
    } on HttpError catch (error) {
      return ReturnData(
        message: error.message,
        statusCode: error.statusCode,
      );
    }
  }

  @override
  Future<ReturnData> signup(User user) async {
    try {
      final response = await HttpService.instance.post('/users',
          data: user.toJson());
      return ReturnData(
        data: response.data,
        statusCode: 200,
      );
    } on HttpError catch (error) {
      return ReturnData(
        message: error.message,
        statusCode: error.statusCode,
      );
    }
  }

  void logout() async {
    await LocalStorageService.instance.removeToken();
  }
}
