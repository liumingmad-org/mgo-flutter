


import 'dart:developer' as developer;

import 'package:mgo_client/tcp/models/push_message.dart';
import 'package:mgo_client/tcp/models/start_game_message.dart';

class PushMessageListener {
  final void Function(PushMessage<StartGameData>)? onStartGame;

  PushMessageListener({this.onStartGame});
}

class ServerPushHandler {
  // 客户端状态机
  // 空闲
  static const int CLIENT_STATE_IDLE =            0;
  // 等待匹配对手
  static const int CLIENT_STATE_WAITTING_MATCH =  1;
  // 等待己方落子
  static const int CLIENT_STATE_WAITTING_MOVE_SELF =   2;
  // 等待对方落子
  static const int CLIENT_STATE_WAITTING_MOVE_OPPONENT =   3;

  int _clientState = CLIENT_STATE_IDLE;
  void updateClientState(int state) {
    _clientState = state;
  }

  int getClientState() {
    return _clientState;
  }

  PushMessageListener? _messageListener;
  void addMessageListener(PushMessageListener listener) {
    _messageListener = listener;
  }

  void run(dynamic json) {

    switch (_clientState) {
      case CLIENT_STATE_IDLE:
        break;

      case CLIENT_STATE_WAITTING_MATCH:
        PushMessage<StartGameData> pmsg = PushMessage.fromJson(
          json,
          (dynamic j) => StartGameData.fromJson(j),
        );
        if (pmsg.action == 'start_game') {
          _messageListener?.onStartGame?.call(pmsg);
        }
        break;

      case CLIENT_STATE_WAITTING_MOVE_SELF:
        break;

      case CLIENT_STATE_WAITTING_MOVE_OPPONENT:
        break;
    }
  }


}

