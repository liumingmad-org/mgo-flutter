import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:mgo_client/tcp/mgo_client.dart';
import 'package:mgo_client/tcp/models/enter_room_request.dart';
import 'package:mgo_client/tcp/models/exit_room_request.dart';
import 'package:mgo_client/tcp/models/game_match_request.dart';
import 'package:mgo_client/tcp/models/game_match_response.dart';
import 'package:mgo_client/tcp/models/get_room_info_resquest.dart';
import 'package:mgo_client/tcp/models/move_request.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/sign_in_response.dart';
import 'package:mgo_client/tcp/models/sign_in_resquest.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/models/tcp_response.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/utils/shared_preferences.dart';

class TCPService {
  static final TCPService _instance = TCPService._internal();
  late MgoClient _client;

  factory TCPService() => _instance;

  TCPService._internal() {
    _client = MgoClient();
  }

  ServerPushHandler getServerPushHandler() {
    return _client.getServerPushHandler();
  }

  Future init() async {
    if (_client.isConnected()) return;

    await _client
        .connect(Global.getHost(), 9001)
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
          // save tcp token
          LocalStorage.saveTCPToken(response.data!.token);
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

  // 登出

  // 进入room
  // enter_room
  Future<TCPResponse<Room>> enterRoom(
    TCPRequest<EnterRoomRequest> request,
  ) async {
    Completer<TCPResponse<Room>> completer = Completer();
    _client.send('enter_room', jsonEncode(request), (json) {
      TCPResponse<Room> response = TCPResponse<Room>.fromJson(
        json,
        (json) => Room.fromJson(json),
      );
      completer.complete(response);
    });
    return await completer.future;
  }

  // 退出room
  // exit_room
  Future<TCPResponse> exitRoom(
    TCPRequest<ExitRoomRequest> request,
  ) async {
    Completer<TCPResponse> completer = Completer();
    _client.send('exit_room', jsonEncode(request), (json) {
      TCPResponse response = TCPResponse.fromJson(
        json,
        null
      );
      completer.complete(response);
    });
    return await completer.future;
  }

  // get_room_list
  Future<TCPResponse<List<Room>>> getRoomList(TCPRequest request) async {
    Completer<TCPResponse<List<Room>>> completer = Completer();
    _client.send('get_room_list', jsonEncode(request), (json) {
      TCPResponse<List<Room>> response = TCPResponse.fromJson(json, (list) {
        if (list is List) {
          return list
              .map((e) => Room.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        return [];
      });
      completer.complete(response);
    });
    return await completer.future;
  }

  Future<TCPResponse<Room>> getRoomInfo(
    TCPRequest<GetRoomInfoResquest> request,
  ) async {
    Completer<TCPResponse<Room>> completer = Completer();
    _client.send('get_room_info', jsonEncode(request), (json) {
      TCPResponse<Room> response =
          TCPResponse<Room>.fromJson(
            json,
            (json) => Room.fromJson(json),
          );
      completer.complete(response);
    });
    return await completer.future;
  }

  Future<TCPResponse<GameMatchResponse>> sendGameMatch(
    TCPRequest<GameMatchRequest> request,
  ) async {
    Completer<TCPResponse<GameMatchResponse>> completer = Completer();
    _client.send('match_player', jsonEncode(request), (json) {
      TCPResponse<GameMatchResponse> response =
          TCPResponse<GameMatchResponse>.fromJson(
            json,
            (json) => GameMatchResponse.fromJson(json),
          );
      completer.complete(response);
    });
    return await completer.future;
  }

  // 落子
   Future<TCPResponse> postMove(
    TCPRequest<MoveRequest> request,
  ) async {
    Completer<TCPResponse> completer = Completer();
    _client.send('move', jsonEncode(request), (json) {
      TCPResponse response = TCPResponse.fromJson(json, null);
      completer.complete(response);
    });
    return await completer.future;
  } 

  // 认输
   Future<TCPResponse> gaveUp(
    TCPRequest<MoveRequest> request,
  ) async {
    Completer<TCPResponse> completer = Completer();
    _client.send('move', jsonEncode(request), (json) {
      TCPResponse response = TCPResponse.fromJson(json, null);
      completer.complete(response);
    });
    return await completer.future;
  } 
}
