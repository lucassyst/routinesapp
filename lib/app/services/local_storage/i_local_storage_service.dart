import 'package:shared_preferences/shared_preferences.dart';

abstract class ILocalStorageService {
  Future<SharedPreferences> getInstanceOfSharedPreferences();
  Future<bool> removeKey(String key);
  Future<bool> save(String key, dynamic value);
  Future get(String key);
  Future<String?> getToken();
  Future<bool> saveToken(String token);
  Future<bool> removeToken();
}