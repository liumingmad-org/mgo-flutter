import 'dart:developer' as developer;

import 'package:mgo_client/tcp/models/chat_message.dart';
import 'package:mgo_client/tcp/models/clock_tick_message.dart';
import 'package:mgo_client/tcp/models/move_message.dart';
import 'package:mgo_client/tcp/models/move_timeout_message.dart';
import 'package:mgo_client/tcp/models/push_message.dart';
import 'package:mgo_client/tcp/models/start_game_message.dart';

class PushMessageListener {
  // 匹配到对手，开始游戏
  final void Function(StartGameData)? onStartGame;

  // room内有人落子
  final void Function(MoveData)? onMove;

  // room内有人发信息
  final void Function(ChatMessage)? onChat;

  // room内落子超时
  final void Function(MoveTimeoutMessage)? onMoveTimeout;

  // room内时钟走动 
  final void Function(ClockTickMessage)? onClockTick;

  PushMessageListener({
    this.onStartGame,
    this.onMove,
    this.onMoveTimeout,
    this.onClockTick,
    this.onChat,
    });
}

class ServerPushHandler {
  List<PushMessageListener> _messageListeners = [];
  void addMessageListener(PushMessageListener listener) {
    _messageListeners.add(listener);
  }

  void removeMessageListener(PushMessageListener? listener) {
    if (listener == null) return;
    _messageListeners.remove(listener);
  }

  void run(dynamic json) {
    PushMessage<Map<String, dynamic>> pmsg = PushMessage.fromJson(json, null);
    developer.log("server push: ${pmsg.action}");

    for (PushMessageListener listener in _messageListeners) {
      if (pmsg.action == 'start_game') {
        StartGameData data = StartGameData.fromJson(pmsg.data!);
        listener.onStartGame?.call(data);

      } else if (pmsg.action == 'move') {
        MoveData data = MoveData.fromJson(pmsg.data!);
        listener.onMove?.call(data);

      } else if (pmsg.action == 'chat_message') {
        ChatMessage data = ChatMessage.fromJson(pmsg.data!);
        listener.onChat?.call(data);

      } else if (pmsg.action == 'move_timeout') {
        MoveTimeoutMessage data = MoveTimeoutMessage.fromJson(pmsg.data!);
        listener.onMoveTimeout?.call(data);

      } else if (pmsg.action == 'clock_tick') {
        ClockTickMessage data = ClockTickMessage.fromJson(pmsg.data!);
        listener.onClockTick?.call(data);
      }
    }
  }
}
