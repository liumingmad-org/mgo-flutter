
import 'package:flutter/material.dart';

class RoomProvider with ChangeNotifier {
  final List<int> _board = List.filled(19*19, 0);
  List<int> get board => _board;

  RoomProvider() {

  }

  void updateBoard(int x, int y, int color) {
    _board[y*19 + x] = color;
    notifyListeners();
  }

  // void increment() {
  //   _count++;
  //   notifyListeners();
  // }
}