import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/player.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';

class RoomTimerNotifier with ChangeNotifier {
  late BuildContext _context;

  late Room _room;
  Room get room => _room;

  late String _selfColor = 'X';
  String get selfColor => _selfColor;

  String _blackName = 'xxxx';
  String get blackName => _blackName;
  String _whiteName = 'xxxx';
  String get whiteName => _whiteName;

  Timer? _timer;

  // 剩余时间
  int _blackTime = 0;
  int _whiteTime = 0;
  String _blackTimeText = '01:00';
  String get blackTimeText => _blackTimeText;
  String _whiteTimeText = '01:00';
  String get whiteTimeText => _whiteTimeText;

  RoomTimerNotifier(BuildContext context, Room room) {
    init(context, room);
  }

  void init(BuildContext context, Room room) {
    _context = context;
    _room = room;

    for (Player player in room.players) {
      if (player.id == Global.myInfo!.id.toString()) {
        _selfColor = player.color;
        break;
      }
    }

    for (Player player in room.players) {
      if (player.color == 'B') {
        _blackName = player.name;
      } else if (player.color == 'W') {
        _whiteName = player.name;
      }
    }

    notifyListeners();

    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_selfColor == 'B') {
        _blackTime--;
      } else if (_selfColor == 'W') {
        _whiteTime--;
      }

      // time to text
      _blackTimeText = "01:00";
      _blackTimeText = "02:00";

      notifyListeners();
    });
  }

  String genTimeText(int time) {
    if (_blackTime < 0) {
      return '00:00';
    }
    int minute = _blackTime ~/ 60;
    int second = _blackTime % 60;
    return '$minute:${second < 10 ? '0$second' : second}';
  }
}
