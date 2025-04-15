import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/room.dart';

class RoomProvider with ChangeNotifier {
  late Room _data;
  Room get data => _data;

  late List<List<int>> _board;
  List<List<int>> get board => _board;

  RoomProvider(Room data) {
    this._data = data;
    initBoard();
  }

  void uninit() {
  }

  void initBoard() {
    int w = data.board.width;
    int h = data.board.height;
    _board = List.generate(w, (_) => List.filled(h, 0));
    String list = data.board.data;
    for (int x = 0; x < w; x++) {
      for (int y = 0; y < h; y++) {
        _board[x][y] = list.codeUnitAt(y * w + x);
      }
    }
    notifyListeners();
  }

  void updateBoard(int x, int y, int color) {
    _board[x][y] = color;
    notifyListeners();
  }

  void onTapDown(double canvasWidth, double ax, double ay) {
    // 点击的位置转换成棋盘坐标
    double oneWidth = canvasWidth / 18;
    double valx = ax % oneWidth;
    int x = (ax / oneWidth).toInt() + (valx > oneWidth / 2 ? 1 : 0);
    double valy = ay % oneWidth;
    int y = (ay / oneWidth).toInt() + (valy > oneWidth / 2 ? 1 : 0);

    // 发送落子点到server，成功后，更新棋盘
    updateBoard(x, y, 'B'.codeUnitAt(0));
  }


}
