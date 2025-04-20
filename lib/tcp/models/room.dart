import 'dart:math' as developer;

import 'package:mgo_client/tcp/models/board.dart';
import 'package:mgo_client/tcp/models/node.dart';
import 'package:mgo_client/tcp/models/player.dart';

class Room {
  final String id;
  final List<Player> players;
  final Board board;

  final int moveTime;
  final int preTime;
  final int readSecondCount;

  Room({
    required this.id,
    required this.players, 
    required this.board,
    required this.preTime,
    required this.moveTime,
    required this.readSecondCount,
    });

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'],
      players: (json['players'] as List)
          .map((item) => Player.fromJson(item))
          .toList(),
      board: Board.fromJson(json['board']),
      preTime: json['preTime'],
      moveTime: json['moveTime'],
      readSecondCount: json['readSecondCount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'players': players.map((p) => p.toJson()).toList(),
      'board': board,
      'preTime': preTime,
      'moveTime': moveTime,
      'readSecondCount': readSecondCount,
    };
  }
}