import 'package:mgo_client/tcp/models/board.dart';
import 'package:mgo_client/tcp/models/player.dart';

class Room {
  final String id;
  final List<Player> players;
  final Board board;

  Room({required this.id, required this.players, required this.board});

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'],
      players: (json['players'] as List)
          .map((item) => Player.fromJson(item))
          .toList(),
      board: Board.fromJson(json['board']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'players': players.map((p) => p.toJson()).toList(),
      'board': board,
    };
  }
}