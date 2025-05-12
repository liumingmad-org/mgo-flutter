import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/gave_up_request.dart';
import 'package:mgo_client/tcp/models/node.dart';
import 'package:mgo_client/tcp/models/player.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/stone.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/child/ToastUtils.dart';

class RoomBoardBottomBarNotifier with ChangeNotifier {
  late BuildContext _context;
  late Room _room;
  Room get room => _room;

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
    TCPService().getServerPushHandler().removeMessageListener(
      _pushMessageListener!,
    );
    super.dispose();
  }

  RoomBoardBottomBarNotifier(BuildContext context, Room room) {
    init(context, room);
  }

  int _maxDeep = 0;
  // 深度遍历，找到最深的节点，当作当前节点
  int dfs(Node node, int depth) {
    if (node.children.isEmpty) {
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
    developer.log(
      'maxDeep=$maxDeep, _waittingMoveColor=$_waittingMoveColor, _selfColor=$_selfColor',
    );
    _pushMessageListener = PushMessageListener(
      onMove: (moveData) {
        if (moveData.room_id == room.id) {
          // updateBoard(moveData.board);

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
    );

    TCPService().getServerPushHandler().addMessageListener(
      _pushMessageListener!,
    );

    // initBoard();
  }

  void postGaveUp() {
    TCPService()
        .postGaveUp(
          TCPRequest<GaveUpRequest>(
            action: 'gave_up',
            // token: Global.tcpToken,
            data: GaveUpRequest(room_id: _room.id),
          ),
        )
        .then((resp) {
          developer.log('gave up finish ${resp.code}');
        });
  }

  void onGiveUp() {
    // show dialog
    showDialog(
      context: _context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("认输"),
          content: Text("确定认输吗？"),
          actions: [
            TextButton(
              child: Text("取消"),
              onPressed: () {
                Navigator.of(context).pop(); // 关闭对话框
              },
            ),
            TextButton(
              child: Text("确定"),
              onPressed: () {
                postGaveUp();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void onPointCounting() {
    ToastUtils.showMacOSToast(_context, "on  point counting");
  }

  void onSituation() {
    ToastUtils.showMacOSToast(_context, "on situation");
  }

  void onRegret() {
    ToastUtils.showMacOSToast(_context, "on regret");
  }

  void onPassMove() {
    ToastUtils.showMacOSToast(_context, "on pass move");
  }
}
