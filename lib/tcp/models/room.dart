import 'package:mgo_client/tcp/models/player.dart';

class Room {
  final String id;
  final List<Player> players;

  Room({required this.id, required this.players});

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'],
      players: (json['players'] as List)
          .map((item) => Player.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'players': players.map((p) => p.toJson()).toList(),
    };
  }
}