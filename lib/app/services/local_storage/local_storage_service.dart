import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/User.dart';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._();

  static LocalStorageService get instance => _instance;

  LocalStorageService._();

  Future<SharedPreferences> getInstanceOfSharedPreferences() async =>
      await SharedPreferences.getInstance();

  Future<bool> removeKey(String key) async {
    final preferenceInstance = await getInstanceOfSharedPreferences();

    final hasKey = preferenceInstance.containsKey(key);
    if (!hasKey) {
      return false;
    }
    return await preferenceInstance.remove(key);
  }

  Future<bool> save(String key, dynamic value) async {
    final preferenceInstance = await getInstanceOfSharedPreferences();
    if (value is String) {
      await preferenceInstance.setString(key, value);
      return true;
    }
    if (value is int) {
      await preferenceInstance.setInt(key, value);
      return true;
    }
    if (value is bool) {
      await preferenceInstance.setBool(key, value);
      return true;
    }
    if (value is double) {
      await preferenceInstance.setDouble(key, value);
      return true;
    }
    if (value is List<String>) {
      await preferenceInstance.setStringList(key, value);
      return true;
    }
    if (value is DateTime) {
      await preferenceInstance.setString(key, value.toIso8601String());
      return true;
    }
    throw Exception('Type not found');
  }

  Future get(String key) {
    final preferenceInstance = getInstanceOfSharedPreferences();
    return preferenceInstance.then((value) => value.get(key));
  }

  Future<String?> getToken() async {
    final preferenceInstance = await getInstanceOfSharedPreferences();
    final response = preferenceInstance.getString(
      '@routines_token',
    );
    if (response == null || response.isEmpty) {
      return null;
    }
    return response;
  }

  Future<bool> saveUser(User user) async {
    try {
      final preferenceInstance = await getInstanceOfSharedPreferences();
      final result = await preferenceInstance.setString(
        '@routines_user',
        user.toJsonNoSensitive(),
      );
      return result;
    } catch (error) {
      return false;
    }
  }

  Future<User?> getUser() async {
    final preferenceInstance = await getInstanceOfSharedPreferences();
    final response = preferenceInstance.getString(
      '@routines_user',
    );
    if (response == null || response.isEmpty) {
      return null;
    }
    return User.fromJsonNoSensitive(response);
  }

  Future<bool> saveToken(String token) async {
    try {
      final preferenceInstance = await getInstanceOfSharedPreferences();
      final result = await preferenceInstance.setString(
        '@routines_token',
        token,
      );
      return result;
    } catch (error) {
      return false;
    }
  }

  Future<bool> removeKeys() async {
    try {
      final preferenceInstance = await getInstanceOfSharedPreferences();
      final resultT = await preferenceInstance.remove(
        '@routines_token',
      );
      final resultU = await preferenceInstance.remove(
        '@routines_user',
      );
      return resultT && resultU;
    } catch (error) {
      return false;
    }
  }

  Future<bool> removeToken() async {
    try {
      final preferenceInstance = await getInstanceOfSharedPreferences();
      final result = await preferenceInstance.remove(
        '@routines_token',
      );
      return result;
    } catch (error) {
      return false;
    }
  }
}
