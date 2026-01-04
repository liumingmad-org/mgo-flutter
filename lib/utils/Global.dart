import 'dart:io';

import 'package:mgo_client/bean/user_info.dart';
import 'package:mgo_client/tcp/JWTParser.dart';
import 'package:mgo_client/utils/platform_utils.dart';
import 'package:mgo_client/utils/shared_preferences.dart';

class Global {
  static MyInfo? myInfo;
  static String token = '';
  static String tcpToken = '';

  static void init() async {
    myInfo = await LocalStorage.getMyInfo();

    token = await LocalStorage.getToken();
    if (Global.isTokenExpired(token)) {
      token = '';
    }

    tcpToken = await LocalStorage.getTCPToken();
    if (Global.isTokenExpired(tcpToken)) {
      tcpToken = '';
    }

  }

  static bool isTokenExpired(String token) {
    JwtToken? jwtToken = JWTParser.parse(token);
    if (jwtToken == null) {
      return false;
    }

    // 如果没过期，且过期时间小于 10天，则 refresh_token
    int exp = (jwtToken.payload.exp ?? 0) * 1000;
    int now = DateTime.now().millisecondsSinceEpoch;
    return exp < now;
  }

  static bool isLogin() {
    return token.isNotEmpty;
  }

  static bool isTCPLogin() {
    return tcpToken.isNotEmpty;
  }

  static String getHost() {
    if (getPlatformName() == 'macos') {
      // return '127.0.0.1';
      return '47.120.76.73';
    } else if (getPlatformName() == 'android') {
      return '10.0.2.2';
    }
    return '127.0.0.1';
  }
}
