import 'dart:io';

import 'package:mgo_client/bean/user_info.dart';
import 'package:mgo_client/utils/shared_preferences.dart';

class Global {
  static MyInfo? myInfo;
  static String token = '';
  static String tcpToken = '';

  static void init() {
    LocalStorage.getMyInfo().then((value) {
      myInfo = value;
    });

    LocalStorage.getToken().then((value) {
      token = value ?? '';
    });

    LocalStorage.getTCPToken().then((value) {
      tcpToken = value ?? '';
    });
  }

  static bool isLogin() {
    return token.isNotEmpty;
  }

  static bool isTCPLogin() {
    return tcpToken.isNotEmpty;
  }

  static String getHost() {
    if (Platform.isMacOS) {
      return '127.0.0.1';
    } else if (Platform.isAndroid) {
      return '10.0.2.2';
    }
    return '127.0.0.1';
  }
}
