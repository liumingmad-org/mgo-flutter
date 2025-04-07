class Room {
  final String id;
  final List<String> players;

  Room({required this.id, required this.players});

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'],
      players: List<String>.from(json['players']),
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'players': players};

  @override
  String toString() {
    return 'Room{id: $id, players: $players}';
  }
}