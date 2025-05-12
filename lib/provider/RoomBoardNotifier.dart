import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/board.dart';
import 'package:mgo_client/tcp/models/move_request.dart';
import 'package:mgo_client/tcp/models/node.dart';
import 'package:mgo_client/tcp/models/player.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/stone.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/child/ToastUtils.dart';

class RoomBoardNotifier with ChangeNotifier {
  late BuildContext _context;
  late Room _room;
  Room get room => _room;

  late List<List<String>> _board;
  List<List<String>> get board => _board;

  late String _selfColor = 'X';
  String get selfColor => _selfColor;

  String _waittingMoveColor = 'X';

  late Node _rootNode;
  late Node _currNode;

  bool _disposed = false;
  PushMessageListener? _pushMessageListener;

  @override
  void dispose() {
    _disposed = true;
    TCPService().getServerPushHandler().removeMessageListener(_pushMessageListener!);
    super.dispose();
  }

  RoomBoardNotifier(BuildContext context, Room room) {
    init(context, room);
  }

  int _maxDeep = 0;
  // 深度遍历，找到最深的节点，当作当前节点
  int dfs(Node node, int depth) {
    if (node.children.isEmpty){
      return depth;
    }

    for (Node child in node.children) {
      int d = dfs(child, depth + 1);
      if (d > _maxDeep) {
        _maxDeep = d;
        _currNode = child;
      }
    }
    return _maxDeep;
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

    // 遍历棋谱树，找到最深的节点，当作当前节点
    _rootNode = _room.board.tree;
    _currNode = _rootNode;
    int maxDeep = dfs(_rootNode, 0);
    developer.log('_currNode=${_currNode.stone}');
    String color = _currNode.stone.color;
    if (color == 'B') {
      _waittingMoveColor = 'W';
    } else if (color == 'W') {
      _waittingMoveColor = 'B';
    } else if (color == 'T') {
      _waittingMoveColor = 'B';
    } else {
      _waittingMoveColor = 'X';
    }
    developer.log('maxDeep=$maxDeep, _waittingMoveColor=$_waittingMoveColor, _selfColor=$_selfColor');
    _pushMessageListener = PushMessageListener(
        onMove: (moveData) {
          if (moveData.room_id == room.id) {
            updateBoard(moveData.board);

            Stone stone = moveData.stone;
            if (stone.color == 'B') {
              _waittingMoveColor = 'W';
            } else if (stone.color == 'W') {
              _waittingMoveColor = 'B';
            } else {
              _waittingMoveColor = 'X';
            }

            // update _currNode
            dfs(_rootNode, 0);

            developer.log('落子 $stone, _waittingMoveColor:$_waittingMoveColor');
          }
        },

        onMoveTimeout: (data) {
          if (data.room_id == room.id) {
            String msg;
            if (data.player_id == Global.myInfo!.id) {
              msg = "你超时";
            } else {
              msg = "对方超时";
            }
            developer.log(msg);
            ToastUtils.showMacOSToast(_context, msg);
          }
        },
      );

    TCPService().getServerPushHandler().addMessageListener(_pushMessageListener!);

    initBoard();
  }

  void uninit() {}

  void initBoard() {
    int w = _room.board.width;
    int h = _room.board.height;
    _board = List.generate(w, (_) => List.filled(h, '0'));
    updateBoard(_room.board);
  }

  void updateBoard(Board board) {
    int w = board.width;
    int h = board.height;
    String list = board.data;
    for (int x = 0; x < w; x++) {
      for (int y = 0; y < h; y++) {
        _board[x][y] = list[y * w + x];
      }
    }
    notifyListeners();
  }

  void onTapDown(double canvasWidth, double ax, double ay) {
    // 检查是否应该自己落子
    if (_waittingMoveColor != _selfColor) {
      developer.log("please waitting opponent move");
      ToastUtils.showMacOSToast(_context, "请等待对方落子");
      return;
    }

    // 点击的位置转换成棋盘坐标
    double oneWidth = canvasWidth / 18;
    double valx = ax % oneWidth;
    int x = (ax / oneWidth).toInt() + (valx > oneWidth / 2 ? 1 : 0);
    double valy = ay % oneWidth;
    int y = (ay / oneWidth).toInt() + (valy > oneWidth / 2 ? 1 : 0);

    // 通知服务器，落子
    TCPService()
        .postMove(
          TCPRequest<MoveRequest>(
            action: 'move',
            // token: Global.tcpToken,
            data: MoveRequest(
              room_id: _room.id,
              stone: Stone(x: x, y: y, color: _selfColor),
            ),
          ),
        )
        .then((resp) {
          developer.log('move finish ${resp.code}');
        });
  }
}
