import 'package:mgo_client/bean/user_info.dart';
import 'package:mgo_client/utils/shared_preferences.dart';

class Global {
  static MyInfo? myInfo;
  static String token = '';

  static void init() {
    LocalStorage.getMyInfo().then((value) {
      myInfo = value;
    });

    LocalStorage.getToken().then((value) {
      token = value ?? '';
    });
  }

  static bool isLogin() {
    return token.isNotEmpty;
  }
}
