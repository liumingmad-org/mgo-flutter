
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

  void initBoard() {
    int w = data.board.width;
    int h = data.board.height;
    _board = List.generate(w, (_) => List.filled(h, 0));
    String list = data.board.data;
    for (int x=0; x<w; x++) {
      for (int y=0; y<h; y++) {
        _board[x][y] = list.codeUnitAt(y*w + x);
      }
    }
    notifyListeners();
  }

  void updateBoard(int x, int y, int color) {
    _board[x][y] = color;
    notifyListeners();
  }

}