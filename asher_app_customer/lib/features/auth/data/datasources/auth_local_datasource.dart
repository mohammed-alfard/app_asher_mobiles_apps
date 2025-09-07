
import 'package:asher_app_customer/core/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDatasource {
 // String? getDeviceToken();
  Future<bool> saveUserToken(String token);
  Future<bool> deleteUserToken();
  String? getUserToken();
  Future<bool> saveUser(String userData);
  String? getUser();
  Future<bool> deleteUser();
}


class AuthLocalDatasourceImpl implements AuthLocalDatasource {
 // final AppConfigData _appConfigData;
  final SharedPreferences _prefs;

  const AuthLocalDatasourceImpl(this._prefs);

  // @override
  // String? getDeviceToken() => _appConfigData.deviceToken;

  @override
  Future<bool> saveUserToken(String token) async =>
      await _prefs.setString(Constants.tokenKey, token);

  @override
  String? getUserToken() => _prefs.getString(Constants.tokenKey);

  @override
  String? getUser() {
    return _prefs.getString(Constants.userKey);
  }

  @override
  Future<bool> saveUser(String userJson) async {
    return await _prefs.setString(Constants.userKey, userJson);
  }

  @override
  Future<bool> deleteUser() async {
    return await _prefs.remove(Constants.userKey);
  }

  @override
  Future<bool> deleteUserToken() async {
    return await _prefs.remove(Constants.tokenKey);
  }
}
