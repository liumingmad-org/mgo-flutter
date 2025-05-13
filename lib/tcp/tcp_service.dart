import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:mgo_client/tcp/mgo_client.dart';
import 'package:mgo_client/tcp/models/chat_message.dart';
import 'package:mgo_client/tcp/models/chat_message_request.dart';
import 'package:mgo_client/tcp/models/enter_room_request.dart';
import 'package:mgo_client/tcp/models/exit_room_request.dart';
import 'package:mgo_client/tcp/models/game_match_request.dart';
import 'package:mgo_client/tcp/models/game_match_response.dart';
import 'package:mgo_client/tcp/models/gave_up_request.dart';
import 'package:mgo_client/tcp/models/get_chat_messages_request.dart';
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
    _client = MgoClient(host: Global.getHost(), port: 9001);
    _client.setOnConnectedListener(() => doSignIn());
  }

  ServerPushHandler getServerPushHandler() {
    return _client.getServerPushHandler();
  }

  bool isConnected() {
    return _client.isConnected();
  }

  Future<bool> init() async {
    return await _client.connect();
  }

  void uninit() {
    _client.close();
  }

  Future<bool> doSignIn() async {
    if (Global.token.isEmpty && Global.tcpToken.isEmpty) {
      return false;
    }

    TCPResponse<SignInResponse> response = await TCPService().signIn(
      TCPRequest<SignInResquest>(
        action: 'sign_in',
        data: SignInResquest(
          token: Global.token,
          tcpToken: Global.tcpToken, // 服务器优先检查这个, 如果没有，再检查http的token
        ),
      ),
    );

    // save tcp token
    if (response.code != 200) {
      return false;
    }

    LocalStorage.saveTCPToken(response.data!.token);
    return true;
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
  Future<TCPResponse> exitRoom(TCPRequest<ExitRoomRequest> request) async {
    Completer<TCPResponse> completer = Completer();
    _client.send('exit_room', jsonEncode(request), (json) {
      TCPResponse response = TCPResponse.fromJson(json, null);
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
      TCPResponse<Room> response = TCPResponse<Room>.fromJson(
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
  Future<TCPResponse> postMove(TCPRequest<MoveRequest> request) async {
    Completer<TCPResponse> completer = Completer();
    _client.send('move', jsonEncode(request), (json) {
      TCPResponse response = TCPResponse.fromJson(json, null);
      completer.complete(response);
    });
    return await completer.future;
  }

  // 认输
  Future<TCPResponse> postGaveUp(TCPRequest<GaveUpRequest> request) async {
    Completer<TCPResponse> completer = Completer();
    _client.send('gave_up', jsonEncode(request), (json) {
      TCPResponse response = TCPResponse.fromJson(json, null);
      completer.complete(response);
    });
    return await completer.future;
  }

  // send message
  Future<TCPResponse> sendMessage(TCPRequest<ChatMessageRequest> request) async {
    Completer<TCPResponse> completer = Completer();
    _client.send('chat', jsonEncode(request), (json) {
      TCPResponse response = TCPResponse.fromJson(json, null);
      completer.complete(response);
    });
    return await completer.future;
  }

  // 获取聊天列表
  Future<TCPResponse<List<ChatMessage>>> getChatList(
    TCPRequest<GetChatMessagesRequest> request,
  ) async {
    Completer<TCPResponse<List<ChatMessage>>> completer = Completer();
    _client.send('get_chat_list', jsonEncode(request), (json) {
      TCPResponse<List<ChatMessage>> response = TCPResponse.fromJson(json, (
        list,
      ) {
        if (list is List) {
          return list
              .map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        return [];
      });
      completer.complete(response);
    });
    return await completer.future;
  }
}
