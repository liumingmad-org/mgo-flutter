import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:mgo_client/tcp/mgo_client.dart';
import 'package:mgo_client/tcp/models/sign_in_response.dart';
import 'package:mgo_client/tcp/models/sign_in_resquest.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/models/tcp_response.dart';
import 'package:mgo_client/utils/Global.dart';

class TCPService {
  static final TCPService _instance = TCPService._internal();
  late MgoClient _client;

  factory TCPService() => _instance;

  TCPService._internal() {
    _client = MgoClient();
  }

  Future init() async {
    if (_client.isConnected()) return;

    await _client.connect('127.0.0.1', 9001)
        .then((success) {
          log("connect: $success");
        })
        .then((success) {
          return TCPService().signIn(
            TCPRequest<SignInResquest>(
              action: 'sign_in',
              data: SignInResquest(token: Global.token),
            ),
          );
        })
        .then((response) {
          log("tcp_service sign_in response=${response.message}");
        });
  }

  // 登录, 使用http服务的token，交换tcp服务的token
  Future<TCPResponse<SignInResponse>> signIn(
    TCPRequest<SignInResquest> request,
  ) async {
    Completer<TCPResponse<SignInResponse>> completer = Completer();
    _client.send('sign_in', jsonEncode(request), (json) {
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
