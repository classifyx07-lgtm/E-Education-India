import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../network/model/login/loginmodel.dart';

class PrefManager {
  static  setUserData(LoginModel userDetails) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String user = jsonEncode(userDetails);
    sharedPreferences.setString('user', user);
  }

  static setUserDataLogin(LoginModel userDetails) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String user = jsonEncode(userDetails);
    sharedPreferences.setString('user', user);
  }

  static saveBoolean(String key, bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  static saveStringValue(String key, String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  static Future<String> getStingValue(String key) async {
    SharedPreferences myPrefs = await SharedPreferences.getInstance();
    return myPrefs.getString(key) != null ? myPrefs.getString(key)! : "";
  }

  static clearPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<bool> getBooleanValue(String key) async {
    SharedPreferences myPrefs = await SharedPreferences.getInstance();
    return myPrefs.getBool(key) != null ? myPrefs.getBool(key)! : false;
  }

  static Future<LoginModel> getUserDataLogin() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    Map<String, dynamic> userMap =
        jsonDecode(sharedPreferences.getString('user')!);
    LoginModel user = LoginModel.fromJson(userMap);
    user;
    return user;
  }

  static Future<LoginModel> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    Map<String, dynamic> userMap =
        jsonDecode(sharedPreferences.getString('user')!);
    LoginModel user = LoginModel.fromJson(userMap);
    user.details;
    return user;
  }
}
