

import 'package:mgo_client/tcp/models/board.dart';
import 'package:mgo_client/tcp/models/stone.dart';

class MoveData {
  final String room_id;
  final String player_id;
  final Stone stone;
  final Board board;

  MoveData({
    required this.room_id,
    required this.player_id,
    required this.stone,
    required this.board,
  });

  factory MoveData.fromJson(Map<String, dynamic> json) {
    return MoveData(
      room_id: json['room_id'],
      player_id: json['player_id'],
      stone: Stone.fromJson(json['stone']),
      board: Board.fromJson(json['board']),
    );
  }
}