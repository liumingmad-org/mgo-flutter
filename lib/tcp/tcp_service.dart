import 'dart:async';

import 'package:mgo_client/tcp/mgo_client.dart';
import 'package:mgo_client/tcp/models/sign_in_response.dart';
import 'package:mgo_client/tcp/models/tcp_response.dart';

class TCPService {
  static final TCPService _instance = TCPService._internal();
  late MgoClient _client;
 
  factory TCPService() => _instance;

  TCPService._internal() {
    _client = MgoClient();
  }


  // 登录, 使用http服务的token，交换tcp服务的token
  Future<TCPResponse<SignInResponse>> signIn(String token) async {
    Completer<TCPResponse<SignInResponse>> completer = Completer();
    _client.send("sign_in", token, (json) {
      TCPResponse<SignInResponse> response =
          TCPResponse<SignInResponse>.fromJson(
            json,
            (json) => SignInResponse.fromJson(json),
          );
      completer.complete(response);
    });
    return await completer.future;
  }
}
