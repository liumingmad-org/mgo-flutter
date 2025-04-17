import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/player.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';

class RoomTimerNotifier with ChangeNotifier {
  late BuildContext _context;

  late Room _data;
  Room get data => _data;

  String _selfColor = 'X';

  Timer? _timer;

  // 黑棋剩余时间
  int _blackTime = 0;

  // 白棋剩余时间
  int _whiteTime = 0;

  int get blackTime => _blackTime;

  int get whiteTime => _whiteTime;

  void setBlackTime(int time) {
    _blackTime = time;
    notifyListeners();
  }

  void setWhiteTime(int time) {
    _whiteTime = time;
    notifyListeners();
  }

  RoomTimerNotifier();

  void init(BuildContext context, Room room) {
    _context = context;
    _data = room;
    // _selfColor = room.players.firstWhere((player) => player.id == Global.myInfo!.id, orElse: () => Player()).color;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
    //   ServerPushHandler handler = TCPService().getServerPushHandler();
    //   if (handler.getClientState() == ServerPushHandler.CLIENT_STATE_WAITTING_MOVE_SELF) {
    //     if (_selfColor == 'B') {
    //       setBlackTime(_blackTime - 1);
    //     } else {
    //       setWhiteTime(_whiteTime - 1);
    //     }
    //   } else if (handler.getClientState() == ServerPushHandler.CLIENT_STATE_WAITTING_MOVE_OPPONENT) {
    //     if (_selfColor == 'B') {
    //       setWhiteTime(_whiteTime - 1);
    //     } else {
    //       setBlackTime(_blackTime - 1);
    //     }
    //   }
    });
  }

  Player getPlayer(String color) {
    for (Player player in data.players) {
      if (player.color == color) {
        return player;
      }
    }
    throw Exception('player not found');
  }
}