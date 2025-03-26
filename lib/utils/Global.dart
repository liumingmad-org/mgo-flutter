import 'package:mgo_client/utils/shared_preferences.dart';

class Global {
  static String token = '';

  static void init() {
    LocalStorage.getToken().then((value) {
      token = value ?? '';
    });
  }

  static bool isLogin() {
    return token.isNotEmpty;
  }
}
