import 'dart:convert';
import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mgo_client/bean/user_info.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Future<void> clearSharedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // 清空全部数据
  }

  static Future<void> saveMyInfo(MyInfo myInfo) async {
    final json = jsonEncode(myInfo.toJson());
    log('saveMyInfo=$json');
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("my_info", json);
    Global.myInfo = myInfo;
  }

  static Future<MyInfo?> getMyInfo() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString('my_info') ?? '';
    log('getMyInfo=$json');
    if (json.isEmpty) {
      return null;
    }
    Global.myInfo = MyInfo.fromJson(jsonDecode(json));
    return Global.myInfo;
  }

  // 保存 Token
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_token', token);

    if (token.isNotEmpty) {
      Global.token = token;
    }
  }

  // 读取 Token
  static Future<String> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_token') ?? '';
  }

  // 删除 Token（退出登录）
  static Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    if (await prefs.remove('user_token')) {
      Global.token = '';
    }
  }

    // 保存 Token
  static Future<void> saveTCPToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('game_server_token', token);

    if (token.isNotEmpty) {
      Global.tcpToken = token;
    }
  }

    // 读取 Token
  static Future<String> getTCPToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('game_server_token') ?? '';
  }

  // 删除 Token（退出登录）
  static Future<void> deleteTCPToken() async {
    final prefs = await SharedPreferences.getInstance();
    if (await prefs.remove('game_server_token')) {
      Global.token = '';
    }
  }

  final _storage = FlutterSecureStorage();

  // 保存加密 Token
  Future<void> saveSecureToken(String token) async {
    await _storage.write(key: 'user_token', value: token);
  }

  // 读取加密 Token
  Future<String?> getSecureToken() async {
    return await _storage.read(key: 'user_token');
  }
}
