import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static SharedPreferences? sharedPreferences;

  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }
 static Future<bool> putData({
    required String key,
    required bool value,
  }) async {
    return await sharedPreferences!.setBool(key, value);
  }

  static dynamic getData({
    required String key,
  }) {
    return sharedPreferences!.get(key);
  }

  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (value is int) {
      return await sharedPreferences!.setInt(key, value);
    } else if (value is String) {
      return await sharedPreferences!.setString(key, value);
    } else if (value is bool) {
      return await sharedPreferences!.setBool(key, value);
    }
    return await sharedPreferences!.setDouble(key, value);
  }

  static Future<bool?> putObjectList(String key, List<dynamic> list) async {
    if (sharedPreferences == null) return null;
    List<String>? dataList = list.map((value) {
      return json.encode(value);
    }).toList();
    return sharedPreferences!.setStringList(key, dataList);
  }

  static List<T>? getObjList<T>(String key, T Function(Map v) f,
      {List<T> defValue = const []}) {
    if (sharedPreferences == null) return null;
    List<Map>? dataList = getObjectList(key);
    List<T>? list = dataList!.map((value) {
      return f(value);
    }).toList();
    return list;
  }

  static List<Map>? getObjectList(String key) {
    if (sharedPreferences == null) return null;
    List<String>? dataList = sharedPreferences!.getStringList(key);
    return dataList?.map((value) {
      Map dataMap = json.decode(value);
      return dataMap;
    }).toList();
  }
}
