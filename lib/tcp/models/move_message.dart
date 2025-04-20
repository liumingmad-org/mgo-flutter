
class Stone {
  final int x;
  final int y;
  final String color;

  Stone({
    required this.x,
    required this.y,
    required this.color,
  });

  factory Stone.fromJson(Map<String, dynamic> json) {
    return Stone(
      x: json['x'],
      y: json['y'],
      color: json['color'].toString(),
    );
  }

  toJson() {
    return {
      'x': x,
      'y': y,
      'color': color,
    };
  }

}

class MoveData {
  final String room_id;
  final String player_id;
  final Stone stone;

  MoveData({
    required this.room_id,
    required this.player_id,
    required this.stone,
  });

  factory MoveData.fromJson(Map<String, dynamic> json) {
    return MoveData(
      room_id: json['room_id'],
      player_id: json['player_id'],
      stone: Stone.fromJson(json['stone']),
    );
  }
}