import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/clock_tick_message.dart';
import 'package:mgo_client/tcp/models/player.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/stone.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';

class RoomTimerNotifier with ChangeNotifier {
  late BuildContext _context;

  late Room _room;
  Room get room => _room;

  late String _selfColor = 'X';
  String get selfColor => _selfColor;

  String _waittingMoveColor = 'B';

  String _blackName = 'xxxx';
  String get blackName => _blackName;
  String _whiteName = 'xxxx';
  String get whiteName => _whiteName;

  Timer? _timer;
  bool _disposed = false;
  PushMessageListener? _pushMessageListener;

  // 剩余时间
  late TimerText _blackTimeText;
  late TimerText _whiteTimeText;
  String get blackTimeStr => _blackTimeText.text;
  String get whiteTimeStr => _whiteTimeText.text;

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

    _blackTimeText = TimerText(
      preTime: room.preTime,
      readSecondCount: room.readSecondCount,
      moveTime: room.moveTime,
    );

    _whiteTimeText = TimerText(
      preTime: room.preTime,
      readSecondCount: room.readSecondCount,
      moveTime: room.moveTime,
    );

    _pushMessageListener = PushMessageListener(
      onMove: (moveData) {
        if (moveData.room_id == room.id) {
          Stone stone = moveData.stone;
          if (stone.color == 'B') {
            _waittingMoveColor = 'W';
          } else if (stone.color == 'W') {
            _waittingMoveColor = 'B';
          } else {
            _waittingMoveColor = 'X';
          }
        }
      },

      onMoveTimeout: (data) {
        if (data.room_id == room.id) {
          stopTimer();
        }
      },

      onClockTick: (data) {
        if (data.room_id == room.id) {
          syncTimer(data);
        }
      },
    );
    TCPService().getServerPushHandler().addMessageListener(
      _pushMessageListener!,
    );

    notifyListeners();
    // startTimer();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    TCPService().getServerPushHandler().removeMessageListener(
      _pushMessageListener!,
    );
    super.dispose();
  }

  void syncTimer(ClockTickMessage data) {
    _blackTimeText.preTime = data.b_clock.preTime;
    _blackTimeText.readSecondCount = data.b_clock.readSecondCount;
    _blackTimeText.moveTime = data.b_clock.moveTime;

    _whiteTimeText.preTime = data.w_clock.preTime;
    _whiteTimeText.readSecondCount = data.w_clock.readSecondCount;
    _whiteTimeText.moveTime = data.w_clock.moveTime;

    notifyListeners();
  }

  void updateTimer() {
    if (_waittingMoveColor == 'B') {
      _blackTimeText.subOneSecond();
    } else if (_waittingMoveColor == 'W') {
      _whiteTimeText.subOneSecond();
    }
    notifyListeners();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      updateTimer();
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }
}

class TimerText {
  int preTime; // unit: second
  int readSecondCount; // unit: 3次
  int moveTime; // unit: second

  TimerText({
    required this.preTime,
    required this.readSecondCount,
    required this.moveTime,
  });

  String get _moveTimeText {
    int minute = moveTime ~/ 60;
    int second = moveTime % 60;
    return '$minute:${second < 10 ? '0$second' : second}';
  }

  String get _preTimeText {
    int minute = preTime ~/ 60;
    int second = preTime % 60;
    return '$minute:${second < 10 ? '0$second' : second}';
  }

  String get text {
    if (readSecondCount == 0) {
      return _moveTimeText;
    } else {
      return '$readSecondCount次 $_preTimeText';
    }
  }

  int subOneSecond() {
    if (preTime > 0) {
      preTime--;
      return 0;
    }

    if (moveTime > 0) {
      moveTime--;
      return 0;
    }

    if (readSecondCount > 0) {
      readSecondCount--;
      moveTime = 59;
      return 0;
    }

    return 1;
  }
}
