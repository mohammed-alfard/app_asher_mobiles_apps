import 'dart:convert';

import 'package:asher_app_customer/core/config/app_config.dart';
import 'package:asher_app_customer/core/constants.dart';
import 'package:asher_app_customer/core/user_data/models/app_user_token_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class UserLocalDatasource {
  String? getDeviceToken();
  Future<bool> saveUserToken(String token);
  Future<bool> deleteUserToken();
  AppUserTokenModel? getUserToken();
  Future<bool> saveUser(String userData);
  String? getUser();
  bool tokenExists();
  Future<bool> deleteUser();
}

class UserLocalDatasourceImpl implements UserLocalDatasource {
  final AppConfig _appConfigData;
  final SharedPreferences _prefs;

  const UserLocalDatasourceImpl(this._appConfigData, this._prefs);

  @override
  String? getDeviceToken() => _appConfigData.deviceToken;

  @override
  Future<bool> saveUserToken(String token) async =>
      await _prefs.setString(Constants.tokenKey, token);

  @override
  AppUserTokenModel? getUserToken() {
    try {
      final savedTokenJson = _prefs.getString(Constants.tokenKey);

      // Return null if no token exists
      if (savedTokenJson == null || savedTokenJson.isEmpty) {
        return null;
      }

      // Decode JSON
      final Map<String, dynamic> savedTokenMap = json.decode(savedTokenJson);

      // Convert to model
      return AppUserTokenModel.fromJson(savedTokenMap);
    } on FormatException catch (_) {
      // Handle malformed JSON
      _prefs.remove(Constants.tokenKey); // Clean up invalid token
      return null;
    } catch (e) {
      // Catch any other unexpected errors

      return null;
    }
  }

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

  @override
  bool tokenExists() {
    return _prefs.getString(Constants.tokenKey) != null;
  }
}
